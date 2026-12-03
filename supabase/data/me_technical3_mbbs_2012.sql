-- ME Paper III (Technical, MBBS / Medicine): BCSE 2012, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'mbbs-medicine', 'MBBS / Medicine' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'mbbs-medicine') is null then raise exception 'unknown specialisation mbbs-medicine'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The differential diagnosis of right iliac fossa pain includes the following except', null, 'Splenic vein thrombosis causes left-sided/ upper abdominal problems (splenomegaly, varices), not right iliac fossa pain; a tubo-ovarian mass, right pyelonephritis and a low-lying inflamed gallbladder can all cause right-sided lower pain.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Acute pyelonephritis', false, 1), ('B', 'Empyema of the gallbladder', false, 2), ('C', 'Tubo-ovarian mass', false, 3), ('D', 'Splenic vein thrombosis', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The commonest form of hernia in females is', null, 'Inguinal hernia is the commonest hernia in women as in men; femoral hernia is more common in women than in men but is still less common than inguinal hernia.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Incisional hernia', false, 1), ('B', 'Femoral hernia', false, 2), ('C', 'Epigastric hernia', false, 3), ('D', 'Inguinal hernia', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the management of red eye (conjunctivitis), the following are true except', null, 'Conjunctivitis is treated with topical antibiotics (drops/ ointment), cold compresses and hygiene; oral antibiotics are not usually needed (except e.g. gonococcal or chlamydial conjunctivitis).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Oral antibiotics are usually prescribed', true, 1), ('B', 'Antibiotic eye ointment can be used', false, 2), ('C', 'Oral antihistamines are indicated sometimes', false, 3), ('D', 'Patient should use individual handkerchief', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A 45-year-old man complains of acute epigastric pain radiating to his back. He has vomited repeatedly. On examination his abdomen is tender. His temperature is 38.5 °C and serum amylase is 1856 U/L. The most likely diagnosis in this patient is', null, 'Epigastric pain radiating to the back with vomiting and amylase over three times normal (1856 U/L) is diagnostic of acute pancreatitis.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Acute gastritis', false, 1), ('B', 'Acute cholecystitis', false, 2), ('C', 'Acute appendicitis', false, 3), ('D', 'Acute pancreatitis', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When you assess a breast lump, you will do all the following except', null, 'Assessment of a breast lump is triple assessment - clinical examination, imaging (mammogram/ ultrasound) and tissue sampling (biopsy/ FNAC); mastectomy is a treatment, not an assessment.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mammogram', false, 1), ('B', 'Punch biopsy', false, 2), ('C', 'Mastectomy', true, 3), ('D', 'Clinical examination', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Colonic pseudo-obstruction can be caused by all of the following except', null, 'Faecal impaction blocks the colon mechanically; pseudo-obstruction (Ogilvie''s syndrome) is colonic dilatation without a mechanical block, caused by systemic illness, electrolyte imbalance, hypothyroidism and drugs.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Systemic illness', false, 1), ('B', 'Hypothyroidism', false, 2), ('C', 'Fecal impaction', true, 3), ('D', 'Electrolyte imbalance', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The most common site of ectopic pregnancy is', null, 'About 95% of ectopic pregnancies are tubal, and most of these (about 70-80%) are in the ampulla.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Abdomen', false, 1), ('B', 'Ampulla', true, 2), ('C', 'Fimbrial end', false, 3), ('D', 'Isthmus', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following statements is wrong for enteric fever?', null, 'Blood culture (and bone-marrow culture) is the gold standard for enteric fever; the Widal test has poor sensitivity and specificity.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Salmonella typhi and Salmonella paratyphi A, B and C are exclusive human pathogens', false, 1), ('B', 'Vaccination is not effective against Salmonella paratyphi A, B and C', false, 2), ('C', 'Infections can complicate multiple systems', false, 3), ('D', 'Widal test is the gold standard for diagnosis', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All of the following are true for hepatitis B infections except', null, 'HBeAg-positive patients have high viral replication and are MORE infectious; transmission is lower in HBeAg-negative patients.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Transmission is higher in HBe antigen negative patients', true, 1), ('B', 'Horizontal transmission between family members is a risk factor', false, 2), ('C', 'Genotype of the virus influences a lot on the treatment modalities and outcome', false, 3), ('D', 'It can cause malignancy', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Medical and Health Council Act of the Kingdom of Bhutan was enacted in the year', null, 'The Medical and Health Council Act of the Kingdom of Bhutan was enacted in 2002; it set up the Bhutan Medical and Health Council (regulations followed in 2005).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2004', false, 1), ('B', '2002', true, 2), ('C', '2010', false, 3), ('D', '1999', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All of the following are features of prematurity in a neonate except', null, 'Preterm babies have thin, soft ear cartilage with poor recoil; thick, firm ear cartilage is a sign of maturity.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Thick ear cartilage', true, 1), ('B', 'Empty scrotum', false, 2), ('C', 'Abundant lanugo hair', false, 3), ('D', 'No crease on sole', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following is not a cause of secondary immune deficiency disorder?', null, 'Antibody (B-cell) deficiency such as X-linked agammaglobulinaemia or common variable immunodeficiency is a PRIMARY immunodeficiency; HIV, drugs and chronic renal disease cause secondary immunodeficiency.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Chronic renal disease', false, 1), ('B', 'Drug therapy', false, 2), ('C', 'Antibody deficiency', true, 3), ('D', 'Human immunodeficiency virus (HIV)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All of the following are expected in infants of diabetic mothers except', null, 'Infants of diabetic mothers have HYPOglycaemia after birth (from foetal hyperinsulinism), with macrosomia, hypocalcaemia and respiratory distress syndrome.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hypocalcaemia', false, 1), ('B', 'Large baby', false, 2), ('C', 'Hyperglycemia', true, 3), ('D', 'Respiratory distress syndrome', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'After lifting something heavy from the ground, a patient complains of back pain, which is radiating to the lateral leg and great toe of the lower limb. The most probable diagnosis would be', null, 'Pain to the lateral leg and great toe is the L5 dermatome; the L5 root is usually compressed by an L4-L5 disc prolapse.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'L4-L5 disc prolapse', true, 1), ('B', 'L5-S1 disc prolapse', false, 2), ('C', 'L5 fracture', false, 3), ('D', 'L3-L4 disc prolapse', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A newborn child presents with inverted foot and the dorsum of the foot cannot touch the anterior tibia. The most probable diagnosis is', null, 'In congenital talipes equinovarus (CTEV, club foot) the foot is inverted and in equinus, so the dorsum cannot be brought up to touch the front of the tibia.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Congenital vertical talus', false, 1), ('B', 'CTEV', true, 2), ('C', 'Arthrogryposis multiplex', false, 3), ('D', 'Flat foot', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Dermatologic condition that presents with annular lesion is', null, 'Granuloma annulare, some drug eruptions (e.g. fixed drug eruption, erythema multiforme) and secondary syphilis can all give annular lesions.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Some drug eruptions', false, 1), ('B', 'Secondary syphilis', false, 2), ('C', 'Granuloma annulare', false, 3), ('D', 'All of above', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Common cause of chronic ear pain (> 2 to 3 weeks) is', null, 'TMJ dysfunction (referred otalgia), chronic Eustachian tube dysfunction and chronic otitis externa are all common causes of chronic ear pain.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'TMJ dysfunction', false, 1), ('B', 'Chronic eustachian tube dysfunction', false, 2), ('C', 'All of above', true, 3), ('D', 'Chronic otitis externa', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Drug used in alcohol detoxification is', null, 'Long-acting benzodiazepines such as diazepam (or chlordiazepoxide) are used for alcohol detoxification to prevent withdrawal fits and delirium tremens.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Diazepam', true, 1), ('B', 'Hydrochlorothiazide', false, 2), ('C', 'Promethazine', false, 3), ('D', 'Amitriptyline', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The pathological changes in sarcoidosis include all the following except', null, 'Sarcoid granulomas are non-caseating (no central necrosis); they contain epithelioid cells and giant cells with inclusions (Schaumann, asteroid bodies), and serum globulin rises.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Giant cells containing calcified inclusions', false, 1), ('B', 'Tubercles with central areas of necrosis', true, 2), ('C', 'Rise in serum globulin', false, 3), ('D', 'Tubercles containing epithelioid cells', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'How do you differentiate between postmortem staining and bruise?', 'Post-mortem staining (hypostasis, livor mortis) vs bruise (contusion):
1. Cause: staining is due to gravitational settling of blood in the vessels after death; a bruise is due to blood escaping from vessels ruptured by blunt force during life.
2. Site: staining appears in the dependent parts (back of the body if lying supine), sparing areas pressed against the ground (contact pallor); a bruise is at the site of injury and can be anywhere, including non-dependent parts.
3. Appearance: staining is flat, not raised or swollen, uniform in colour with a clear upper margin; a bruise may be swollen and raised, with irregular, diffuse margins, and may have an abrasion over it.
4. Colour change: staining stays the same colour (it starts as blotches 1-2 hours after death and becomes fixed after about 6-8 hours); a bruise changes colour with age - red/ purple, blue, green, yellow - helping to date the injury.
5. Pressure: early staining blanches on pressure and shifts if the body is turned; a bruise does not.
6. Incision (most important): in staining the blood is within the vessels, the tissues are pale and any blood oozing from cut vessels can be washed away easily; in a bruise, clotted blood has infiltrated the tissues and cannot be washed away.
7. Microscopy: staining shows blood confined to vessels with no tissue reaction; a bruise shows extravasated red cells, with inflammatory cells and later haemosiderin-laden macrophages.', null, '[{"point": "Site and cause: post-mortem staining (hypostasis/ livor mortis) in dependent parts from gravitational settling of blood after death, with pale contact areas; bruise at the site of injury, anywhere, from blood escaping from ruptured vessels in life", "marks": 1.5}, {"point": "Surface: staining is flat, not swollen, uniform with clear upper margin, fixed after about 6-8 h; bruise may be swollen/ raised, irregular margins, abrasion may be present, colour changes with age (red/ blue - green - yellow)", "marks": 1.5}, {"point": "On incision: in staining, blood lies inside the vessels and the cut surface is pale - drops of blood can be washed away; in a bruise, clotted blood is infiltrated in the tissues and cannot be washed away", "marks": 1.5}, {"point": "Microscopy: no extravasation or inflammation in staining; extravasated red cells, tissue reaction (and haemosiderin later) in a bruise", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Define "Multi-drug resistant Tuberculosis". Name the "second line" anti TB drugs used in Bhutan.', 'Multi-drug resistant TB (MDR-TB) is tuberculosis caused by Mycobacterium tuberculosis that is resistant to at least isoniazid and rifampicin, the two most powerful first-line drugs, as shown by drug-susceptibility testing (Xpert MTB/RIF for rifampicin, line probe assay, culture-based DST). (Rifampicin-resistant TB, RR-TB, is treated the same way; pre-XDR adds fluoroquinolone resistance and XDR-TB adds resistance to bedaquiline or linezolid as well.)
Second-line anti-TB drugs used in Bhutan''s national programme (by WHO group):
- Fluoroquinolones: levofloxacin, moxifloxacin.
- Second-line injectable agents (the backbone of regimens in 2012, now largely replaced): kanamycin, amikacin, capreomycin.
- Other core second-line agents: ethionamide (or prothionamide), cycloserine (or terizidone), para-aminosalicylic acid (PAS), clofazimine, linezolid.
- Newer drugs in current all-oral and shorter regimens: bedaquiline, delamanid, pretomanid (e.g. BPaLM - bedaquiline, pretomanid, linezolid, moxifloxacin).
High-dose isoniazid, pyrazinamide and ethambutol are added in some standard MDR regimens. Treatment is given under direct observation with monitoring for side effects (hearing loss and kidney damage with injectables, psychiatric effects with cycloserine, QT prolongation with bedaquiline and fluoroquinolones).', null, '[{"point": "Definition: TB caused by Mycobacterium tuberculosis resistant to at least isoniazid AND rifampicin (the two most powerful first-line drugs), confirmed by drug-susceptibility testing (e.g. Xpert/ line probe/ culture)", "marks": 2}, {"point": "Second-line drugs (any five or more, by group): fluoroquinolones - levofloxacin, moxifloxacin; second-line injectables (used in 2012) - kanamycin, amikacin, capreomycin; others - ethionamide/ prothionamide, cycloserine/ terizidone, PAS (para-aminosalicylic acid), clofazimine, linezolid; newer - bedaquiline, delamanid, pretomanid", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Describe briefly the management of hypovolemic shock.', 'Hypovolaemic shock is inadequate tissue perfusion due to loss of circulating volume (haemorrhage, or loss of fluid from vomiting, diarrhoea, burns, polyuria).
1. Immediate: recognise shock (tachycardia, hypotension, cold clammy skin, delayed capillary refill, low urine output, confusion), call for help, and follow ABC - secure the airway, give high-flow oxygen, lay the patient flat with legs raised, and keep warm.
2. Access and tests: insert two large-bore (14-16 G) IV cannulae (intraosseous if needed); send blood for grouping and cross-match, CBC, electrolytes, urea and creatinine, glucose, lactate/ blood gas and coagulation.
3. Volume replacement: give warmed isotonic crystalloid (normal saline or Ringer''s lactate) - 1-2 L rapidly in adults (20 mL/kg in children), then reassess. In haemorrhagic shock transfuse blood early (O-negative or group-specific if cross-matched blood is not ready), with fresh frozen plasma and platelets in massive transfusion (e.g. 1:1:1); keep a lower target BP (permissive hypotension, systolic about 80-90 mmHg) until bleeding is controlled, except in head injury.
4. Control the cause: direct pressure, splinting of fractures, urgent surgery or endoscopy for internal bleeding, tranexamic acid within 3 hours in trauma or PPH; replace losses and treat the cause in diarrhoea, vomiting, burns or diabetic ketoacidosis.
5. Monitor: pulse, BP, respiratory rate, SpO2, mental state, capillary refill, urine output by catheter (target over 0.5 mL/kg/h), lactate and, in severe cases, central venous pressure. Vasopressors are used only after adequate volume replacement. Admit to ICU/ HDU when needed.', null, '[{"point": "Recognise and call for help; ABC with oxygen (high flow), airway protection; position flat with legs raised; keep warm", "marks": 1}, {"point": "Two large-bore IV cannulae; send blood for grouping/ cross-match, CBC, electrolytes, renal function, lactate, coagulation", "marks": 1}, {"point": "Fluid resuscitation: warmed crystalloid (normal saline/ Ringer''s lactate) bolus 1-2 L adults (20 mL/kg children), reassess; early blood/ blood products in haemorrhage (massive transfusion, permissive hypotension until bleeding controlled)", "marks": 1.5}, {"point": "Stop the loss / treat the cause: pressure, splint, surgery/ endoscopy for bleeding; treat vomiting, diarrhoea, burns; tranexamic acid in trauma", "marks": 1}, {"point": "Monitor pulse, BP, urine output (catheter, >0.5 mL/kg/h), mental state, CVP/ lactate; avoid vasopressors until volume replaced", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Describe briefly the management of Ante-Partum Haemorrhage.', 'Ante-partum haemorrhage (APH) is bleeding from the genital tract after 24 weeks (28 weeks in some guidelines) and before the birth of the baby. Main causes: placenta praevia, abruptio placentae, local lesions of the cervix and vagina, vasa praevia and unclassified.
1. Initial management: admit to hospital; assess airway, breathing and circulation; insert two large-bore IV cannulae; send blood for haemoglobin, grouping and cross-match (at least 2-4 units), coagulation profile (and fibrinogen), renal function; start crystalloids and transfuse blood as needed; give oxygen; catheterise to monitor urine output; give anti-D immunoglobulin if Rh-negative. Do NOT do a vaginal or rectal examination until placenta praevia has been excluded by ultrasound.
2. Assessment: estimate blood loss and maternal condition (pulse, BP); abdominal examination - a soft, non-tender uterus with malpresentation suggests placenta praevia, while a tense, tender, ''woody'' uterus with shock out of proportion to visible bleeding suggests abruption; check the foetal heart (CTG) and do an ultrasound for placental site, foetal well-being and gestation.
3. Definitive management:
- Heavy bleeding, maternal shock, foetal distress, or gestation of 37 weeks or more: deliver after resuscitation - caesarean section for major placenta praevia or foetal distress; in abruption with a live foetus, usually caesarean; if the foetus is dead and the mother stable, vaginal delivery after amniotomy (ARM) and oxytocin, while correcting coagulopathy.
- Mild bleeding in a preterm pregnancy with a stable mother and foetus (mainly placenta praevia): expectant (Macafee-Johnson) management - hospital stay, rest, blood available, correct anaemia, corticosteroids (dexamethasone/ betamethasone) for foetal lung maturity if under 34 weeks, magnesium sulphate for neuroprotection if delivery under 32 weeks is likely, and planned caesarean at about 36-37 weeks.
4. Prevent and treat complications: watch for and treat DIC, acute kidney injury and postpartum haemorrhage (active management of the third stage, uterotonics ready); after the bleeding settles, do a speculum examination for local causes.', null, '[{"point": "Definition/ causes: bleeding from the genital tract after 24 (or 28) weeks before delivery - placenta praevia, abruptio placentae, local causes, vasa praevia, unclassified", "marks": 0.5}, {"point": "Admit; resuscitate: ABC, two large-bore IV lines, crystalloids, blood grouping/ cross-match, CBC, coagulation, transfuse; anti-D if Rh-negative; NO vaginal/ rectal examination until praevia excluded", "marks": 1.5}, {"point": "Assess mother and foetus: vitals, blood loss, abdominal exam (soft vs tense tender uterus), foetal heart/ CTG; ultrasound to locate placenta", "marks": 1}, {"point": "Definitive: heavy bleeding/ maternal or foetal compromise or term -> deliver (caesarean for praevia/ distress; vaginal delivery with ARM and oxytocin in abruption with dead foetus if stable); preterm stable minor bleeding -> expectant management (Macafee) with steroids, rest, blood available", "marks": 1.5}, {"point": "Watch for complications: shock, DIC, renal failure, PPH; active management of third stage; examine with speculum later for local causes", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 1
Answer the questions on the situations below.

Question 1.1
Mr. Penjor, a 65-year-old male, has noted increasing fatigue and malaise for the past 1-2 months. He has fever that reaches about 100.6 °F. He also notes some new lesions on his arms and nails. He finally came to the doctor when he developed a red, painful swelling on the dorsum of his left foot. The doctor notes Roth spots in both eyes and a loud mitral insufficiency murmur. The patient has a longstanding history of mitral valve prolapse.
(i) What is Mr. Penjor''s most probable clinical diagnosis? (1 mark)
(ii) List the investigations you will do for Mr. Penjor. (2 marks)
(iii) If you decide to treat Mr. Penjor, what will be the empiric therapy as per your diagnosis? (2 marks)
(iv) If the diagnosis is confirmed by all investigations, how long will you continue the definitive treatment for Mr. Penjor? (2 marks)
(v) List the complications of this infection. (2 marks)
(vi) What is the name of the diagnostic criteria used in this condition? (1 mark) (10 marks)', '(i) Infective endocarditis (subacute bacterial endocarditis) on a prolapsing mitral valve, most likely due to viridans streptococci (or staphylococci). Supporting features: fever and malaise for 1-2 months, nail and skin lesions (splinter haemorrhages, Janeway lesions/ Osler''s nodes), Roth spots, a painful red swelling of the foot (embolic/ immune lesion) and a new loud mitral regurgitation murmur.
(ii) Investigations: at least three sets of blood cultures from separate sites, before starting antibiotics; echocardiography - transthoracic first, then transoesophageal if negative or to look for abscess; CBC (normocytic anaemia, leucocytosis), ESR and CRP; urine microscopy (haematuria, red cell casts); renal function; ECG (conduction block); chest X-ray; rheumatoid factor (minor criterion); imaging of embolic sites as needed.
(iii) Empiric therapy (after cultures, for native valve subacute endocarditis): IV benzylpenicillin or ampicillin/ amoxicillin plus gentamicin (low dose); add flucloxacillin (or use vancomycin) if staphylococcal infection is suspected (acute course, injection drug use); vancomycin plus gentamicin if penicillin-allergic or MRSA risk. Then change to definitive therapy according to culture and sensitivity.
(iv) Definitive treatment is IV antibiotics for about 4 weeks for native-valve streptococcal endocarditis (a 2-week regimen with gentamicin only for fully sensitive, uncomplicated cases) and 4-6 weeks for staphylococcal or enterococcal infection; at least 6 weeks for prosthetic-valve endocarditis. Monitor fever, CRP and repeat blood cultures; surgery if heart failure, uncontrolled infection or large vegetations.
(v) Complications: cardiac - heart failure from valve destruction (acute mitral regurgitation), valve ring abscess, heart block, pericarditis, myocardial infarction from coronary emboli; embolic - stroke, splenic and renal infarcts, limb ischaemia, mycotic aneurysms; immune - glomerulonephritis and renal failure, arthritis; septic - metastatic abscesses (brain, spleen), persistent sepsis; and death.
(vi) The modified Duke criteria (2 major, or 1 major + 3 minor, or 5 minor criteria = definite infective endocarditis).', null, '[{"point": "(i) Infective endocarditis (subacute bacterial endocarditis) on a prolapsing mitral valve", "marks": 1}, {"point": "(ii) At least three sets of blood cultures before antibiotics (different sites/ times); echocardiography (transthoracic, then transoesophageal) for vegetations; CBC (anaemia, leucocytosis), ESR/ CRP, urine for microscopic haematuria, renal function, ECG, chest X-ray", "marks": 2}, {"point": "(iii) After blood cultures: IV benzylpenicillin/ ampicillin (or amoxicillin) plus gentamicin (± flucloxacillin for staphylococci); vancomycin plus gentamicin if penicillin allergy or MRSA risk", "marks": 2}, {"point": "(iv) Native valve: 4 weeks (streptococci; 2 weeks for fully sensitive strep with gentamicin in selected cases), 4-6 weeks for staphylococci/ enterococci; prosthetic valve 6 weeks or more - IV, guided by culture sensitivity", "marks": 2}, {"point": "(v) Any four: heart failure (valve destruction/ regurgitation), embolism (stroke, splenic/ renal infarcts, limb), mycotic aneurysm, abscess (valve ring, brain, spleen), glomerulonephritis/ renal failure, heart block/ arrhythmia, persistent sepsis, death", "marks": 2}, {"point": "(vi) Modified Duke criteria", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2012-case1', 1, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 1
Answer the questions on the situations below.

Question 1.2
A 42-year-old woman comes to you with a blood pressure reading of 150/90 mmHg. This is her first visit and she has no major complaints.
(i) What will you do or advise the patient? (1 mark)
(ii) Which is more reliable or less likely to vary from one visit to another, systolic or diastolic pressure? (1 mark)
(iii) What are the non-pathological factors that may cause variations in BP measurement? (4 marks)
(iv) When will you decide to start treatment in this patient? (2 marks)
(v) Name two basic anti-hypertensive drugs available in Bhutan up to the district hospital level. (2 marks) (10 marks)', '(i) One reading of 150/90 mmHg is not enough to diagnose hypertension. Reassure her, let her rest for 5 minutes and repeat the measurement correctly (seated, back supported, arm at heart level, correct cuff, both arms); then recheck on at least two more occasions over the next few weeks (or use home/ ambulatory BP). Meanwhile advise lifestyle measures (less salt, healthy diet, exercise, weight control, no tobacco, limit alcohol) and assess other risk factors (diabetes, lipids, smoking, family history).
(ii) Diastolic pressure is traditionally considered more reliable - it varies less from visit to visit, whereas systolic pressure rises more with anxiety, exertion and age. (Systolic pressure is, however, the better predictor of cardiovascular risk in older adults.)
(iii) Non-pathological factors: anxiety and the ''white-coat'' effect; recent physical activity; a recent meal; caffeine, smoking or alcohol within 30 minutes; a full bladder; pain or discomfort; talking during measurement; cold room; posture (standing vs sitting), unsupported back or arm, arm above or below heart level, crossed legs; wrong cuff size (too small over-reads, too large under-reads) or cuff over clothing; deflating too fast; observer error, terminal-digit preference; time of day (diurnal variation - higher in the morning); faulty or uncalibrated equipment.
(iv) Start treatment if the BP remains at or above 140/90 mmHg on repeated measurements on different days (confirmed hypertension). WHO (2021) advises drug treatment for confirmed BP ≥140/90 together with lifestyle change; drugs are started at once if she has high cardiovascular risk, diabetes, chronic kidney disease, target-organ damage or BP ≥160/100. In a low-risk woman with stage 1 hypertension, lifestyle change for about 3 months may be tried first, starting drugs if BP stays ≥140/90.
(v) Any two of: amlodipine (calcium-channel blocker); enalapril (ACE inhibitor) or losartan (ARB); atenolol (beta-blocker); hydrochlorothiazide (thiazide diuretic).', null, '[{"point": "(i) Do not diagnose on one reading: reassure; repeat BP correctly (after 5 min rest, both arms, proper cuff) at this visit and on 2-3 more visits (or home/ ambulatory BP); lifestyle advice; assess risk factors", "marks": 1}, {"point": "(ii) Diastolic pressure - less affected by emotion, exertion and observer (systolic varies more); note: systolic is the better predictor of cardiovascular risk", "marks": 1}, {"point": "(iii) Any eight, half mark each: anxiety/ white-coat effect, recent exercise, recent meal, caffeine, smoking, alcohol, full bladder, pain, talking during measurement, cold, posture/ arm unsupported or not at heart level, wrong cuff size (small cuff over-reads), cuff over clothing, too fast deflation, observer bias/ digit preference, time of day (diurnal variation), faulty/ uncalibrated equipment", "marks": 4}, {"point": "(iv) If BP stays ≥140/90 on repeated visits: start lifestyle changes and drugs (WHO 2021) - start drugs at once if high cardiovascular risk, diabetes, kidney disease, target-organ damage or BP ≥160/100; low-risk stage 1 can try lifestyle change for about 3 months first", "marks": 2}, {"point": "(v) Any two: amlodipine (calcium-channel blocker), enalapril (ACE inhibitor) or losartan, atenolol (beta-blocker), hydrochlorothiazide (thiazide diuretic)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2012-case1', 2, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 1
Answer the questions on the situations below.

Question 1.3
A 16-year-old boy presents to the emergency department with pain in the right iliac fossa for two days. He has fever and vomited a few times. On examination he has severe tenderness in the right lower quadrant of the abdomen.
(i) What is the most probable diagnosis in this patient? (1 mark)
(ii) What investigations will you do for this patient? (2 marks)
(iii) What would be the first characteristic symptom in this case? (2 marks)
(iv) Outline the management of this patient. (3 marks)
(v) List the complications that might arise if this is not managed properly. (2 marks) (10 marks)', '(i) Acute appendicitis.
(ii) Investigations: CBC - leucocytosis with neutrophilia; CRP raised; urine routine to exclude urinary infection or stone; ultrasound of the abdomen - non-compressible, dilated appendix over 6 mm, periappendiceal fluid or collection; CT abdomen if the diagnosis is doubtful; serum electrolytes and urea; blood grouping before surgery. A clinical score such as the Alvarado (MANTRELS) score supports the diagnosis.
(iii) The first characteristic symptom is vague, colicky periumbilical (central) abdominal pain (visceral pain from the distended appendix), which after several hours shifts to the right iliac fossa and becomes constant and sharp as the parietal peritoneum is irritated. It is followed by anorexia, nausea and vomiting, and then fever (Murphy''s sequence).
(iv) Management: admit; nil by mouth; IV fluids to correct dehydration; analgesia and antiemetics; IV antibiotics (e.g. ceftriaxone or cefuroxime plus metronidazole). Definitive treatment is appendicectomy (open or laparoscopic) as early as possible; continue antibiotics after surgery if perforated. If an appendicular mass has formed, treat conservatively (Ochsner-Sherren regimen) and do an interval appendicectomy after 6-8 weeks; an appendicular abscess is drained (ultrasound-guided or open).
(v) Complications: perforation and generalised peritonitis; appendicular mass; appendicular, pelvic or subphrenic abscess; portal pyaemia (pylephlebitis) and liver abscess; septicaemia and septic shock; later adhesions and intestinal obstruction; after surgery - wound infection, faecal fistula, residual abscess.', null, '[{"point": "(i) Acute appendicitis", "marks": 1}, {"point": "(ii) CBC (leucocytosis with neutrophilia), CRP, urine routine (exclude UTI/ stone), ultrasound abdomen (non-compressible appendix >6 mm, fluid); CT if doubtful; Alvarado score; serum electrolytes, blood group before surgery", "marks": 2}, {"point": "(iii) Periumbilical (central) colicky pain that later shifts to the right iliac fossa - the first symptom, followed by anorexia, nausea/ vomiting, then fever (Murphy''s sequence)", "marks": 2}, {"point": "(iv) Nil by mouth, IV fluids, analgesia, antiemetic; IV antibiotics (e.g. ceftriaxone + metronidazole); appendicectomy (open or laparoscopic) as soon as possible; postoperative care; appendicular mass - conservative Ochsner-Sherren regimen, interval appendicectomy; abscess - drainage", "marks": 3}, {"point": "(v) Any four: perforation, generalised peritonitis, appendicular mass, appendicular abscess, pelvic/ subphrenic abscess, portal pyaemia (pylephlebitis), septicaemia, adhesions and intestinal obstruction, wound infection, faecal fistula", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2012-case1', 3, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 1
Answer the questions on the situations below.

Question 1.4
A 25-year-old man presents in your OPD with dysuria and white pus-like discharge from the urethra. He had unprotected sexual contact with an unknown lady a few days back.
(i) What is the clinical diagnosis for this patient? (1 mark)
(ii) What is the causative organism for this infection? (1 mark)
(iii) List the laboratory investigations you will do for this patient. (2 marks)
(iv) What are the general principles of treating sexually transmitted infections? (3 marks)
(v) Outline the syndromic management of this patient. (3 marks) (10 marks)', '(i) Acute urethritis - urethral discharge syndrome, most likely gonococcal urethritis (gonorrhoea) after unprotected sex.
(ii) Neisseria gonorrhoeae, a Gram-negative diplococcus. Chlamydia trachomatis (non-gonococcal urethritis) often coexists; other causes are Mycoplasma genitalium and Trichomonas vaginalis.
(iii) Laboratory tests: Gram stain of a urethral smear - pus cells with Gram-negative intracellular diplococci; culture of the discharge on Thayer-Martin (modified) or chocolate agar with antibiotic sensitivity; nucleic acid amplification test (NAAT, e.g. GeneXpert CT/NG) on first-void urine for gonorrhoea and chlamydia; urine routine; and screening for other STIs - VDRL/ RPR (syphilis), HIV and HBsAg (with consent and counselling).
(iv) General principles of STI treatment: correct diagnosis (syndromic where labs are limited); treat at the first visit with effective, cheap, preferably single-dose drugs that cover the common causes and mixed infections; ensure compliance; counselling and education about the infection, safer sex and risk reduction; promote and supply condoms; partner notification and treatment (contact tracing) to prevent reinfection; abstain from sex until both partners are treated; offer HIV and syphilis testing; follow up to confirm cure; confidentiality and a non-judgemental approach.
(v) Syndromic management (urethral discharge syndrome flow chart): confirm the discharge (milk the urethra if needed); treat for both gonorrhoea and chlamydia - ceftriaxone single IM dose (250 mg in older guidelines, now 500 mg-1 g per current guidance) or cefixime 400 mg orally once, plus doxycycline 100 mg twice daily for 7 days (or azithromycin 1 g orally once); plus the 4 Cs (counselling, compliance, condoms, contact treatment) and offer HIV/ syphilis testing. Review after 7 days: if the discharge persists, check compliance and reinfection, and treat for Trichomonas (metronidazole 2 g single dose) or refer.', null, '[{"point": "(i) Acute urethritis - urethral discharge syndrome, most likely gonococcal urethritis (gonorrhoea)", "marks": 1}, {"point": "(ii) Neisseria gonorrhoeae (Gram-negative diplococcus); often with Chlamydia trachomatis (non-gonococcal urethritis)", "marks": 1}, {"point": "(iii) Gram stain of urethral discharge (Gram-negative intracellular diplococci, pus cells); culture on Thayer-Martin/ chocolate agar with sensitivity; NAAT for gonorrhoea and chlamydia; urine microscopy; screen VDRL/ RPR, HIV, HBsAg", "marks": 2}, {"point": "(iv) Treat at the first visit with effective single-dose drugs covering likely organisms (and mixed infection); the 4 Cs - compliance, counselling/ education, condom promotion and supply, contact tracing (partner notification and treatment); abstain until both treated; offer HIV/ syphilis testing; follow up; confidentiality, non-judgemental care", "marks": 3}, {"point": "(v) Urethral discharge syndrome: treat gonorrhoea AND chlamydia together - ceftriaxone IM single dose (or cefixime 400 mg orally) PLUS doxycycline 100 mg twice daily for 7 days (or azithromycin 1 g single dose); 4 Cs; review in 7 days, if persists check compliance/ reinfection and treat trichomonas (metronidazole)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2012-case1', 4, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 1
Answer the questions on the situations below.

Question 1.5
A 25-year-old female and a 28-year-old male have been married for the last 3 years. They do not have any children till now and come to you for consultation.
(i) What is the condition called? (1 mark)
(ii) What are the conditions required to fulfil the definition of this condition? (2 marks)
(iii) List the basic investigations available in Bhutan that you will advise for this couple. (3 marks)
(iv) What are the options available for this couple to have a baby? (2 marks)
(v) If the couple had one child and they failed to conceive after that, what will you call this condition? (2 marks) (10 marks)', '(i) Primary infertility (the couple has never conceived).
(ii) Definition: failure of a couple to conceive after at least 12 months (one year) of regular unprotected sexual intercourse (about 2-3 times a week, no contraception); ''primary'' means there has been no previous pregnancy. (Evaluation is started after 6 months if the woman is over 35, or earlier if there is a known cause.)
(iii) Basic investigations: for the husband - semen analysis (volume, count, motility, morphology). For the wife - tests of ovulation (mid-luteal/ day-21 serum progesterone, ultrasound follicle tracking), hormone tests (FSH, LH, prolactin, TSH; testosterone if polycystic ovary suspected), pelvic ultrasound (uterus, fibroids, ovaries/ PCOS), tests of tubal patency (hysterosalpingography or sonosalpingography; diagnostic laparoscopy with dye test at referral hospitals). For both - CBC, blood sugar, VDRL, HIV and HBsAg; and screening for infections (chlamydia).
(iv) Options: treat the cause and advise lifestyle change (weight, no smoking/ alcohol) and intercourse in the fertile period; ovulation induction (clomiphene citrate or letrozole) for anovulation; treat hyperprolactinaemia or thyroid disease; tubal surgery; treat male causes (varicocele repair, treat infection); assisted reproduction - intrauterine insemination (IUI), IVF and ICSI (mostly by referral outside Bhutan); donor sperm or eggs; adoption.
(v) Secondary infertility - inability to conceive after a previous pregnancy (whatever its outcome), after 12 months of regular unprotected intercourse.', null, '[{"point": "(i) Primary infertility", "marks": 1}, {"point": "(ii) Failure to conceive after at least 12 months (1 year) of regular (2-3 times a week) unprotected sexual intercourse; never conceived before (primary); (6 months if woman over 35)", "marks": 2}, {"point": "(iii) Male: semen analysis. Female: ovulation tests (mid-luteal/ day-21 progesterone, follicle tracking), hormones (FSH, LH, prolactin, TSH), pelvic ultrasound, tubal patency (hysterosalpingography/ sonosalpingography, laparoscopy); both: CBC, blood sugar, VDRL, HIV, HBsAg", "marks": 3}, {"point": "(iv) Treat the cause: lifestyle and timed intercourse, ovulation induction (clomiphene/ letrozole), treat infection/ hormonal disorders, tubal surgery, varicocele repair; assisted reproduction (IUI, IVF/ ICSI - largely referral abroad in 2012); donor sperm/ eggs; adoption", "marks": 2}, {"point": "(v) Secondary infertility", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2012-case1', 5, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 2
Answer the questions on the situations below.

Question 2.1
A 2-year-old child presents to the OPD with fever, headache, vomiting and neck stiffness for a duration of 3 days.
(i) What investigations will you advise for this child? (2 marks)
(ii) How will you differentiate between bacterial and viral causes of this infection? (2 marks)
(iii) What is the empirical treatment you will start if you are in a district hospital? (2 marks)
(iv) What are the common bacterial causes of such conditions? (2 marks)
(v) What are the vaccines available to prevent such infections? (2 marks) (10 marks)', 'The child most likely has acute meningitis.
(i) Investigations: lumbar puncture for CSF - opening pressure, appearance, total and differential cell count, protein, glucose (with a simultaneous blood glucose), Gram stain, culture and sensitivity, latex agglutination/ PCR (and Ziehl-Neelsen stain/ Xpert for TB); blood culture; CBC; CRP (or procalcitonin); blood glucose; serum electrolytes (SIADH) and renal function; CT scan of the head before LP if there are signs of raised intracranial pressure, focal neurological signs or prolonged seizures. (Do not delay antibiotics for the LP.)
(ii) Bacterial vs viral (mainly by CSF): bacterial - turbid/ cloudy CSF, raised pressure, high white cells (hundreds to thousands) mainly neutrophils, high protein (over 1 g/L), low glucose (CSF:blood ratio below 0.4), organisms on Gram stain and positive culture; the child is usually more toxic with high CRP/ procalcitonin. Viral - clear CSF, normal or slightly raised pressure, fewer cells (usually under 500) mainly lymphocytes, normal or mildly raised protein, normal glucose, negative Gram stain and culture (PCR may show enterovirus/ herpes).
(iii) Empirical treatment at a district hospital: IV ceftriaxone 100 mg/kg/day (as one dose or two divided doses, maximum 4 g/day) for 10 days (or cefotaxime; if not available, ampicillin plus chloramphenicol or gentamicin). Give dexamethasone 0.15 mg/kg every 6 hours for 2-4 days, starting with or just before the first antibiotic dose (where recommended). Supportive care: IV fluids (avoid overload), antipyretics, oxygen, treat seizures (diazepam/ phenobarbitone), monitor consciousness, and refer to a referral hospital if the child deteriorates.
(iv) Common bacterial causes in a 2-year-old: Streptococcus pneumoniae, Haemophilus influenzae type b and Neisseria meningitidis (Mycobacterium tuberculosis in subacute meningitis).
(v) Vaccines: Haemophilus influenzae type b (Hib) vaccine - part of the pentavalent vaccine (DPT-HepB-Hib); pneumococcal conjugate vaccine (PCV); meningococcal vaccines (conjugate and polysaccharide, e.g. ACYW); and, for other causes of meningitis, BCG (tuberculous meningitis), MMR (mumps) and Japanese encephalitis vaccine.', null, '[{"point": "(i) Lumbar puncture - CSF pressure, appearance, cell count and type, protein, glucose (with blood glucose), Gram stain, culture, latex/ PCR; blood culture, CBC, CRP, blood glucose, electrolytes; CT head first if signs of raised ICP/ focal deficit", "marks": 2}, {"point": "(ii) CSF: bacterial - turbid, raised pressure, high neutrophils (hundreds-thousands), protein high (>1 g/L), glucose low (<40% of blood), Gram stain/ culture positive; viral - clear, lymphocytes (<500), protein normal/ mildly raised, glucose normal, Gram stain negative; also CRP/ procalcitonin high in bacterial", "marks": 2}, {"point": "(iii) IV ceftriaxone 100 mg/kg/day (once or in 2 doses, max 4 g) for 10 days (or ampicillin + chloramphenicol/ gentamicin if ceftriaxone unavailable); dexamethasone 0.15 mg/kg 6-hourly for 2-4 days with/ before first antibiotic dose; supportive - fluids, antipyretic, anticonvulsant, refer if needed", "marks": 2}, {"point": "(iv) Streptococcus pneumoniae, Haemophilus influenzae type b, Neisseria meningitidis (TB meningitis in subacute cases)", "marks": 2}, {"point": "(v) Hib vaccine (in pentavalent DPT-HepB-Hib), pneumococcal conjugate vaccine (PCV), meningococcal vaccines (conjugate/ polysaccharide); also BCG (TB meningitis), MMR (mumps), JE vaccine", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2012-case2', 1, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 2
Answer the questions on the situations below.

Question 2.2
A 46-year-old female who is being ventilated in the ICU develops high fever and radiologic changes in the chest X-ray after 48 hours of ventilation. She is said to have pneumonia.
(i) How will you classify this pneumonia? (2 marks)
(ii) What are the commonest bacterial agents involved in such pneumonias? (2 marks)
(iii) List the preventive methods of such pneumonia. (4 marks)
(iv) What are the samples you will send for investigation of this patient? (2 marks) (10 marks)', '(i) Classification: it is a hospital-acquired (nosocomial) pneumonia, specifically ventilator-associated pneumonia (VAP) - pneumonia developing more than 48 hours after endotracheal intubation and mechanical ventilation. VAP is further divided into early-onset (within the first 4 days of ventilation; usually community-type, sensitive organisms, better prognosis) and late-onset (5 days or more; multidrug-resistant organisms, worse prognosis).
(ii) Commonest bacteria: Gram-negative bacilli - Pseudomonas aeruginosa, Klebsiella pneumoniae, Acinetobacter baumannii, Escherichia coli, Enterobacter and Serratia - and Staphylococcus aureus including MRSA. Early-onset VAP is also caused by Streptococcus pneumoniae, Haemophilus influenzae and methicillin-sensitive S. aureus.
(iii) Prevention (VAP care bundle): keep the head of the bed raised 30-45°; daily interruption of sedation and daily assessment for weaning (spontaneous breathing trial) so the patient is extubated as early as possible; oral care with chlorhexidine and tooth brushing; subglottic secretion drainage tubes; keep the endotracheal cuff pressure at 20-30 cm H2O; strict hand hygiene, gloves and aseptic technique for suctioning; closed suction systems, and change ventilator circuits only when visibly soiled; drain condensate away from the patient; use non-invasive ventilation where possible and avoid unplanned extubation and reintubation; oral rather than nasal intubation; early enteral feeding while avoiding gastric over-distension; peptic ulcer and DVT prophylaxis as indicated; antibiotic stewardship; staff education and VAP surveillance.
(iv) Samples: lower respiratory tract secretions - endotracheal aspirate, or bronchoalveolar lavage (BAL)/ protected specimen brush via bronchoscopy - for Gram stain and quantitative culture with antibiotic sensitivity; two sets of blood cultures; pleural fluid if there is an effusion. Supporting blood tests: CBC, CRP/ procalcitonin, arterial blood gas, renal and liver function.', null, '[{"point": "(i) Hospital-acquired (nosocomial) pneumonia - ventilator-associated pneumonia (VAP: pneumonia >48 h after intubation); early-onset (<5 days) vs late-onset (≥5 days)", "marks": 2}, {"point": "(ii) Gram-negative bacilli - Pseudomonas aeruginosa, Klebsiella pneumoniae, Acinetobacter baumannii, E. coli, Enterobacter; Staphylococcus aureus incl. MRSA; (early onset: S. pneumoniae, H. influenzae, MSSA)", "marks": 2}, {"point": "(iii) Any eight, half mark each (VAP bundle): head of bed raised 30-45°; daily sedation interruption and spontaneous breathing trial/ early extubation; oral care with chlorhexidine/ tooth brushing; subglottic secretion drainage; endotracheal cuff pressure 20-30 cm H2O; hand hygiene and aseptic suctioning; closed suction, change circuits only when soiled; avoid unnecessary reintubation, prefer non-invasive ventilation; orotracheal not nasotracheal tube; stress-ulcer and DVT prophylaxis as indicated; early enteral feeding avoiding gastric over-distension; antibiotic stewardship; staff training and surveillance", "marks": 4}, {"point": "(iv) Lower respiratory sample - endotracheal aspirate or bronchoalveolar lavage (BAL)/ protected brush for Gram stain and (quantitative) culture with sensitivity; two blood cultures; pleural fluid if effusion; also CBC, CRP/ procalcitonin, ABG", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2012-case2', 2, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 2
Answer the questions on the situations below.

Question 2.3
A 35-year-old man had a fire accident and suffered burns. You were the Medical Officer on duty when he arrived at the hospital.
(i) What are the priorities in the management of this patient? (3 marks)
(ii) How do you classify burns? (3 marks)
(iii) List the complications in such patients. (2 marks)
(iv) List the types of skin grafts in surgical practice. (2 marks) (10 marks)', '(i) Priorities: first stop the burning process - remove the patient from the source, remove burnt clothing and jewellery, and cool the burn with cool running water for 20 minutes (avoid hypothermia). Then primary survey (ABCDE): Airway - look for inhalation injury (facial burns, singed nasal hair, soot in mouth, hoarse voice, stridor) and intubate early if present; Breathing - 100% oxygen (carbon monoxide poisoning), escharotomy for circumferential chest burns; Circulation - two large-bore IV cannulae through unburnt skin if possible, and fluid resuscitation for burns over 15% TBSA in adults (10% in children) by the Parkland formula: 4 mL x body weight (kg) x %TBSA of Ringer''s lactate in 24 hours, half in the first 8 hours from the time of burn and half in the next 16 hours, adjusted to a urine output of 0.5 mL/kg/h (catheterise); Disability; Exposure with warmth. Assess the extent (rule of nines, Lund and Browder chart, palm = 1%) and depth; give IV analgesia (morphine); tetanus prophylaxis; nasogastric tube in major burns; clean and dress the wounds (e.g. silver sulfadiazine or non-adherent dressings); early nutrition; refer major burns to a burns/ referral centre.
(ii) Classification: by depth - superficial (epidermal, first degree: red, painful, no blisters); partial thickness (second degree) - superficial dermal (blisters, pink, very painful, blanch) and deep dermal (blotchy, less painful, slow capillary refill); full thickness (third degree: white or leathery, painless, no blanching); fourth degree (involving fat, muscle or bone). By extent - percentage of total body surface area (rule of nines, Lund and Browder), grading severity as minor, moderate or major. By cause - thermal (flame, scald, contact, flash), electrical, chemical (acid, alkali), radiation, friction, and cold injury.
(iii) Complications: early - hypovolaemic (burn) shock, acute kidney injury (also myoglobinuria in electrical burns), inhalation injury and ARDS, carbon monoxide poisoning, hypothermia, electrolyte imbalance, compartment syndrome from circumferential eschar, Curling''s (stress) ulcer, paralytic ileus; later - wound infection and sepsis (Pseudomonas, Staphylococcus), pneumonia, DVT, malnutrition/ hypermetabolism; long term - contractures, hypertrophic scars and keloids, Marjolin''s ulcer (squamous carcinoma in a scar), psychological problems.
(iv) Types of skin graft: by thickness - split-thickness (partial-thickness, Thiersch) graft, used as sheet or meshed graft; full-thickness (Wolfe) graft; composite graft (skin with cartilage or other tissue). By source - autograft (patient''s own skin), allograft/ homograft (from another person, e.g. cadaver skin as temporary cover), xenograft (from another species, e.g. pig skin), and synthetic/ biological skin substitutes.', null, '[{"point": "(i) Stop burning, remove clothing/ jewellery, cool with running water 20 min; ABCDE: airway (inhalation injury - early intubation), breathing (100% oxygen, escharotomy), circulation - two IV lines, fluid resuscitation by Parkland formula 4 mL x kg x %TBSA (half in first 8 h) for burns >15% (10% child); assess TBSA (rule of nines) and depth; analgesia (IV morphine); catheter and urine output 0.5 mL/kg/h; tetanus; wound care/ dressing; keep warm; refer to burns unit", "marks": 3}, {"point": "(ii) By depth: superficial/ epidermal (first degree); partial thickness - superficial and deep dermal (second degree); full thickness (third degree); fourth degree (muscle, bone). By extent (TBSA %, rule of nines/ Lund-Browder: minor, moderate, major). By cause: thermal (flame, scald, contact), electrical, chemical, radiation, friction, cold", "marks": 3}, {"point": "(iii) Any four: burn (hypovolaemic) shock, acute kidney injury, inhalation injury/ ARDS, infection and sepsis, hypothermia, electrolyte imbalance, Curling''s ulcer, compartment syndrome, contractures, hypertrophic scars/ keloids, Marjolin''s ulcer, psychological effects", "marks": 2}, {"point": "(iv) Split-thickness (Thiersch) skin graft - sheet or meshed; full-thickness (Wolfe) graft; composite graft; by source: autograft, allograft (homograft), xenograft, synthetic/ skin substitutes", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2012-case2', 3, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 2
Answer the questions on the situations below.

Question 2.4
A 27-year-old female presents to the OPD with pain in the suprapubic area, dysuria and fever for 2 days. She has been having the same problems repeatedly over the last 3 years.
(i) What is your probable diagnosis for this lady? (1 mark)
(ii) What investigations will you do for this patient? (2 marks)
(iii) What are the common causes of such infections? (2 marks)
(iv) What treatment and behavioural change options are available for this patient? (3 marks)
(v) List the antibiotics available in Bhutan for this condition. (2 marks) (10 marks)', '(i) Recurrent urinary tract infection - recurrent acute cystitis (lower UTI); with fever, upper tract involvement (pyelonephritis) must be excluded. Recurrent UTI means at least 2 infections in 6 months or 3 in a year.
(ii) Investigations: urine routine and microscopy (pus cells, bacteria, nitrite and leucocyte esterase on dipstick); midstream urine culture and sensitivity before antibiotics (and to confirm recurrence each time); CBC; blood sugar (diabetes); renal function; urine pregnancy test; ultrasound of kidneys, ureters and bladder with post-void residual volume to look for stones, obstruction or anatomical abnormality; further tests if indicated (CT urography/ IVU, cystoscopy).
(iii) Common causes: Escherichia coli (about 80%), Klebsiella, Proteus mirabilis, Staphylococcus saprophyticus (young sexually active women), Enterococcus faecalis; Pseudomonas in complicated cases. Predisposing factors: short female urethra, sexual intercourse, spermicides and diaphragms, poor perineal hygiene, low fluid intake and holding urine, constipation, diabetes, stones, incomplete bladder emptying and anatomical abnormalities.
(iv) Treatment: treat the acute episode with an antibiotic guided by culture (e.g. nitrofurantoin for 5 days; longer course for pyelonephritis), with fluids and analgesics. Behavioural changes: drink plenty of fluids (2-3 L/day); void regularly and do not hold urine; void soon after intercourse; wipe from front to back; avoid spermicides and diaphragms (change contraception); treat constipation; wear cotton underwear. Prophylaxis if recurrences continue: low-dose continuous antibiotics at bedtime (nitrofurantoin 50-100 mg or cotrimoxazole) for 6-12 months, or a single post-coital dose, or patient-started treatment at the first symptoms; cranberry products may help a little; correct any underlying cause (stone, obstruction, diabetes).
(v) Antibiotics available in Bhutan for UTI: nitrofurantoin, cotrimoxazole (trimethoprim-sulfamethoxazole), ciprofloxacin or norfloxacin, amoxicillin-clavulanic acid, cephalosporins (cefalexin, cefixime, cefuroxime); and for pyelonephritis or severe infection, IV ceftriaxone or gentamicin.', null, '[{"point": "(i) Recurrent urinary tract infection (recurrent cystitis; fever - consider upper tract involvement)", "marks": 1}, {"point": "(ii) Urine routine and microscopy (pus cells, nitrite, leucocyte esterase), midstream urine culture and sensitivity (before antibiotics), CBC, renal function, blood sugar, pregnancy test, ultrasound KUB with post-void residual; further imaging (CT/ IVU) or cystoscopy if indicated", "marks": 2}, {"point": "(iii) Escherichia coli (about 80%), Klebsiella, Proteus, Staphylococcus saprophyticus, Enterococcus (Pseudomonas in complicated cases); predisposing - sexual activity, spermicides, poor hygiene, low fluid intake, stones, diabetes, anatomical abnormality", "marks": 2}, {"point": "(iv) Antibiotic course by culture; behavioural - plenty of fluids, void frequently and do not hold urine, void after intercourse, wipe front to back, avoid spermicides/ diaphragm, treat constipation; prophylaxis - low-dose continuous (nitrofurantoin/ cotrimoxazole at night for 6-12 months) or post-coital single dose, or self-start therapy; cranberry products optional; treat underlying cause", "marks": 3}, {"point": "(v) Any four: nitrofurantoin, cotrimoxazole, ciprofloxacin/ norfloxacin, amoxicillin-clavulanate, cefalexin/ cefixime/ cefuroxime; for pyelonephritis IV ceftriaxone or gentamicin", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2012-case2', 4, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 2
Answer the questions on the situations below.

Question 2.5
A 21-year-old female who is 24 weeks pregnant comes for antenatal booking to your hospital. This is her first pregnancy.
(i) What are the examinations and investigations you will do for her in this first visit? (4 marks)
(ii) If you find that the baby is in breech position at this time, what will you do or advise her? (2 marks)
(iii) What are the usual medical supplements given during pregnancy in Bhutan? (2 marks)
(iv) You did an ultrasound scan and she wanted to know the sex of the baby. You found out that the baby is male. What will you tell her? (2 marks) (10 marks)', '(i) Examinations at booking: full history (menstrual dates, past medical, family history); general examination - height, weight and BMI, pallor, jaundice, oedema, pulse, blood pressure, thyroid, breasts, heart and lungs; obstetric examination - fundal height (should match about 24 weeks), lie and presentation, foetal heart sounds (Doppler). Investigations: haemoglobin/ CBC; blood group and Rh typing (antibody screen if Rh-negative); VDRL/ RPR for syphilis; HIV test; HBsAg; urine routine (protein, sugar, pus cells) and culture if needed; blood sugar - OGTT at 24-28 weeks for gestational diabetes; ultrasound - anomaly scan (ideally 18-22 weeks), foetal growth, placental site and liquor; (thyroid tests if indicated).
(ii) Breech presentation at 24 weeks is normal and needs no intervention: about 20-25% of foetuses are breech at 28 weeks but only 3-4% at term, as most turn spontaneously. Reassure her and re-check the presentation at about 36 weeks. If the baby is still breech then, offer external cephalic version (ECV) at 36-37 weeks if there are no contraindications, or discuss the mode of delivery (planned caesarean section or vaginal breech delivery in selected cases) at a hospital with facilities.
(iii) Usual supplements in Bhutanese antenatal care: iron and folic acid tablets daily (from the second trimester until about 3 months after delivery) and calcium tablets; Bhutan began moving from iron-folic acid to multiple micronutrient supplements (MMS) from 2024. Also tetanus-diphtheria (Td/ TT) vaccination, and deworming (albendazole) in the second trimester where the national protocol includes it.
(iv) Explain politely that the ultrasound was done to check the baby''s health, growth and position, not to find out the sex; the sex of the foetus is not disclosed for non-medical reasons, following medical ethics and hospital policy, because disclosure can lead to sex-selective abortion and discrimination against girls. Reassure her that the baby is healthy, that a boy or a girl is equally welcome, and that she will know the sex at birth. (Sex is disclosed only when medically necessary, e.g. sex-linked genetic disease.)', null, '[{"point": "(i) History and examination: height, weight/ BMI, pallor, oedema, BP, pulse, thyroid, breasts, heart and lungs; obstetric - fundal height, lie, presentation, foetal heart sounds", "marks": 2}, {"point": "(i) Investigations: haemoglobin/ CBC, blood group and Rh (antibody screen), VDRL/ RPR, HIV, HBsAg, urine routine (protein, sugar, infection), blood sugar/ OGTT at 24-28 weeks, ultrasound (anomaly scan, growth, placenta)", "marks": 2}, {"point": "(ii) Breech at 24 weeks is normal (about 20-25% at 28 weeks, 3-4% at term); reassure, most turn spontaneously; re-check presentation at 36 weeks; if still breech offer external cephalic version at 36-37 weeks or discuss planned caesarean/ vaginal breech delivery", "marks": 2}, {"point": "(iii) Iron and folic acid tablets (daily from the second trimester through 3 months after delivery) and calcium; (Bhutan now moving to multiple micronutrient supplements); with Td/ TT vaccination and deworming where the protocol includes it", "marks": 2}, {"point": "(iv) Politely explain that the scan is to check the baby''s health and growth; foetal sex is not disclosed for non-medical reasons (ethics/ hospital policy - prevents sex selection and discrimination); both sexes are equally welcome; she will know at birth", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2012-case2', 5, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In uterovaginal prolapse, procidentia (complete prolapse) means that', null, 'Procidentia (fourth-degree or complete prolapse) is descent of the entire uterus outside the introitus with the vaginal walls everted.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Only the anterior vaginal wall bulges (cystocele)', false, 1), ('B', 'The whole uterus lies outside the introitus with eversion of the vagina', true, 2), ('C', 'The cervix comes down to the introitus', false, 3), ('D', 'The cervix descends but stays within the vagina', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A woman at 34 weeks of gestation reports reduced foetal movements since yesterday. The foetal heart is heard with a hand-held Doppler. What is the next investigation?', null, 'After 28 weeks, reduced foetal movements are assessed with a CTG once the heart has been heard; an ultrasound follows if the CTG is abnormal or there are risk factors.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Send her home with a kick chart only', false, 1), ('B', 'Immediate induction of labour', false, 2), ('C', 'Cardiotocography (CTG)', true, 3), ('D', 'Amniocentesis', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which odontogenic cyst forms around the crown of an unerupted tooth?', null, 'A dentigerous (follicular) cyst surrounds the crown of an unerupted tooth, most often a lower third molar or upper canine; a radicular cyst forms at the apex of a non-vital tooth.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Residual cyst', false, 1), ('B', 'Nasopalatine duct cyst', false, 2), ('C', 'Dentigerous (follicular) cyst', true, 3), ('D', 'Radicular cyst', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Pulsus paradoxus is an inspiratory fall in systolic blood pressure of more than', null, 'Pulsus paradoxus is an exaggerated fall in systolic pressure of more than 10 mmHg on inspiration, seen in cardiac tamponade, severe asthma and constrictive pericarditis.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '20 mmHg', false, 1), ('B', '30 mmHg', false, 2), ('C', '5 mmHg', false, 3), ('D', '10 mmHg', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Under the current WHO definitions, a patient with pulmonary TB whose sputum is positive on Xpert MTB/RIF is classified as', null, 'A case with a positive smear, culture or WHO-approved rapid test such as Xpert MTB/RIF is bacteriologically confirmed TB; ''presumptive TB'' is a person with symptoms before testing.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Clinically diagnosed TB', false, 1), ('B', 'Presumptive TB', false, 2), ('C', 'Latent TB infection', false, 3), ('D', 'Bacteriologically confirmed TB', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A resting ''pill-rolling'' tremor with rigidity and slowness of movement (bradykinesia) is typical of', null, 'Resting tremor, rigidity and bradykinesia are the cardinal features of Parkinson''s disease; cerebellar disease gives an intention tremor and essential tremor is postural/ action tremor.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Myasthenia gravis', false, 1), ('B', 'Parkinson''s disease', true, 2), ('C', 'Cerebellar stroke', false, 3), ('D', 'Essential tremor', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a healthy infant, the Moro reflex normally disappears by about', null, 'The Moro reflex is present at birth and fades by 4-6 months; its absence at birth, asymmetry or persistence beyond about 6 months suggests neurological damage.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2 years', false, 1), ('B', '6 months', true, 2), ('C', '12 months', false, 3), ('D', '1 month', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'BCG vaccine is given by which route?', null, 'BCG (0.05 mL in newborns) is given intradermally, usually over the left upper arm (deltoid insertion).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'N8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Intradermal', true, 1), ('B', 'Intramuscular', false, 2), ('C', 'Subcutaneous', false, 3), ('D', 'Oral', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following imaging investigations uses no ionising radiation?', null, 'MRI uses a magnetic field and radio waves; CT and X-ray use X-rays and a bone scan uses a radioactive tracer (technetium-99m).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'N9', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'MRI', true, 1), ('B', 'Chest X-ray', false, 2), ('C', 'Bone scan', false, 3), ('D', 'CT scan', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N9';
commit;

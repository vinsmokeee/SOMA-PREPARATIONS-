-- ME Paper III (Technical, MBBS / Medicine): BCSE 2019, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'mbbs-medicine', 'MBBS / Medicine' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'mbbs-medicine') is null then raise exception 'unknown specialisation mbbs-medicine'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In children age 0 to 2 months, the respiratory rate to diagnose pneumonia is', null, 'IMCI: in a young infant aged 0-2 months, fast breathing is a respiratory rate of 60 breaths per minute or more.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '50 breaths per minute.', false, 1), ('B', '50 or more breaths per minute.', false, 2), ('C', '60 or more breaths per minute.', true, 3), ('D', '60 breaths per minute.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the minimum gap required between two live injectable vaccines that are not given on the same day?', null, 'Two live injectable vaccines are given on the same day or at least 28 days (4 weeks) apart, so that the first does not blunt the response to the second.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '14 days is required', false, 1), ('B', '28 days is required', true, 2), ('C', '21 days is required', false, 3), ('D', 'No gap is required.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the two vaccines are given intradermal?', null, 'BCG is given intradermally, and anti-rabies vaccine can be given by the intradermal regimen; pentavalent, PCV and DTP are intramuscular.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Pentavalent vaccine and BCG', false, 1), ('B', 'DTP and BCG', false, 2), ('C', 'Pneumococcal vaccine (PCV) and BCG', false, 3), ('D', 'Antirabies vaccine and BCG.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Dengue fever is caused by', null, 'Dengue is caused by the dengue virus (a flavivirus, four serotypes); Aedes mosquitoes only transmit it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'anopheles male mosquitoes.', false, 1), ('B', 'Aedes mosquitoes.', false, 2), ('C', 'dengue viruses.', true, 3), ('D', 'anopheles female mosquitoes.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the side effect of Enalapril?', null, 'ACE inhibitors such as enalapril cause a dry cough (bradykinin build-up); also hyperkalaemia and angioedema. Pedal oedema is typical of calcium channel blockers.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Pedal edema', false, 1), ('B', 'Diuresis', false, 2), ('C', 'Peripheral neuropathy', false, 3), ('D', 'Dry cough', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Complications of hypertension are:', null, 'Hypertension damages target organs: stroke, coronary heart disease, heart failure, chronic kidney disease, retinopathy and peripheral artery disease. Liver failure, deafness and pancreatitis are not complications.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Stroke, chronic kidney disease and coronary disease.', true, 1), ('B', 'Heart failure, chronic kidney disease and pancreatitis.', false, 2), ('C', 'Stroke, heart failure and liver failure.', false, 3), ('D', 'Stroke, peripheral artery disease and deafness.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following routine blood test are done during Antenatal care in Bhutan?', null, 'The routine antenatal blood tests in Bhutan are haemoglobin, blood group, HIV, HBsAg and syphilis (RPR/TPHA) - screening for the elimination of mother-to-child transmission of HIV, syphilis and hepatitis B.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hemoglobin, HIV, HBsAg and Kidney function test.', false, 1), ('B', 'HIV, HBsAg, Hemoglobin and Rapid Plasma Reagin.', true, 2), ('C', 'Rapid Plasma Reagin, Hemoglobin, HIV and Hepatitis C.', false, 3), ('D', 'Hemoglobin, HIV, Liver function test and ECG.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A 15 year old boy has pain in the right ear for 3 days. The pain subsided with purulent ear discharge an hour ago. What is the most appropriate antibiotic?', null, 'Acute otitis media (here with perforation and discharge) is treated with oral amoxicillin, the first-line antibiotic.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Clindamycin', false, 1), ('B', 'Amoxycillin', true, 2), ('C', 'Erythromycin', false, 3), ('D', 'Ciprofloxacin', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Pelvic inflammatory disease includes', null, 'PID is infection of the upper genital tract: endometritis, salpingitis/ salpingo-oophoritis, tubo-ovarian abscess and pelvic peritonitis. Cervicitis and urethritis are lower-tract infections.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'pelvic peritonitis, cervicitis and urethritis.', false, 1), ('B', 'pelvic peritonitis, salpingo-oophoritis and urethritis.', false, 2), ('C', 'pelvic peritonitis, salpingo-oophoritis and cervicitis.', false, 3), ('D', 'pelvic peritonitis, salpingo-oophoritis and endometritis.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In primary syphilis', null, 'In primary syphilis the FTA-ABS becomes positive first, then the non-treponemal VDRL/RPR, and the TPHA last; so a negative TPHA does not exclude early syphilis.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the serological tests usually become positive in the sequence fluorescent treponemal antibody test (FTA), Treponema pallidum haemagglutination test (TPHA), Venereal disease research laboratory test (VDRL).', false, 1), ('B', 'the serological tests usually become positive in the sequence FTA, VDRL, TPHA.', true, 2), ('C', 'all serological tests are usually positive early on.', false, 3), ('D', 'the FTA is only positive late in primary syphilis.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following radiological investigations is the most harmful to the patient?', null, 'CT gives by far the highest dose of ionising radiation of these; ultrasound and MRI use no ionising radiation and a plain X-ray gives a small dose.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Computed Tomography', true, 1), ('B', 'X Ray', false, 2), ('C', 'Magnetic Resonance Imaging', false, 3), ('D', 'Ultrasound', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Fournier’s gangrene is seen in the', null, 'Fournier''s gangrene is necrotising fasciitis of the scrotum (and perineum/ genitalia), usually in men with diabetes or other risk factors.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'anal and cervical area.', false, 1), ('B', 'scrotal area.', true, 2), ('C', 'anal area.', false, 3), ('D', 'cervical area.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Lupus vulgaris is caused by', null, 'Lupus vulgaris is a chronic progressive form of cutaneous tuberculosis caused by Mycobacterium tuberculosis.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'mycobacterium leprae.', false, 1), ('B', 'mycobacterium tuberculosis.', true, 2), ('C', 'None of the above.', false, 3), ('D', 'mycobacterium tuberculosis and leprae.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Snow storm appearance in ultrasound is seen in', null, 'A complete hydatidiform mole shows a ''snowstorm'' (vesicular) pattern on ultrasound with no fetus.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'hydatidiform mole.', true, 1), ('B', 'anencephaly.', false, 2), ('C', 'polyhydramnios.', false, 3), ('D', 'dermoid cyst.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Signs and symptoms of cervical cancer are', null, 'Cervical cancer typically presents with intermenstrual and postcoital bleeding and a foul-smelling (blood-stained) vaginal discharge; postmenopausal bleeding also occurs.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'bleeding in between periods, foul smelling discharge and cervical erosion.', false, 1), ('B', 'low abdominal pain, postmenopausal bleeding and rectal bleeding.', false, 2), ('C', 'bleeding in between periods, bleeding after sexual act and white discharge per vagina.', false, 3), ('D', 'bleeding in between periods, bleeding after sexual act and foul smelling discharge.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A classical sufferer from symptomatic gallstones is', null, 'The classic description of the patient with gallstones: fat, fertile, flatulent, female of forty.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'a fat, fertile, flatulent, female of forty.', true, 1), ('B', 'a fat, fertile, flatulent, female of fifty.', false, 2), ('C', 'a fat, fertile, flatulent, female of fifteen.', false, 3), ('D', 'a fat, sterile, flatulent, female of fifty.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In dengue, the plasma leakage occurs during', null, 'Plasma leakage occurs in the critical phase (around defervescence, days 3-7), which is when shock may develop.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'in any phase of the disease.', false, 1), ('B', 'recovery phase.', false, 2), ('C', 'febrile phase.', false, 3), ('D', 'critical phase.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write a short note on the prevention of dengue. (5 marks)', 'Dengue is a viral infection spread by the bites of infected Aedes mosquitoes (Aedes aegypti and Aedes albopictus), which breed in clean, stagnant water in and around houses and bite mainly in the daytime. Prevention depends mostly on controlling the mosquito and avoiding bites.
1. Source reduction (the most important): remove or manage breeding sites - empty, scrub and cover water storage containers at least once a week; dispose of old tyres, cans, bottles, coconut shells and plastic; clean roof gutters, flower vases, plant saucers and coolers; fill tree holes. Weekly "search and destroy" drives by households, schools and communities.
2. Larval control: larvicides such as temephos in containers that cannot be emptied, and larvivorous fish in tanks and ponds.
3. Adult mosquito control: space spraying/ fogging with insecticides in outbreak areas and around cases; window and door screens.
4. Personal protection: wear long-sleeved clothes, use mosquito repellents (DEET) and coils, and use bed nets for infants and anyone sleeping in the daytime; protect dengue patients from mosquito bites (nets) so that they do not infect more mosquitoes.
5. Surveillance and response: early detection, testing (NS1/ IgM) and reporting of cases, entomological surveillance (house and container indices), rapid outbreak response, especially in the warm southern districts during the monsoon.
6. Health education and community participation, with cooperation of municipalities, schools and other sectors (waste management, water supply).
7. Vaccines: dengue vaccines exist (e.g. TAK-003; CYD-TDV only for people with a previous infection) and are used in some countries for selected age groups; they support, but do not replace, vector control. There is no specific antiviral drug.', null, '[{"point": "Vector control - remove breeding sites (source reduction): empty/ cover water containers, discard tyres, cans, coconut shells, clean gutters and flower vases weekly; larvicides (temephos), larvivorous fish", "marks": 1.5}, {"point": "Adult mosquito control: indoor residual/ space spraying (fogging) during outbreaks; screens on doors and windows", "marks": 1}, {"point": "Personal protection against day-biting Aedes: long sleeves, repellents (DEET), bed nets for patients and daytime sleepers; protect patients from bites to stop spread", "marks": 1}, {"point": "Surveillance and early case detection/ reporting, outbreak response; community mobilisation and health education (search-and-destroy campaigns); inter-sector work", "marks": 1}, {"point": "Vaccine: limited role (e.g. TAK-003/ CYD-TDV in specific age groups and previously infected persons); no specific drug", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write a short note on the management of acute cholecystitis. (5 marks)', 'Acute cholecystitis is acute inflammation of the gallbladder, usually (90-95%) caused by a gallstone obstructing the cystic duct.
Diagnosis: right upper quadrant/ epigastric pain radiating to the right shoulder or scapula, fever, nausea and vomiting; tenderness in the right hypochondrium with a positive Murphy''s sign. Investigations: full blood count (leucocytosis), CRP, liver function tests (mild rise; jaundice suggests common bile duct stones or Mirizzi syndrome), amylase/ lipase (exclude pancreatitis), and ultrasound - gallstones, thickened gallbladder wall (>3 mm), pericholecystic fluid and a sonographic Murphy''s sign (HIDA scan if doubtful). Assess severity (Tokyo guidelines).
Initial (conservative) management: admit; nil by mouth or light diet; IV fluids and correction of electrolytes; analgesia (NSAIDs such as diclofenac, or opioids); antiemetics; IV antibiotics covering gram-negative and anaerobic organisms (e.g. ceftriaxone with metronidazole, or co-amoxiclav); nasogastric tube if vomiting; monitor temperature, pulse, pain and abdominal signs. Most patients settle in 2-3 days.
Definitive treatment: early laparoscopic cholecystectomy, ideally within 72 hours (and up to a week) of onset, in the same admission - it reduces recurrence and hospital stay. If early surgery is not possible, delayed (interval) cholecystectomy after 6-8 weeks.
Complicated cases: empyema, gangrene or perforation of the gallbladder need urgent surgery; very ill or unfit patients can have percutaneous cholecystostomy. Associated common bile duct stones are removed by ERCP. Diabetics and the elderly need close watch (emphysematous cholecystitis). Advise a low-fat diet until surgery.', null, '[{"point": "Diagnosis: RUQ pain, fever, Murphy''s sign; leucocytosis, LFT, amylase/ lipase; ultrasound (stones, thick wall, pericholecystic fluid, sonographic Murphy''s)", "marks": 1}, {"point": "Conservative/ initial: admit, nil by mouth or light diet, IV fluids, analgesia (NSAID/ opioid), antiemetic, IV antibiotics (e.g. ceftriaxone + metronidazole/ co-amoxiclav), monitor", "marks": 1.5}, {"point": "Definitive: early laparoscopic cholecystectomy within 72 h (up to 1 week) of onset; or interval cholecystectomy after 6-8 weeks if early surgery not possible", "marks": 1.5}, {"point": "Complications/ unfit patients: empyema, gangrene, perforation - urgent surgery or percutaneous cholecystostomy; ERCP if CBD stones; advice", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write a short note on the medical management of peptic ulcer disease. (5 marks)', 'Peptic ulcer disease (gastric and duodenal ulcers) is caused mainly by Helicobacter pylori infection and by NSAIDs/ aspirin; smoking and alcohol delay healing. Medical management aims to relieve symptoms, heal the ulcer, remove the cause and prevent recurrence and complications.
1. General measures: stop NSAIDs and aspirin where possible; stop smoking; avoid alcohol and foods that worsen symptoms; regular meals; reduce stress.
2. Acid suppression: proton pump inhibitors are the drugs of choice - omeprazole 20-40 mg (or pantoprazole 40 mg, esomeprazole) once or twice daily before food for 4 weeks (duodenal) to 8 weeks (gastric ulcer). H2-receptor antagonists (famotidine; ranitidine formerly) are an alternative; antacids (aluminium/ magnesium hydroxide) give quick symptom relief. Mucosal protective agents: sucralfate, bismuth; misoprostol (prostaglandin analogue) for NSAID users.
3. H. pylori: test every patient (urea breath test, stool antigen, or rapid urease test/ histology on biopsy) and eradicate if positive. Standard triple therapy: PPI twice daily + amoxicillin 1 g twice daily + clarithromycin 500 mg twice daily for 7-14 days (metronidazole 400-500 mg twice daily instead of amoxicillin in penicillin allergy). Where clarithromycin resistance is high or treatment fails: bismuth quadruple therapy (PPI, bismuth, tetracycline, metronidazole) for 10-14 days. Confirm eradication with a breath or stool test at least 4 weeks after antibiotics.
4. NSAID-related ulcers: stop the NSAID; if it must continue, use the lowest dose with PPI cover or a COX-2 selective drug.
5. Follow-up: repeat endoscopy for gastric ulcers after 6-8 weeks to confirm healing and exclude malignancy; refer urgently for alarm features or complications (bleeding, perforation, gastric outlet obstruction), which may need endoscopic therapy or surgery.', null, '[{"point": "General: stop NSAIDs/ aspirin if possible, stop smoking and alcohol, regular meals; treat cause", "marks": 1}, {"point": "Acid suppression: proton pump inhibitor (omeprazole 20-40 mg, pantoprazole) for 4-8 weeks; H2 blockers (famotidine/ ranitidine) as alternative; antacids for symptoms", "marks": 1.5}, {"point": "Test for H. pylori (urea breath test, stool antigen, biopsy urease) and eradicate: triple therapy PPI + amoxicillin 1 g + clarithromycin 500 mg twice daily (metronidazole if penicillin allergy) for 7-14 days, or bismuth quadruple therapy; confirm eradication", "marks": 1.5}, {"point": "NSAID ulcer: PPI, use COX-2/ PPI cover if NSAID must continue; misoprostol; sucralfate; follow-up endoscopy for gastric ulcer (exclude cancer); refer for complications (bleeding, perforation, obstruction)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
A 40-year-old man developed abdominal pain and was taken to the emergency department after 8 hours. He had fever and vomiting.
The doctor on duty in the emergency department learnt that the patient''s pain started in the periumbilical area and now the pain is mostly in the right iliac area.
On examination, the patient was conscious, with no pallor or icterus. Blood pressure was 90/50 mmHg, pulse 120/minute and regular.
There was rebound tenderness in the right iliac fossa and bowel sounds were present.
The patient was not on any medications and had no similar history in the past.

1. What is the most probable diagnosis of the case? (2 marks)', 'Acute appendicitis - the classic shift of pain from the periumbilical region to the right iliac fossa, with fever, vomiting and rebound tenderness in the right iliac fossa. The low blood pressure (90/50 mmHg) and tachycardia (120/min) suggest complicated appendicitis (perforation with localised/ spreading peritonitis) with sepsis and early septic or hypovolaemic shock.', null, '[{"point": "Acute appendicitis (shifting periumbilical pain to RIF, fever, vomiting, rebound tenderness)", "marks": 1}, {"point": "Likely complicated (perforation/ peritonitis) with sepsis and shock - hypotension 90/50, pulse 120", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2019-case1', 1, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
A 40-year-old man developed abdominal pain and was taken to the emergency department after 8 hours. He had fever and vomiting.
The doctor on duty in the emergency department learnt that the patient''s pain started in the periumbilical area and now the pain is mostly in the right iliac area.
On examination, the patient was conscious, with no pallor or icterus. Blood pressure was 90/50 mmHg, pulse 120/minute and regular.
There was rebound tenderness in the right iliac fossa and bowel sounds were present.
The patient was not on any medications and had no similar history in the past.

2. Name 5 positions of appendix. (5 marks)', '1. Retrocaecal (behind the caecum) - the commonest, about 65-75%. 2. Pelvic (hanging over the pelvic brim) - about 20-30%. 3. Subcaecal (below the caecum). 4. Pre-ileal (in front of the terminal ileum). 5. Post-ileal (behind the terminal ileum). Others: paracaecal/ paracolic (beside the caecum), and subhepatic (in malrotation or an undescended caecum). (The base is constant - where the three taeniae coli meet on the caecum.)', null, '[{"point": "Any five (1 each): retrocaecal (commonest, about 65-75%); pelvic (about 20-30%); subcaecal; pre-ileal; post-ileal; paracaecal/ paracolic; subhepatic (high)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2019-case1', 2, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
A 40-year-old man developed abdominal pain and was taken to the emergency department after 8 hours. He had fever and vomiting.
The doctor on duty in the emergency department learnt that the patient''s pain started in the periumbilical area and now the pain is mostly in the right iliac area.
On examination, the patient was conscious, with no pallor or icterus. Blood pressure was 90/50 mmHg, pulse 120/minute and regular.
There was rebound tenderness in the right iliac fossa and bowel sounds were present.
The patient was not on any medications and had no similar history in the past.

3. Where is McBurney''s point? (2 marks)', 'McBurney''s point lies on the line joining the right anterior superior iliac spine to the umbilicus (the spino-umbilical line), at the junction of the lateral one-third and the medial two-thirds of this line (about 5 cm from the ASIS). It is the surface marking of the base of the appendix and the usual site of maximum tenderness in acute appendicitis.', null, '[{"point": "On the spino-umbilical line (right anterior superior iliac spine to umbilicus)", "marks": 1}, {"point": "At the junction of its lateral one-third and medial two-thirds - surface marking of the base of the appendix; point of maximum tenderness", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2019-case1', 3, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
A 40-year-old man developed abdominal pain and was taken to the emergency department after 8 hours. He had fever and vomiting.
The doctor on duty in the emergency department learnt that the patient''s pain started in the periumbilical area and now the pain is mostly in the right iliac area.
On examination, the patient was conscious, with no pallor or icterus. Blood pressure was 90/50 mmHg, pulse 120/minute and regular.
There was rebound tenderness in the right iliac fossa and bowel sounds were present.
The patient was not on any medications and had no similar history in the past.

4. Write the clinical features of appendicitis. (15 marks)', 'Symptoms:
- Abdominal pain: begins as vague, colicky periumbilical (central) pain from distension of the appendix (visceral pain, T10), then after some hours shifts to the right iliac fossa and becomes constant and sharp when the parietal peritoneum is inflamed; made worse by movement, walking and coughing.
- Anorexia is almost always present; nausea and vomiting follow the onset of pain (Murphy''s triad/ sequence: pain, then vomiting, then fever).
- Low-grade fever.
- Bowel: constipation is common; diarrhoea may occur with a pelvic appendix irritating the rectum.
- Urinary frequency or dysuria when the inflamed appendix lies near the bladder or ureter.
Signs:
- General: patient lies still, looks unwell, flushed; low-grade pyrexia (37.5-38.5 °C); tachycardia; furred tongue and foetor oris; the right hip may be held flexed.
- Abdomen: localised tenderness, guarding and rigidity in the right iliac fossa, maximal over McBurney''s point; rebound tenderness (Blumberg''s sign); pain on coughing or percussion tenderness; Rovsing''s sign (pressure in the left iliac fossa causes pain in the right iliac fossa); cutaneous hyperaesthesia in Sherren''s triangle.
- Psoas sign (pain on extension of the right hip) - retrocaecal appendix; obturator sign (pain on internal rotation of the flexed right hip) - pelvic appendix.
- Per rectal (or vaginal) examination: tenderness on the right side, especially with a pelvic appendix.
Variations: retrocaecal appendix - pain in the flank or loin and few anterior signs; pelvic appendix - suprapubic pain, diarrhoea, urinary symptoms and rectal tenderness; infants, the elderly and pregnant women have atypical features and perforate earlier.
Complicated appendicitis: perforation causes high fever, increasing pain, generalised tenderness and rigidity, distension, absent bowel sounds and shock (as in this patient''s hypotension and tachycardia); an appendix mass (tender mass in the RIF after 3-5 days) or abscess (swinging fever).
Support: raised white cell count with neutrophilia and CRP; Alvarado score (migratory pain, anorexia, nausea/ vomiting, RIF tenderness, rebound, fever, leucocytosis, left shift); ultrasound or CT when the diagnosis is doubtful.', null, '[{"point": "Symptoms: periumbilical/ central colicky pain shifting to RIF (visceral then somatic), worse on movement/ coughing; anorexia (almost always), nausea, vomiting after the pain (Murphy''s sequence); low-grade fever; sometimes diarrhoea (pelvic), urinary frequency/ dysuria", "marks": 5}, {"point": "General signs: low-grade fever 37.5-38.5 °C, tachycardia, flushed face, furred tongue/ foetor oris, patient lies still, limp/ hip flexed (psoas)", "marks": 3}, {"point": "Abdominal signs: tenderness and guarding at McBurney''s point, rebound tenderness (Blumberg), Rovsing''s sign, cough/ percussion tenderness, psoas sign (retrocaecal), obturator sign (pelvic), rectal/ vaginal tenderness on right (pelvic); hyperaesthesia (Sherren''s triangle)", "marks": 5}, {"point": "Variations/ complications: retrocaecal - loin pain, few signs; pelvic - diarrhoea, urinary symptoms, rectal tenderness; children/ elderly/ pregnancy atypical; perforation - generalised peritonitis, high fever, shock; mass/ abscess; Alvarado score, raised WBC", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2019-case1', 4, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
A 40-year-old man developed abdominal pain and was taken to the emergency department after 8 hours. He had fever and vomiting.
The doctor on duty in the emergency department learnt that the patient''s pain started in the periumbilical area and now the pain is mostly in the right iliac area.
On examination, the patient was conscious, with no pallor or icterus. Blood pressure was 90/50 mmHg, pulse 120/minute and regular.
There was rebound tenderness in the right iliac fossa and bowel sounds were present.
The patient was not on any medications and had no similar history in the past.

5. What are the components of appendix mass? (3 marks)', 'An appendix mass is the inflamed (often perforated) appendix walled off by the body''s defences. Its components are: (1) the inflamed appendix; (2) the greater omentum, which wraps around it; and (3) adherent, oedematous loops of the terminal ileum and the caecum (with the inflamed parietal peritoneum). It usually forms 3-5 days after the onset of appendicitis; if pus collects inside, it becomes an appendix abscess.', null, '[{"point": "Inflamed (often perforated) appendix", "marks": 1}, {"point": "Greater omentum wrapped around it", "marks": 1}, {"point": "Adherent loops of terminal ileum and caecum (with oedematous parietal peritoneum)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2019-case1', 5, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
A 40-year-old man developed abdominal pain and was taken to the emergency department after 8 hours. He had fever and vomiting.
The doctor on duty in the emergency department learnt that the patient''s pain started in the periumbilical area and now the pain is mostly in the right iliac area.
On examination, the patient was conscious, with no pallor or icterus. Blood pressure was 90/50 mmHg, pulse 120/minute and regular.
There was rebound tenderness in the right iliac fossa and bowel sounds were present.
The patient was not on any medications and had no similar history in the past.

6. Write 8 differential diagnosis of an appendix mass. (8 marks)', 'Differential diagnosis of a mass in the right iliac fossa:
1. Carcinoma of the caecum (especially in older patients). 2. Ileocaecal tuberculosis (common in Bhutan and South Asia). 3. Crohn''s disease of the terminal ileum. 4. Amoebic mass (amoeboma) of the caecum. 5. Actinomycosis. 6. Ovarian cyst or tumour (including torsion) in women. 7. Tubo-ovarian mass or abscess (PID), or ectopic pregnancy. 8. Psoas abscess (e.g. tuberculous spine). Others: enlarged iliac lymph nodes or lymphoma, intussusception, mucocele of the appendix or carcinoid tumour, pelvic (ectopic) or transplanted kidney, iliac artery aneurysm, undescended testis (in males), and a distended gallbladder in a low position.', null, '[{"point": "Any eight (1 each) of a right iliac fossa mass: carcinoma of the caecum/ ascending colon; ileocaecal tuberculosis; Crohn''s disease (terminal ileitis); amoebic mass (amoeboma); actinomycosis; ovarian cyst/ tumour (or torsion); tubo-ovarian mass/ abscess or ectopic pregnancy; psoas abscess; enlarged iliac lymph nodes/ lymphoma; intussusception; mucocele of appendix/ carcinoid; ectopic/ transplanted kidney; iliac artery aneurysm; undescended testis", "marks": 8}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2019-case1', 6, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C1Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
A 40-year-old man developed abdominal pain and was taken to the emergency department after 8 hours. He had fever and vomiting.
The doctor on duty in the emergency department learnt that the patient''s pain started in the periumbilical area and now the pain is mostly in the right iliac area.
On examination, the patient was conscious, with no pallor or icterus. Blood pressure was 90/50 mmHg, pulse 120/minute and regular.
There was rebound tenderness in the right iliac fossa and bowel sounds were present.
The patient was not on any medications and had no similar history in the past.

7. What is the name of the regime for management of an appendix mass? (2 marks)', 'The Ochsner-Sherren (conservative) regime: bed rest, nil by mouth with IV fluids (nasogastric aspiration if vomiting), IV antibiotics (e.g. ceftriaxone with metronidazole), analgesia, and close monitoring with a chart of pulse, temperature, pain and the size of the mass (marked on the skin). Most masses resolve; interval appendicectomy (often laparoscopic) may be done after 6-8 weeks, and older patients need colonoscopy or CT to exclude a caecal carcinoma.', null, '[{"point": "Ochsner-Sherren regime (conservative management)", "marks": 1}, {"point": "Outline: nil by mouth/ IV fluids, antibiotics, analgesia, chart pulse, temperature and mass size; interval appendicectomy after 6-8 weeks", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2019-case1', 7, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C1Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C1Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C1Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
A 40-year-old man developed abdominal pain and was taken to the emergency department after 8 hours. He had fever and vomiting.
The doctor on duty in the emergency department learnt that the patient''s pain started in the periumbilical area and now the pain is mostly in the right iliac area.
On examination, the patient was conscious, with no pallor or icterus. Blood pressure was 90/50 mmHg, pulse 120/minute and regular.
There was rebound tenderness in the right iliac fossa and bowel sounds were present.
The patient was not on any medications and had no similar history in the past.

8. How will you differentiate acute appendicitis and acute cholecystitis? (5 marks)', 'Acute appendicitis vs acute cholecystitis:
- Site of pain: appendicitis - begins periumbilically and shifts to the right iliac fossa; cholecystitis - right upper quadrant/ epigastrium, radiating to the right shoulder tip or the inferior angle of the right scapula.
- Patient and history: appendicitis - any age, commonest in the young, no relation to meals; cholecystitis - typically middle-aged, overweight women ("fat, fertile, female, forty"), pain often after a fatty meal, previous attacks of biliary colic, dyspepsia.
- Signs: appendicitis - tenderness and rebound at McBurney''s point, Rovsing''s, psoas and obturator signs, right-sided rectal tenderness; cholecystitis - tenderness and guarding in the right hypochondrium, positive Murphy''s sign, sometimes a palpable tender gallbladder or mass, mild jaundice (if stones in the bile duct).
- Investigations: ultrasound shows a non-compressible appendix >6 mm with periappendiceal fluid (or CT) in appendicitis, but gallstones, a thickened gallbladder wall, pericholecystic fluid and a sonographic Murphy''s sign in cholecystitis (HIDA scan: non-filling gallbladder); liver function tests are often deranged in cholecystitis.
- (A high retrocaecal/ subhepatic appendix, or a low gallbladder, can mimic each other - imaging decides.)', null, '[{"point": "Site/ radiation: appendicitis - periumbilical pain shifting to RIF; cholecystitis - RUQ/ epigastric pain radiating to right shoulder/ scapula", "marks": 1}, {"point": "History: appendicitis - any age, often young; cholecystitis - typically middle-aged women (4 Fs), after fatty meal, previous biliary colic", "marks": 1}, {"point": "Signs: McBurney''s tenderness, Rovsing''s, psoas/ obturator vs Murphy''s sign, tender RUQ, palpable gallbladder, jaundice possible", "marks": 1.5}, {"point": "Investigations: ultrasound - inflamed non-compressible appendix >6 mm vs gallstones, thick wall, pericholecystic fluid, sonographic Murphy''s; LFT raised in cholecystitis; CT/ HIDA", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2019-case1', 8, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C1Q8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1Q8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
A 40-year-old man developed abdominal pain and was taken to the emergency department after 8 hours. He had fever and vomiting.
The doctor on duty in the emergency department learnt that the patient''s pain started in the periumbilical area and now the pain is mostly in the right iliac area.
On examination, the patient was conscious, with no pallor or icterus. Blood pressure was 90/50 mmHg, pulse 120/minute and regular.
There was rebound tenderness in the right iliac fossa and bowel sounds were present.
The patient was not on any medications and had no similar history in the past.

9. Write four criteria to stop conservative treatment? (4 marks)', 'The Ochsner-Sherren regime is stopped and surgery (drainage of an abscess or appendicectomy/ laparotomy) is done if: 1. the pulse rate rises; 2. the pain and tenderness increase or spread (signs of generalised peritonitis); 3. the mass increases in size (or does not resolve); 4. the temperature rises or a swinging fever develops (abscess formation). Also: persistent vomiting or increasing nasogastric aspirate (intestinal obstruction), a rising white cell count, or general deterioration of the patient.', null, '[{"point": "Any four (1 each): rising pulse rate/ tachycardia; increasing or spreading pain and tenderness (generalised peritonitis); increase in size of the mass; rising temperature/ swinging fever (abscess); persistent vomiting or increasing nasogastric aspirate/ intestinal obstruction; rising white cell count; deterioration of general condition", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2019-case1', 9, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C1Q9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1Q9' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C1Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
A 40-year-old man developed abdominal pain and was taken to the emergency department after 8 hours. He had fever and vomiting.
The doctor on duty in the emergency department learnt that the patient''s pain started in the periumbilical area and now the pain is mostly in the right iliac area.
On examination, the patient was conscious, with no pallor or icterus. Blood pressure was 90/50 mmHg, pulse 120/minute and regular.
There was rebound tenderness in the right iliac fossa and bowel sounds were present.
The patient was not on any medications and had no similar history in the past.

10. Write about the acute appendicitis in pregnancy. (4 marks)', 'Acute appendicitis is the commonest non-obstetric surgical emergency in pregnancy (about 1 in 1000-1500 pregnancies), most often in the second trimester. Diagnosis is difficult: the enlarging uterus pushes the appendix upwards and laterally, so pain and tenderness may be in the right flank or right upper quadrant in late pregnancy; nausea, vomiting and a raised white cell count are common in normal pregnancy; the lax abdominal wall reduces guarding and rebound; it may be confused with pyelonephritis, ovarian torsion, abruption or preterm labour. Ultrasound (graded compression) is the first test, and MRI without contrast when it is not conclusive; CT is avoided if possible. Management: early surgery - delay leads to perforation, which greatly increases fetal loss (up to about 20-35%) and maternal morbidity. Laparoscopic appendicectomy is safe in the first and second trimesters; in late pregnancy an open incision over the point of maximum tenderness is used. The mother is placed in left lateral tilt, the fetus monitored, antibiotics given, and an obstetrician involved (tocolysis or steroids if preterm labour threatens).', null, '[{"point": "Commonest non-obstetric surgical emergency in pregnancy (about 1 in 1000-1500), commoner in 2nd trimester", "marks": 1}, {"point": "Diagnosis difficult: appendix pushed upwards and laterally by the uterus (RUQ/ flank pain later), nausea/ vomiting and leucocytosis normal in pregnancy, guarding less; ultrasound, MRI", "marks": 1.5}, {"point": "Management: early appendicectomy (laparoscopic in 1st-2nd trimester, open over point of maximal tenderness later), left lateral tilt, fetal monitoring, tocolysis if needed; delay/ perforation greatly raises fetal loss and maternal risk", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2019-case1', 10, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C1Q10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1Q10' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C1Q10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
A 30-year-old multigravida had a normal delivery at 41 weeks of gestation at JDWNR hospital. The placenta was delivered 15 minutes after delivery and the blood loss was within normal limits. The condition of the baby was good and was breast fed within 30 minutes of delivery.
The immediate post-delivery blood pressure was 120/78 mmHg and pulse rate was 88/minute. The abdomen was soft and the uterus was firm in consistency.
The patient complained of giddiness 1 hour after the delivery. The nurse on duty checked the blood pressure and it was 80/60 mmHg and there was profuse bleeding per vagina. The estimated blood loss was 1000 ml. The abdomen was soft and the uterus had become soft.

1. What is the immediate management? (8 marks)', 'This is primary postpartum haemorrhage (blood loss of 500 mL or more within 24 hours of vaginal birth; here 1000 mL with shock - BP 80/60). Immediate management (resuscitation and arrest of bleeding at the same time):
1. Call for help - senior obstetrician, anaesthetist, extra midwives and nurses; alert the blood bank and laboratory; one person records events and fluids.
2. Airway, breathing, circulation: high-flow oxygen by mask (10-15 L/min); lie the woman flat with legs raised; keep her warm.
3. Two large-bore IV cannulas (14-16 G); take blood for haemoglobin, grouping and cross-matching (at least 4 units), coagulation profile and fibrinogen, renal function.
4. Rapid infusion of warmed crystalloid (Ringer''s lactate or normal saline, up to 2 L) and then blood (O-negative uncrossmatched if needed) and blood products as required.
5. Stop the bleeding: rub up a contraction by uterine (fundal) massage and expel clots; oxytocin 10 IU IV slowly (or IM), then an infusion of 20-40 IU in 1 L of fluid; tranexamic acid 1 g IV over 10 minutes (within 3 hours of birth; a second dose after 30 minutes if bleeding continues).
6. Insert a Foley catheter to empty the bladder (helps contraction) and to monitor urine output.
7. Monitor pulse, BP, respiration, SpO2, urine output and ongoing blood loss (weigh pads) every 5-15 minutes, and look for the cause (tone, trauma, tissue, thrombin) - check the placenta for completeness and examine the genital tract.', null, '[{"point": "Call for help (obstetrician, anaesthetist, senior midwife), shout for the team; ABC, oxygen by mask, lie flat/ legs raised, keep warm", "marks": 2}, {"point": "Two large-bore IV cannulas (14-16 G); blood for Hb, grouping and cross-match (4 units), coagulation; rapid crystalloid (Ringer''s lactate/ normal saline) - warm; blood transfusion as soon as possible", "marks": 2}, {"point": "Uterine massage (rub up a contraction), expel clots; oxytocin 10 IU IV/ IM then infusion (20-40 IU in 1 L); tranexamic acid 1 g IV over 10 min (within 3 h of birth, repeat after 30 min if bleeding continues)", "marks": 2.5}, {"point": "Catheterise the bladder (empty, monitor output); monitor pulse, BP, SpO2, blood loss; record; check placenta and genital tract for other causes", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2019-case2', 1, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
A 30-year-old multigravida had a normal delivery at 41 weeks of gestation at JDWNR hospital. The placenta was delivered 15 minutes after delivery and the blood loss was within normal limits. The condition of the baby was good and was breast fed within 30 minutes of delivery.
The immediate post-delivery blood pressure was 120/78 mmHg and pulse rate was 88/minute. The abdomen was soft and the uterus was firm in consistency.
The patient complained of giddiness 1 hour after the delivery. The nurse on duty checked the blood pressure and it was 80/60 mmHg and there was profuse bleeding per vagina. The estimated blood loss was 1000 ml. The abdomen was soft and the uterus had become soft.

2. What is the most likely cause of PPH in this patient? Give reasons. (5 marks)', 'The most likely cause is uterine atony (atonic PPH - failure of the uterus to contract and retract after delivery), the commonest cause of PPH (about 70-80%).
Reasons: (1) the uterus, which was firm immediately after delivery, has become soft (boggy) at the time of bleeding; (2) the bleeding is profuse and from the uterus an hour after delivery; (3) the placenta was delivered in 15 minutes and blood loss was normal at that time, which makes retained placenta less likely (though retained fragments must still be excluded by checking the placenta); (4) it was a normal (spontaneous) delivery without instruments, so genital tract trauma is less likely, and with trauma the uterus would stay firm; (5) she is a multigravida and was post-term (41 weeks) - possible risk factors for atony; no history suggests a bleeding disorder.', null, '[{"point": "Uterine atony (atonic PPH) - ''tone''", "marks": 2}, {"point": "Reasons: uterus was firm after delivery and has become soft/ boggy; bleeding started after 1 h; placenta delivered normally after 15 min (complete), normal delivery (no instruments); multigravida, post-term (41 weeks) - risk factors", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2019-case2', 2, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
A 30-year-old multigravida had a normal delivery at 41 weeks of gestation at JDWNR hospital. The placenta was delivered 15 minutes after delivery and the blood loss was within normal limits. The condition of the baby was good and was breast fed within 30 minutes of delivery.
The immediate post-delivery blood pressure was 120/78 mmHg and pulse rate was 88/minute. The abdomen was soft and the uterus was firm in consistency.
The patient complained of giddiness 1 hour after the delivery. The nurse on duty checked the blood pressure and it was 80/60 mmHg and there was profuse bleeding per vagina. The estimated blood loss was 1000 ml. The abdomen was soft and the uterus had become soft.

3. Describe the management of PPH due to the other causes (trauma, retained tissue and coagulopathy), and the steps if bleeding from atony does not stop. (15 marks)', 'PPH has four causes - the "4 Ts": Tone, Trauma, Tissue and Thrombin.
1. Tone (atony) not responding to massage and oxytocin: bimanual uterine compression (or external aortic compression) while drugs are given; ergometrine 0.2 mg IM or slow IV (repeat after 15 minutes; avoid in hypertension, pre-eclampsia and heart disease); misoprostol 800 µg sublingually; carboprost (15-methyl PGF2α) 0.25 mg IM every 15 minutes up to 8 doses (avoid in asthma); tranexamic acid. If bleeding continues: intrauterine balloon tamponade (Bakri or condom catheter), non-pneumatic anti-shock garment while transferring; then examination under anaesthesia and surgery - B-Lynch (compression) suture, bilateral uterine artery ligation, internal iliac artery ligation, interventional radiology embolisation where available, and finally hysterectomy.
2. Trauma: examine the perineum, vagina and cervix in good light with a speculum and assistance (in theatre under anaesthesia if needed); repair cervical and vaginal tears and episiotomy/ perineal tears with absorbable sutures, starting above the apex; evacuate and ligate vulval or vaginal haematomas; ruptured uterus - laparotomy with repair or hysterectomy; acute uterine inversion - immediate manual replacement (Johnson''s manoeuvre) or hydrostatic replacement (O''Sullivan''s method), treat shock, then oxytocin to keep it contracted.
3. Tissue: retained placenta - manual removal of the placenta under anaesthesia with IV antibiotics and oxytocin infusion; retained cotyledons or membranes - exploration of the uterine cavity and evacuation (suction or blunt curettage), antibiotics; morbidly adherent placenta (accreta) - usually hysterectomy (conservative management only in specialist centres); clots - expel by massage.
4. Thrombin (coagulopathy) - e.g. disseminated intravascular coagulation from abruption, amniotic fluid embolism, sepsis, severe pre-eclampsia/ HELLP, intrauterine death, or a known bleeding disorder or anticoagulant use: treat the cause; check platelet count, PT/ APTT and fibrinogen; give fresh frozen plasma, cryoprecipitate (or fibrinogen concentrate), platelets and packed cells using the massive transfusion protocol; tranexamic acid; haematologist''s advice; reverse anticoagulants.
Throughout: continue resuscitation, monitoring and a fluid/ blood balance chart; ICU care after major PPH; antibiotics; document and debrief.', null, '[{"point": "Atony not responding: bimanual uterine compression/ aortic compression; ergometrine 0.2 mg IM/ IV (not in hypertension), misoprostol 800 µg sublingual, carboprost 0.25 mg IM every 15 min (max 8; not in asthma); intrauterine balloon tamponade; then surgery - B-Lynch suture, uterine/ internal iliac artery ligation, embolisation, hysterectomy", "marks": 5}, {"point": "Trauma: examine in good light (speculum) under anaesthesia; repair cervical, vaginal and perineal tears; drain/ evacuate haematoma; uterine rupture - laparotomy and repair or hysterectomy; uterine inversion - immediate manual replacement (Johnson), hydrostatic (O''Sullivan), then oxytocin", "marks": 4}, {"point": "Tissue: retained placenta - manual removal under anaesthesia with antibiotics; retained fragments/ membranes - exploration of the uterus/ evacuation (suction curettage); morbidly adherent placenta - hysterectomy or conservative management", "marks": 3.5}, {"point": "Thrombin (coagulopathy, e.g. DIC from abruption, sepsis, AFE, pre-eclampsia/ HELLP): treat cause, FFP, cryoprecipitate/ fibrinogen, platelets, tranexamic acid, haematology advice; massive transfusion protocol", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2019-case2', 3, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
A 30-year-old multigravida had a normal delivery at 41 weeks of gestation at JDWNR hospital. The placenta was delivered 15 minutes after delivery and the blood loss was within normal limits. The condition of the baby was good and was breast fed within 30 minutes of delivery.
The immediate post-delivery blood pressure was 120/78 mmHg and pulse rate was 88/minute. The abdomen was soft and the uterus was firm in consistency.
The patient complained of giddiness 1 hour after the delivery. The nurse on duty checked the blood pressure and it was 80/60 mmHg and there was profuse bleeding per vagina. The estimated blood loss was 1000 ml. The abdomen was soft and the uterus had become soft.

4. Mention five risk factors for PPH and explain them. (5 marks)', '1. Overdistension of the uterus - multiple pregnancy, polyhydramnios or a big baby (macrosomia): the overstretched muscle contracts and retracts poorly after delivery (atony).
2. Grand multiparity (five or more births): the uterus has more fibrous tissue and less muscle, so it contracts less well; such women are also often older and anaemic.
3. Prolonged or augmented labour (long oxytocin infusion) or precipitate labour: the myometrium is exhausted (or its oxytocin receptors desensitised) and does not contract well; prolonged labour also brings infection.
4. Previous PPH or retained placenta, or previous caesarean section: increased risk of recurrence and of placenta praevia/ accreta, which bleed from the poorly contracting lower segment or adherent placenta.
5. Antepartum haemorrhage - placenta praevia (lower segment contracts poorly) and placental abruption (couvelaire uterus and DIC).
Others: anaemia (a woman tolerates less blood loss), pre-eclampsia and coagulation disorders or anticoagulants, instrumental delivery and episiotomy (trauma), general anaesthesia with halogenated agents and tocolytic drugs (uterine relaxation), chorioamnionitis, obesity and maternal age over 35 years.', null, '[{"point": "Any five, each named and explained (1 each): overdistended uterus (multiple pregnancy, polyhydramnios, macrosomia) - stretched muscle contracts poorly; grand multiparity - more fibrous tissue; prolonged/ precipitate or augmented labour (oxytocin) - exhausted myometrium; previous PPH or caesarean section/ placenta praevia, accreta, abruption; anaemia - less tolerance of blood loss; pre-eclampsia, coagulopathy/ anticoagulants; instrumental delivery/ episiotomy - trauma; general anaesthesia/ tocolytics (relax uterus); chorioamnionitis; obesity, age >35", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2019-case2', 4, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
A 30-year-old multigravida had a normal delivery at 41 weeks of gestation at JDWNR hospital. The placenta was delivered 15 minutes after delivery and the blood loss was within normal limits. The condition of the baby was good and was breast fed within 30 minutes of delivery.
The immediate post-delivery blood pressure was 120/78 mmHg and pulse rate was 88/minute. The abdomen was soft and the uterus was firm in consistency.
The patient complained of giddiness 1 hour after the delivery. The nurse on duty checked the blood pressure and it was 80/60 mmHg and there was profuse bleeding per vagina. The estimated blood loss was 1000 ml. The abdomen was soft and the uterus had become soft.

5. How can PPH be prevented? (8 marks)', 'Antenatal: identify and correct anaemia (iron and folic acid; treat worms and malaria where relevant); identify women at high risk (previous PPH or caesarean section, grand multipara, multiple pregnancy, polyhydramnios, placenta praevia, anaemia, bleeding disorders) and plan their delivery in a hospital with blood transfusion and surgical facilities; birth preparedness; know the blood group.
Intrapartum: delivery by a skilled birth attendant in a health facility; partograph to detect and avoid prolonged labour; careful, monitored use of oxytocin for augmentation; avoid unnecessary episiotomy and instrumental delivery; for high-risk women, IV access and cross-matched blood ready.
Third stage - active management of the third stage of labour (AMTSL) for every woman: a uterotonic within one minute of the birth of the baby - oxytocin 10 IU IM/ IV is the drug of choice (alternatives: carbetocin, ergometrine/ syntometrine, or misoprostol 600 µg orally where oxytocin is not available); controlled cord traction by a skilled attendant (with delayed cord clamping after 1-3 minutes); and assessment of uterine tone with massage as needed after delivery of the placenta.
Immediate postpartum: examine the placenta and membranes for completeness and the genital tract for tears and repair them; monitor uterine tone, vaginal bleeding, pulse and BP every 15 minutes for the first 2 hours (the "fourth stage"), then regularly for 24 hours; keep the bladder empty; early breastfeeding (releases oxytocin); a PPH kit, protocols and regular emergency drills for staff; tranexamic acid ready for treatment.', null, '[{"point": "Antenatal: identify and correct anaemia (iron, folic acid), identify risk factors (previous PPH/ CS, multiple pregnancy, praevia), plan delivery in a hospital with blood bank/ surgery; birth preparedness", "marks": 2}, {"point": "Active management of the third stage of labour for every woman: uterotonic within 1 min of birth - oxytocin 10 IU IM (or misoprostol 600 µg orally where no oxytocin; carbetocin/ ergometrine alternatives); controlled cord traction by a skilled attendant; uterine tone assessment/ massage after delivery of the placenta", "marks": 3}, {"point": "Intrapartum: partograph to avoid prolonged labour, careful use of oxytocin, avoid unnecessary episiotomy/ instruments; skilled birth attendant/ facility delivery; IV access and cross-match for high-risk women", "marks": 1.5}, {"point": "Postpartum: check placenta and genital tract, monitor uterine tone, bleeding, pulse and BP every 15 min for the first 2 h; early breastfeeding; tranexamic acid ready; drills/ PPH kit", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2019-case2', 5, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
A 30-year-old multigravida had a normal delivery at 41 weeks of gestation at JDWNR hospital. The placenta was delivered 15 minutes after delivery and the blood loss was within normal limits. The condition of the baby was good and was breast fed within 30 minutes of delivery.
The immediate post-delivery blood pressure was 120/78 mmHg and pulse rate was 88/minute. The abdomen was soft and the uterus was firm in consistency.
The patient complained of giddiness 1 hour after the delivery. The nurse on duty checked the blood pressure and it was 80/60 mmHg and there was profuse bleeding per vagina. The estimated blood loss was 1000 ml. The abdomen was soft and the uterus had become soft.

6. How would you prepare the patient for hysterectomy? (9 marks)', 'Peripartum hysterectomy is a life-saving operation done when other measures fail. Preparation:
1. Decision and consent: the decision is made by the senior obstetrician (with a second opinion if time allows); explain the situation to the patient (if conscious) and her husband/ family - the need for the operation, its risks and the loss of future fertility - and take written informed consent; do not delay surgery once it is needed.
2. Continue resuscitation: two large-bore IV lines (consider a central venous line and an arterial line); warmed fluids; cross-match 4-6 units of packed red cells and arrange fresh frozen plasma, platelets and cryoprecipitate - activate the massive transfusion protocol; correct coagulopathy, hypothermia and acidosis; oxygen.
3. Investigations: haemoglobin, platelet count, coagulation profile (PT, APTT, fibrinogen), blood group and cross-match, renal function and electrolytes, arterial blood gas and lactate.
4. Keep bleeding under control while preparing - bimanual or aortic compression, balloon tamponade, uterotonic and tranexamic acid infusions.
5. Inform and prepare the team: anaesthetist (usually general anaesthesia in an unstable patient; airway assessment, aspiration prophylaxis), the most experienced surgeon available, theatre nurses, blood bank, and book an ICU/ HDU bed; paediatric care for the baby and someone to support the family.
6. Pre-operative steps: Foley catheter to empty the bladder and monitor urine output; prophylactic IV antibiotics (e.g. cefazolin); remove jewellery/ dentures, identity band, skin preparation; position supine with left tilt if needed; cell salvage if available.
7. Documentation of events, drugs, fluids and blood given; after surgery - ICU monitoring, thromboprophylaxis, and debriefing and counselling of the patient and family.', null, '[{"point": "Decision by senior obstetrician; explain to the patient and family and take informed written consent (loss of fertility); do not delay - life-saving", "marks": 2}, {"point": "Resuscitation continues: large-bore IV lines (central/ arterial line if possible), cross-match 4-6 units, FFP, platelets, cryoprecipitate; massive transfusion protocol; correct coagulopathy, hypothermia, acidosis; warm fluids", "marks": 2.5}, {"point": "Investigations: Hb, platelets, PT/ APTT/ fibrinogen, group and cross-match, renal function, electrolytes, ABG/ lactate", "marks": 1.5}, {"point": "Inform anaesthetist (general anaesthesia), theatre team, senior surgeon; Foley catheter; prophylactic IV antibiotics; continue uterotonics/ bimanual or aortic compression/ balloon while moving; ICU bed booked; documentation; thromboprophylaxis afterwards", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 9,
    972, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2019-case2', 6, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C2Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C2Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.5, 1 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'SGLT2 inhibitors such as empagliflozin and dapagliflozin lower blood glucose mainly by', null, 'SGLT2 inhibitors block sodium-glucose co-transporter 2 in the proximal tubule, so less filtered glucose is reabsorbed and more is lost in the urine. Sulfonylureas stimulate insulin release; acarbose slows carbohydrate absorption.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Reducing insulin resistance in muscle', false, 1), ('B', 'Slowing the absorption of carbohydrate from the gut', false, 2), ('C', 'Increasing the excretion of glucose in the urine', true, 3), ('D', 'Stimulating insulin release from beta cells', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A 40-year-old woman has had symmetrical pain and swelling of the small joints of both hands, with morning stiffness lasting more than an hour, for 4 months. Which blood test is the most specific for the likely diagnosis?', null, 'The picture is rheumatoid arthritis. Anti-CCP antibodies are about 95% specific for RA (rheumatoid factor is less specific). ASO is used for rheumatic fever, uric acid for gout, and HLA-B27 for the spondyloarthropathies.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Anti-cyclic citrullinated peptide (anti-CCP) antibody', true, 1), ('B', 'HLA-B27', false, 2), ('C', 'Antistreptolysin O titre', false, 3), ('D', 'Serum uric acid', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A 19-year-old student has fever, sore throat, exudative tonsillitis, enlarged posterior cervical lymph nodes and a palpable spleen. After taking amoxicillin she develops a widespread rash. The most likely diagnosis is', null, 'Fever, pharyngitis, posterior cervical lymphadenopathy and splenomegaly suggest EBV infectious mononucleosis; a rash after amoxicillin or ampicillin is typical. Atypical lymphocytes and a positive heterophile (Monospot) test support it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Infectious mononucleosis (Epstein-Barr virus)', true, 1), ('B', 'Acute lymphoblastic leukaemia', false, 2), ('C', 'Diphtheria', false, 3), ('D', 'Streptococcal tonsillitis', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient with gastric outlet obstruction from a chronic duodenal ulcer has had repeated vomiting for a week. The expected metabolic abnormality is', null, 'Vomiting of gastric contents loses hydrochloric acid, so chloride and H+ fall (metabolic alkalosis); the kidneys conserve sodium in exchange for K+ and H+ (paradoxical aciduria), causing hypokalaemia. Treatment is IV normal saline with potassium.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hyperkalaemic metabolic acidosis', false, 1), ('B', 'Respiratory alkalosis with hyponatraemia only', false, 2), ('C', 'Hypochloraemic, hypokalaemic metabolic alkalosis', true, 3), ('D', 'Hyperchloraemic metabolic acidosis', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A pregnant woman at high risk of pre-eclampsia is advised low-dose aspirin. When should it be started?', null, 'Low-dose aspirin (75-150 mg at night) for women at high risk (previous pre-eclampsia, chronic hypertension, diabetes, renal or autoimmune disease) is started from 12 weeks, ideally before 16 weeks and in any case before 20 weeks (WHO); it does not treat established pre-eclampsia.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Only after 34 weeks of gestation', false, 1), ('B', 'Only after pre-eclampsia has been diagnosed', false, 2), ('C', 'From 12 weeks of gestation (ideally before 16 weeks), continued until delivery or 36 weeks', true, 3), ('D', 'Only during labour', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
commit;

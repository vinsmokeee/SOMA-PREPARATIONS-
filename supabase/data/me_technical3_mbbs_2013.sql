-- ME Paper III (Technical, MBBS / Medicine): BCSE 2013, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'mbbs-medicine', 'MBBS / Medicine' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'mbbs-medicine') is null then raise exception 'unknown specialisation mbbs-medicine'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Gall stones are common among the Bhutanese population. Which statement about gall stones is TRUE?', null, 'About 80% of people with gallstones never have symptoms. Ultrasound (not CT) is the imaging of choice; only about 10-15% of gallstones are radio-opaque on plain X-ray; gallstone ileus follows a cholecysto-enteric fistula, not passage down the bile duct.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Approximately 90% of gallstones are visible on plain abdominal x-ray.', false, 1), ('B', 'Most people with gallstones are asymptomatic.', true, 2), ('C', 'CT is the imaging modality of choice in diagnosing gallstones.', false, 3), ('D', 'Gallstone ileus occurs when a gallstone travels through the bile duct into the small bowel and causes an obstruction.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The main tissues which provide support to the uterus include:', null, 'The main supports of the uterus are the cardinal (transverse cervical, Mackenrodt''s) and uterosacral ligaments with the pelvic floor (levator ani). The round and broad ligaments give little support.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Uterosacral and cardinal ligament', true, 1), ('B', 'Rectus abdominis', false, 2), ('C', 'Round ligament', false, 3), ('D', 'Broad ligaments', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the presence of a positive pregnancy test and vaginal bleeding, the following are possible differential diagnoses if the cervix is closed EXCEPT:', null, 'In incomplete abortion the cervical os is open with products of conception partly passed. Threatened and complete abortion and ectopic pregnancy present with a closed os.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Threatened abortion', false, 1), ('B', 'Complete abortion', false, 2), ('C', 'Ectopic pregnancy', false, 3), ('D', 'Incomplete abortion', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a suspected case of colorectal cancer, the tumor marker that is of clinical use in the work up of that patient is:', null, 'CEA is the marker used in colorectal cancer, mainly for follow-up and detecting recurrence (and as a baseline before surgery). Thyroglobulin is for thyroid cancer, PSA for prostate, AFP for liver and germ-cell tumours.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Thyroglobulin', false, 1), ('B', 'CEA (carcinoembryonic antigen)', true, 2), ('C', 'Serum alpha-fetoprotein', false, 3), ('D', 'Prostate specific antigen', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which ONE investigation would you recommend in the management of a sub-fertile couple?', null, 'A hysterosalpingogram tests tubal patency, a standard part of the work-up. Ovulation is checked by mid-luteal (day 21 in a 28-day cycle) progesterone, not day 25; chlamydia serology is done in the woman; Rhesus status of both partners is not a fertility test.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Chlamydia investigation of the male partner', false, 1), ('B', 'Hysterosalpingogram', true, 2), ('C', 'Day 25 progesterone level in the female with 28 day cycles', false, 3), ('D', 'Rhesus blood group status of both partners', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Obstructive jaundice is diagnosed when:', null, 'Dilatation of the intrahepatic (and common) bile ducts on ultrasound shows mechanical (obstructive) jaundice. Raised AST/ALT suggests hepatocellular injury; coagulopathy occurs in both types.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'All of the above', false, 1), ('B', 'Patient has raised AST and ALT.', false, 2), ('C', 'Patient has Coagulation disorders', false, 3), ('D', 'Ultrasound reveals intrahepatic ductal dilatation', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Most common cancer of the stomach among Bhutanese male population is', null, 'Adenocarcinoma makes up about 90-95% of stomach cancers everywhere, including Bhutan, where stomach cancer is a leading cancer in men. Lymphoma is uncommon; squamous and transitional cell carcinoma are not stomach cancers in practice.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Squamous cell carcinoma', false, 1), ('B', 'Transitional cell carcinoma', false, 2), ('C', 'Adenocarcinoma', true, 3), ('D', 'Lymphoma', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A 38 year old patient, teacher by profession, presents to you with low back ache. Which symptoms would indicate that the patient needs to be referred immediately for further assessment?', null, 'Saddle (perineal) anaesthesia is a red flag for cauda equina syndrome and needs immediate referral and MRI. Pain on movement, sciatica and one-sided numbness are usually managed first in primary care.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Perineal anesthesia', true, 1), ('B', 'Pain made worse by movement', false, 2), ('C', 'Pain radiating to the leg', false, 3), ('D', 'Numbness on one leg', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A 70-year-old man complains of reduced hearing. His audiogram shows sensorineural deafness. What is the likely diagnosis?', null, 'Presbyacusis is bilateral, symmetrical, high-frequency sensorineural hearing loss of old age. Otosclerosis, perforation and (mostly) barotrauma cause conductive loss.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Presbyacusis', true, 1), ('B', 'Otosclerosis', false, 2), ('C', 'Perforation of tympanic membrane', false, 3), ('D', 'Barotrauma', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The management of a patient suffering from symptomatic dengue infection is:', null, 'There is no specific antiviral for dengue: treatment is supportive - rest, paracetamol (no NSAIDs/ aspirin), oral or careful IV fluids and monitoring for warning signs and plasma leakage.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Third generation cephalosporin', false, 1), ('B', 'Intra-venous steroids', false, 2), ('C', 'Supportive therapy', true, 3), ('D', 'Acyclovir', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The condition which is associated with increased risk of skin malignancy is:', null, 'Bowen''s disease is squamous cell carcinoma in situ and can progress to invasive SCC. Acanthosis nigricans is a marker of internal (gastric) malignancy or insulin resistance, not skin cancer; squamous papilloma is benign.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Acanthosis nigricans', false, 1), ('B', 'Squamous papilloma', false, 2), ('C', 'Keratoacanthoma', false, 3), ('D', 'Bowen''s disease', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Factors predisposing to venous thrombosis include all EXCEPT:', null, 'Dehydration (haemoconcentration), thrombophlebitis and paraproteinaemia (hyperviscosity) predispose to venous thrombosis; thrombocytopenia tends to cause bleeding.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Thrombocytopenia', true, 1), ('B', 'Thrombophlebitis', false, 2), ('C', 'Paraproteinaemia', false, 3), ('D', 'Dehydration', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Epstein-Barr virus is implicated in the following cancer except:', null, 'Kaposi''s sarcoma is caused by human herpesvirus 8 (KSHV). EBV is linked with Burkitt''s lymphoma, other B-cell lymphomas (including Hodgkin) and nasopharyngeal carcinoma.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'nasopharyngeal carcinoma', false, 1), ('B', 'B cell lymphoma', false, 2), ('C', 'Kaposi''s sarcoma', true, 3), ('D', 'Burkitt''s lymphoma', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A factory worker has developed pulmonary fibrosis after decades of exposure to one of the pollutants. The most likely inhaled pollutants would be:', null, 'Long exposure to crystalline silica (mining, quarrying, stone cutting, sand blasting) causes silicosis, a nodular pulmonary fibrosis. Tobacco causes mainly COPD; wood dust causes asthma and nasal cancer.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'wood dust', false, 1), ('B', 'ozone', false, 2), ('C', 'tobacco smoke', false, 3), ('D', 'silica', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Fatty change in the liver is due to the accumulation of:', null, 'Fatty change (steatosis) is the accumulation of triglycerides in hepatocytes - from alcohol, obesity, diabetes, starvation or toxins.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'VLDL (very low density lipoproteins)', false, 1), ('B', 'Cholesterol', false, 2), ('C', 'LDL (Low density lipoproteins)', false, 3), ('D', 'Triglycerides', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A 56 year old male has a history of aortic stenosis. Which one of the following is associated with aortic stenosis?', null, 'Aortic stenosis gives an ejection systolic (crescendo-decrescendo) murmur at the right second intercostal space radiating to the carotids, with a slow-rising pulse and a NARROW pulse pressure.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Diastolic murmur', false, 1), ('B', 'Atrial fibrillation', false, 2), ('C', 'Systolic ejection murmur', true, 3), ('D', 'Increased pulse pressure', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The primary treatment for high-altitude pulmonary oedema (HAPE) is', null, 'Immediate descent (at least 300-1000 m) is the primary treatment of HAPE; oxygen, nifedipine and a hyperbaric bag are used while waiting or when descent is impossible. Acetazolamide is for preventing acute mountain sickness.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'oral nifedipine, 10–20 mg, 3 times a day', false, 1), ('B', 'oral acetazolamide, 200 mg, 4 times a day', false, 2), ('C', 'Immediate descent', true, 3), ('D', '100% O2 by mask', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An increase in vaginal discharge is often noted during pregnancy. It may be:', null, 'Discharge in pregnancy is often physiological (raised oestrogen, leucorrhoea), but candidiasis is common in pregnancy and trichomoniasis can also occur, so all three are possible.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'caused by Trichomonas', false, 1), ('B', 'caused by Candidiasis', false, 2), ('C', 'Physiological', false, 3), ('D', 'All of the above', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A 19-year-old woman comes to your office with a complaint of never having had menses. Physical examination shows that she is 1.37 m tall and weighs 42 kg. She lacks breast and pubic hair development. There is webbing of her neck and cubitus valgus. Which of the following is likely to be true?', null, 'Primary amenorrhoea, short stature, no breast development (streak ovaries), webbed neck and cubitus valgus are classic of Turner''s syndrome (45,X).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Turner''s syndrome.', true, 1), ('B', 'Testicular feminization.', false, 2), ('C', 'Klinefelter syndrome.', false, 3), ('D', 'Congenital adrenal hyperplasia.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A 28-year-old woman presents to the OPD with irregular menstrual cycles for 2 months; she gives no history of post-coital bleeding. Her Pap smear shows a high-grade squamous intraepithelial lesion (CIN II). You will refer her to the gynaecologist for:', null, 'A high-grade lesion (HSIL/ CIN II) on cytology needs colposcopy with directed biopsy; treatment (e.g. LEEP/ cone) is decided on the histology.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Laser cone biopsy.', false, 1), ('B', 'Colposcopic assessment & pelvic biopsy.', true, 2), ('C', 'Examination under anesthesia & (D&C)', false, 3), ('D', 'Follow up & repeat pap smear after 6 months.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A 27 year old lady presents to the emergency department with heavy per vaginal bleeding. She gives a history of normal vaginal delivery in the Basic Health Unit two weeks ago. The cause of bleeding most probably is:', null, 'Heavy bleeding two weeks after delivery is secondary PPH (24 hours to 12 weeks); its commonest cause is retained placental tissue (often with infection/ endometritis). Uterine atony is the commonest cause of primary PPH.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'lacerations', false, 1), ('B', 'coagulopathy', false, 2), ('C', 'uterine atony', false, 3), ('D', 'retained placental tissue', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write a short note on physical therapy. (5 marks)', 'Physical therapy (physiotherapy) is the branch of health care that helps people restore, maintain and make the most of their movement, function and independence after injury, illness or disability, using physical methods rather than drugs or surgery.
Main methods:
- Therapeutic exercise: strengthening, stretching, range-of-motion, balance and co-ordination training, aerobic conditioning.
- Manual therapy: joint mobilisation and manipulation, soft-tissue massage.
- Electrotherapy and physical agents: TENS, therapeutic ultrasound, interferential therapy, short-wave diathermy, hot packs, ice, hydrotherapy, traction.
- Chest physiotherapy: breathing exercises, postural drainage, percussion, incentive spirometry.
- Functional training: gait training, use of walking aids, wheelchairs, orthoses and prostheses; patient education and home exercise programmes.
Indications: musculoskeletal problems (fractures after immobilisation, low back and neck pain, sports injuries, arthritis, after joint replacement); neurological conditions (stroke, spinal cord and head injury, Parkinson''s disease, cerebral palsy); cardiorespiratory conditions (after surgery, COPD, cardiac rehabilitation); care of children with developmental delay, the elderly (falls prevention) and women''s health (pelvic floor).
Process: the physiotherapist assesses the patient, sets goals with them, plans and gives treatment, teaches a home programme and reviews progress. Physiotherapy is part of the rehabilitation team with doctors, nurses and occupational therapists, and is offered in hospital physiotherapy units and through community-based rehabilitation. Early physiotherapy shortens hospital stay, prevents complications (contractures, bed sores, chest infection, deep vein thrombosis) and returns people to work and daily life.', null, '[{"point": "Definition: physical therapy (physiotherapy) - treatment to restore, maintain and improve movement, function and quality of life using physical means (exercise, manual therapy, physical agents, education), not drugs or surgery", "marks": 1}, {"point": "Methods: therapeutic exercise (strengthening, stretching, range of motion, balance), manual therapy (mobilisation, massage), electrotherapy (TENS, ultrasound, IFT), heat/ cold, hydrotherapy, traction, chest physiotherapy, gait training, aids and orthoses", "marks": 1.5}, {"point": "Indications: musculoskeletal (fractures, back pain, sports injuries, arthritis), neurological (stroke, spinal injury, cerebral palsy), cardiorespiratory (post-operative, COPD), paediatric and elderly care, women''s health", "marks": 1.5}, {"point": "Process and team: assessment, goals, treatment plan, home programme, review; part of rehabilitation with doctors, nurses, occupational therapists; community-based rehabilitation; physiotherapy units at national/ regional/ district hospitals in Bhutan", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Describe the mechanism of action of non-steroidal anti-inflammatory drugs (NSAIDs). (5 marks)', 'NSAIDs act by inhibiting the enzyme cyclo-oxygenase (COX).
1. Pathway: when cells are injured, phospholipase A2 releases arachidonic acid from membrane phospholipids. COX converts arachidonic acid into prostaglandin G2 and H2, which are then made into prostaglandins (PGE2, PGF2-alpha), prostacyclin (PGI2) and thromboxane A2. NSAIDs block COX and so reduce the formation of all these prostanoids. (They do not block the lipoxygenase pathway that makes leukotrienes.)
2. Isoforms: COX-1 is constitutive - it makes protective prostaglandins in the gastric mucosa, regulates renal blood flow and makes thromboxane in platelets. COX-2 is induced by cytokines at sites of inflammation (and is also present in brain and kidney). Traditional NSAIDs (ibuprofen, diclofenac, naproxen, indomethacin) inhibit both; coxibs (celecoxib, etoricoxib) are COX-2 selective. Aspirin irreversibly acetylates COX (a serine residue), so its antiplatelet effect lasts the life of the platelet (7-10 days); other NSAIDs inhibit reversibly. Paracetamol is a weak peripheral COX inhibitor acting mainly centrally.
3. Resulting actions:
- Anti-inflammatory: less PGE2 and PGI2 means less vasodilatation, oedema and pain at the inflamed site.
- Analgesic: prostaglandins sensitise pain nerve endings to bradykinin and histamine; NSAIDs remove this sensitisation (useful for mild-moderate pain, especially inflammatory pain).
- Antipyretic: pyrogens (IL-1) increase PGE2 in the hypothalamus, which raises the set point; NSAIDs lower it back.
- Antiplatelet: less thromboxane A2 - low-dose aspirin prevents arterial thrombosis.
4. The same mechanism explains the side effects: peptic ulcer and GI bleeding (loss of protective COX-1 prostaglandins), renal impairment, sodium and water retention and raised BP, bronchospasm in aspirin-sensitive asthma (arachidonic acid shunted to leukotrienes), prolonged bleeding, and increased risk of heart attack and stroke with COX-2 selective drugs.', null, '[{"point": "NSAIDs inhibit cyclo-oxygenase (COX), the enzyme converting arachidonic acid (from membrane phospholipids by phospholipase A2) into prostaglandin H2, then prostaglandins, prostacyclin and thromboxane", "marks": 1.5}, {"point": "COX-1 (constitutive: gastric mucosa, platelets, kidney) and COX-2 (induced at sites of inflammation); non-selective NSAIDs block both, coxibs (celecoxib) are COX-2 selective; aspirin acetylates COX irreversibly, others are reversible", "marks": 1.5}, {"point": "Effects: anti-inflammatory (less PGE2/ PGI2 - less vasodilatation, oedema), analgesic (less sensitisation of nociceptors to bradykinin/ histamine), antipyretic (less PGE2 in hypothalamus), antiplatelet (less thromboxane A2 - aspirin)", "marks": 1.5}, {"point": "Side effects follow from the same mechanism: gastric ulcer/ bleeding (COX-1), renal impairment and fluid retention, bronchospasm in aspirin-sensitive asthma, cardiovascular risk with COX-2 selective drugs", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'List the major and minor signs for the clinical diagnosis of HIV/AIDS in children as per the National Guideline for Management of HIV/AIDS in Children and Adults. (5 marks)', 'Clinical case definition of AIDS in children (WHO paediatric case definition used in the national guideline):
Major signs:
1. Weight loss, or abnormally slow growth (failure to thrive).
2. Chronic diarrhoea for more than 1 month.
3. Prolonged fever for more than 1 month (intermittent or constant).
Minor signs:
1. Generalised lymphadenopathy.
2. Oropharyngeal candidiasis (oral thrush).
3. Repeated common infections (otitis media, pharyngitis, pneumonia).
4. Persistent cough for more than 1 month.
5. Generalised dermatitis.
6. Confirmed HIV infection in the mother.
Paediatric AIDS is diagnosed clinically when a child has at least two major signs and at least two minor signs, in the absence of any other known cause of immunosuppression (such as cancer, severe malnutrition or immunosuppressive drugs).
Note: this clinical definition has low sensitivity. Where testing is available, HIV infection in children is confirmed by virological tests (HIV DNA PCR) under 18 months of age and by antibody tests after 18 months, and the child is then staged with the WHO clinical staging (stages 1-4) and started on antiretroviral therapy.', null, '[{"point": "Major signs: weight loss or abnormally slow growth/ failure to thrive; chronic diarrhoea for more than 1 month; prolonged fever for more than 1 month", "marks": 2}, {"point": "Minor signs: generalised lymphadenopathy; oropharyngeal candidiasis; repeated common infections (otitis, pharyngitis); persistent cough for more than 1 month; generalised dermatitis; confirmed HIV infection in the mother", "marks": 2}, {"point": "Rule: paediatric AIDS is diagnosed clinically when at least 2 major and 2 minor signs are present without another known cause of immunosuppression (e.g. cancer, severe malnutrition); confirm by HIV testing (DNA PCR under 18 months, antibody tests above) and stage by WHO clinical stage", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Define the following terms as per Bhutan''s National Tuberculosis Guideline.

a) TB infection (2.5 marks)', 'a) TB infection (latent TB infection): a person who has been infected with Mycobacterium tuberculosis, but whose immune system keeps the bacilli under control in a dormant state. The person has no symptoms or signs of TB, the chest X-ray is normal and sputum is negative, so he or she is not ill and cannot spread TB to others. The infection is shown only by a positive tuberculin skin test (Mantoux) or interferon-gamma release assay. About 5-10% of infected people develop TB disease in their lifetime (much higher with HIV, malnutrition, diabetes, young age or immunosuppressive drugs); preventive therapy (e.g. isoniazid) is given to high-risk groups such as child contacts and people living with HIV.', null, '[{"point": "TB infection (latent TB): infected with Mycobacterium tuberculosis but bacilli are dormant and controlled by the immune system; no symptoms, normal chest X-ray, sputum negative, NOT infectious; shown only by a positive tuberculin skin test/ IGRA; 5-10% lifetime risk of disease (higher in HIV, children, diabetes)", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2013-s4', 1, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Define the following terms as per Bhutan''s National Tuberculosis Guideline.

b) TB disease (2.5 marks)', 'b) TB disease (active TB): the bacilli are actively multiplying and damaging the body, so the person is ill, with symptoms and signs - cough for 2 weeks or more, fever, night sweats, weight loss, loss of appetite, haemoptysis (pulmonary), or symptoms of the organ involved (extrapulmonary). It is confirmed by sputum smear microscopy, Xpert MTB/RIF or culture (bacteriologically confirmed) or diagnosed clinically/ radiologically. A person with pulmonary TB disease can infect others by coughing, and needs a full course of anti-TB treatment (DOTS).', null, '[{"point": "TB disease (active TB): the bacilli multiply and cause illness - symptoms and signs (cough over 2 weeks, fever, night sweats, weight loss) and/ or abnormal X-ray; diagnosed by sputum smear/ Xpert/ culture or clinically; pulmonary TB can spread to others; needs full treatment", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2013-s4', 2, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
Answer the questions on the situations below.

Question 1.1
Ap Dorji, a 70-year-old man from Motithang, was brought to the emergency department of JDWNR Hospital with complaints of central chest pain. The nurses on duty have already given him morphine, oxygen, nitrates and aspirin.
You are the medical officer on duty. Answer the following:
(i) What further questions would you ask him about his pain? (1 mark)
(ii) What further questions would you ask him about his other associated symptoms? (1 mark)
(iii) You suspect he is having an acute MI. What is the most important immediate investigation you would request? (1 mark)
(iv) The ECG shows ST elevation. What would be the next step in your management, considering he is currently stable? (1 mark)
(v) Name two further investigations you would request for this man in the long term. (2 marks)
(vi) What four medications is he likely to be started on before discharge (assuming there are no contraindications)? (4 marks) (10 marks)', '(i) About the pain (SOCRATES): Site - central/ retrosternal? Onset - sudden, at rest or on exertion, when did it start? Character - crushing, heavy, tight, burning, sharp? Radiation - to left arm, jaw, neck, back? Associated features; Timing - how long (more than 20-30 minutes suggests infarction), continuous or coming and going? Exacerbating/ relieving factors - rest, nitrates, posture, breathing, eating? Severity - score out of 10. Has he had similar pain before?
(ii) Associated symptoms: sweating, nausea and vomiting, breathlessness, palpitations, dizziness or fainting, cough or haemoptysis, fever. Also ask about risk factors: smoking, diabetes, hypertension, high cholesterol, family history of heart disease, previous angina/ MI, stroke, current medicines and allergies, and bleeding problems (before thrombolysis).
(iii) A 12-lead ECG, done within 10 minutes of arrival (then cardiac biomarkers - troponin).
(iv) ST-elevation MI needs immediate reperfusion: primary PCI if it can be done within 120 minutes of first medical contact; otherwise (as at most hospitals in Bhutan in 2013) thrombolysis with streptokinase or tenecteplase as soon as possible, ideally within 30 minutes and within 12 hours of pain onset, after excluding contraindications - with clopidogrel and anticoagulation (heparin/ enoxaparin), continuous ECG monitoring in the CCU/ ICU.
(v) Long-term: echocardiography (left ventricular function, wall motion, complications); fasting lipid profile; blood glucose/ HbA1c; exercise stress (treadmill) test for residual ischaemia; coronary angiography (for PCI or bypass surgery); renal function.
(vi) Secondary prevention drugs: 1. Aspirin 75-150 mg daily for life. 2. A P2Y12 inhibitor - clopidogrel 75 mg (or ticagrelor) for 12 months (dual antiplatelet therapy). 3. A beta-blocker - metoprolol, atenolol or bisoprolol. 4. An ACE inhibitor - enalapril or ramipril (ARB if not tolerated). 5. A high-intensity statin - atorvastatin 40-80 mg. (Any four; also sublingual GTN as needed and risk-factor control - stop smoking, diet, exercise.)', null, '[{"point": "(i) Pain: site, onset (sudden/ at rest), character (crushing, heavy, tight), radiation (arm, jaw, neck, back), duration (>20 min), severity, aggravating/ relieving factors (rest, nitrates), previous episodes", "marks": 1}, {"point": "(ii) Associated: sweating, nausea/ vomiting, breathlessness, palpitations, syncope/ dizziness; also risk factors - smoking, diabetes, hypertension, lipids, family history, previous IHD, drugs", "marks": 1}, {"point": "(iii) 12-lead ECG within 10 minutes (then cardiac troponin)", "marks": 1}, {"point": "(iv) Immediate reperfusion: primary PCI if available within 120 min, otherwise thrombolysis (streptokinase/ tenecteplase) within 12 hours of onset, after checking contraindications; with clopidogrel/ heparin", "marks": 1}, {"point": "(v) Any two: echocardiography (LV function), lipid profile, fasting glucose/ HbA1c, exercise stress (treadmill) test, coronary angiography, renal function", "marks": 2}, {"point": "(vi) Aspirin (lifelong), P2Y12 inhibitor (clopidogrel/ ticagrelor, 12 months), beta-blocker (metoprolol/ atenolol), ACE inhibitor (enalapril/ ramipril) or ARB, high-intensity statin (atorvastatin) - any four, 1 mark each", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2013-case1', 1, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
Answer the questions on the situations below.

Question 1.2
Lhaden, a 60-year-old woman, has come to the emergency department with complaints of chest pain. Her attendant says the pain began a few hours ago and she has had it before.
(i) Name three systems which may cause chest pain. (3 marks)
(ii) Give one example of a disease condition for each system. (3 marks)
(iii) Give four contraindications to thrombolysis. (4 marks) (10 marks)', '(i) Systems: 1. Cardiovascular. 2. Respiratory. 3. Gastrointestinal. (Others: musculoskeletal, skin/ nervous - herpes zoster - and psychological.)
(ii) Examples: Cardiovascular - acute myocardial infarction or angina (also pericarditis, aortic dissection). Respiratory - pulmonary embolism (also pneumonia with pleurisy, pneumothorax). Gastrointestinal - gastro-oesophageal reflux disease/ oesophagitis (also peptic ulcer, oesophageal spasm or rupture, biliary colic, pancreatitis). Musculoskeletal - costochondritis (Tietze''s syndrome), rib fracture. Psychological - panic attack.
(iii) Contraindications to thrombolysis:
Absolute: any previous intracranial haemorrhage; ischaemic stroke in the past 3-6 months; known structural cerebral lesion (tumour, arteriovenous malformation); active internal bleeding or known bleeding disorder (menses excepted); suspected aortic dissection; major trauma, surgery or head injury in the past 3 weeks; GI bleeding in the past month.
Relative: uncontrolled hypertension (above 180/110 mmHg); traumatic or prolonged CPR; non-compressible vascular punctures; pregnancy or within one week post-partum; oral anticoagulant therapy; active peptic ulcer; advanced liver disease; previous streptokinase (more than 5 days earlier) or allergy - use another agent.
Any four for full marks.', null, '[{"point": "(i) Three systems, 1 mark each: cardiovascular, respiratory, gastrointestinal (also musculoskeletal, psychological, skin/ nerve)", "marks": 3}, {"point": "(ii) One example each, 1 mark each: cardiac - acute MI/ angina, pericarditis, aortic dissection; respiratory - pulmonary embolism, pneumonia/ pleurisy, pneumothorax; GI - reflux oesophagitis, peptic ulcer, oesophageal spasm/ rupture, gallstones; musculoskeletal - costochondritis, rib fracture; herpes zoster; anxiety", "marks": 3}, {"point": "(iii) Any four, 1 mark each: previous intracranial haemorrhage; ischaemic stroke within 3-6 months; known cerebral structural lesion/ tumour; active internal bleeding (not menses) or bleeding disorder; suspected aortic dissection; major trauma/ surgery/ head injury within 3 weeks; GI bleeding within a month; uncontrolled hypertension (>180/110); non-compressible punctures; pregnancy; streptokinase given within the past year (for streptokinase)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2013-case1', 2, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
Answer the questions on the situations below.

Question 1.3
Chechey, a 10-day-old baby, has central cyanosis. She is diagnosed with tetralogy of Fallot.
(i) Give two other congenital cardiac causes of cyanosis. (2 marks)
(ii) What are the four abnormalities present in tetralogy of Fallot? (4 marks)
(iii) Give two other symptoms of this condition. (2 marks)
(iv) Name at least two shunts found in the circulation in utero which close after birth. (2 marks) (10 marks)', '(i) Other cyanotic congenital heart diseases: transposition of the great arteries (the commonest cause of cyanosis in the newborn); tricuspid atresia; total anomalous pulmonary venous return; truncus arteriosus; pulmonary atresia; hypoplastic left heart syndrome; Ebstein''s anomaly. (Any two.)
(ii) The four abnormalities of tetralogy of Fallot: 1. Ventricular septal defect (large, non-restrictive). 2. Overriding aorta (the aorta sits over the VSD and receives blood from both ventricles). 3. Right ventricular outflow tract obstruction - pulmonary (infundibular and/ or valvular) stenosis. 4. Right ventricular hypertrophy.
(iii) Symptoms: hypercyanotic (''tet'') spells - episodes of sudden increase in cyanosis with rapid deep breathing, irritability and crying, which may lead to limpness, convulsions or loss of consciousness (often in the morning or after feeding/ crying); breathlessness, sweating and tiring on feeding; poor feeding and poor weight gain; in older children squatting after exertion, reduced exercise tolerance and clubbing of fingers. (Any two.)
(iv) Fetal shunts that close after birth: 1. Ductus arteriosus (pulmonary artery to aorta; closes functionally in 1-2 days). 2. Foramen ovale (right to left atrium; closes as left atrial pressure rises). 3. Ductus venosus (umbilical vein to inferior vena cava, bypassing the liver). (Any two.)', null, '[{"point": "(i) Any two, 1 mark each: transposition of the great arteries, tricuspid atresia, total anomalous pulmonary venous return, truncus arteriosus, pulmonary atresia, hypoplastic left heart, Ebstein''s anomaly", "marks": 2}, {"point": "(ii) 1 mark each: ventricular septal defect; overriding (dextroposed) aorta; right ventricular outflow tract obstruction (pulmonary/ infundibular stenosis); right ventricular hypertrophy", "marks": 4}, {"point": "(iii) Any two: hypercyanotic (tet) spells - sudden deep cyanosis, rapid breathing, irritability, limpness/ loss of consciousness; breathlessness and fatigue/ sweating on feeding or crying; poor feeding and failure to thrive; squatting on exertion (older child); clubbing later", "marks": 2}, {"point": "(iv) Any two, 1 mark each: ductus arteriosus, foramen ovale, ductus venosus (umbilical vessels also close)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2013-case1', 3, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
Answer the questions on the situations below.

Question 1.4
A 65-year-old Caucasian tourist, while trekking to Tango monastery, injured her right wrist. She was brought to the emergency department of JDWNRH, where a plain X-ray showed a fracture. On further enquiry she was taking propranolol tablets for mild hypertension, along with multivitamins; she is an occasional smoker; she is not married and has no children. She was given first aid and advised to see the orthopaedic surgeon in the OPD the next day. After certain tests the orthopaedic surgeon diagnosed osteoporosis.
(i) What is osteoporosis? (4 marks)
(ii) List at least four risk factors for osteoporosis. (4 marks)
(iii) What lifestyle changes and dietary supplements would you recommend to patients with osteoporosis to prevent fractures? (2 marks) (10 marks)', '(i) Osteoporosis is a systemic skeletal disease characterised by low bone mass and micro-architectural deterioration of bone tissue, with a resulting increase in bone fragility and susceptibility to fracture. Bone resorption exceeds bone formation, so the bone becomes thin and porous although its mineralisation is normal. The WHO defines it by bone mineral density (BMD) measured by DEXA scan at the hip or lumbar spine: a T-score of -2.5 or below (osteopenia: -1 to -2.5). It is silent until a fragility fracture occurs after minimal trauma - typically the distal radius (Colles'' fracture, as in this patient), vertebral compression fractures (loss of height, kyphosis) and fracture of the neck of femur.
(ii) Risk factors (those in this case first): female sex and post-menopausal state (oestrogen deficiency); age over 65 years; Caucasian race; smoking; nulliparity; also low body weight or small frame, family history of hip fracture, previous fragility fracture, excess alcohol, physical inactivity, low dietary calcium and vitamin D (little sunlight), early menopause or oophorectomy, long-term corticosteroids, excess thyroxine, anticonvulsants, rheumatoid arthritis, hyperthyroidism, hyperparathyroidism.
(iii) Lifestyle and supplements: regular weight-bearing exercise (walking) and muscle-strengthening and balance exercises (e.g. tai chi); prevention of falls (good lighting, remove loose rugs, grab bars, proper footwear, check vision and drugs causing dizziness); stop smoking; limit alcohol and caffeine; adequate protein; calcium 1000-1200 mg per day (dairy, small fish, green vegetables, or supplements) and vitamin D 800-1000 IU per day (and sunlight exposure). Drug treatment such as bisphosphonates (alendronate) is added when indicated.', null, '[{"point": "(i) Definition: a systemic skeletal disease with low bone mass and micro-architectural deterioration of bone tissue, causing bone fragility and increased fracture risk (2); WHO: bone mineral density T-score of -2.5 or lower at hip/ spine on DEXA (1); fragility fractures - wrist (Colles''), vertebra, hip (1)", "marks": 4}, {"point": "(ii) Any four, 1 mark each, ideally from the case: female sex/ post-menopausal (oestrogen loss), age over 65, Caucasian/ Asian race, smoking, nulliparity, low body weight/ small frame, family history of hip fracture, previous fragility fracture, alcohol excess, physical inactivity, low calcium/ vitamin D, steroids, thyroxine excess, early menopause, rheumatoid arthritis", "marks": 4}, {"point": "(iii) Weight-bearing and muscle-strengthening exercise, balance training and fall prevention at home; stop smoking, limit alcohol and caffeine; calcium (1000-1200 mg/day, diet first) and vitamin D (800-1000 IU/day) supplements; (with drugs such as bisphosphonates as prescribed)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2013-case1', 4, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
Answer the questions on the situations below.

Question 1.5
A primigravida in her first trimester of pregnancy visits the antenatal clinic for the first time.
(i) Her last menstrual period (LMP) was on 28 July 2013. Calculate her expected date of delivery (EDD). (2 marks)
(ii) List four tests that you will advise for this patient. (4 marks)
(iii) What vaccination will you give her? (1 mark)
(iv) At the 4th month of pregnancy she will be prescribed iron and folic acid supplements. How much iron and folic acid is there in one iron-folate tablet supplied to antenatal clinics in Bhutan? (3 marks) (10 marks)', '(i) Naegele''s rule: EDD = first day of LMP + 9 months + 7 days (equivalent to 280 days). 28 July 2013 + 7 days = 4 August 2013; + 9 months = 4 May 2014. EDD = 4 May 2014.
(ii) First antenatal visit tests: 1. Haemoglobin (complete blood count) for anaemia. 2. Blood grouping and Rh typing (with antibody screen if Rh negative). 3. VDRL/ RPR for syphilis. 4. HIV test (with counselling) for prevention of parent-to-child transmission. 5. HBsAg for hepatitis B. 6. Urine routine examination for protein, sugar and infection. 7. Blood sugar (gestational diabetes screening as per protocol). 8. Ultrasound for dating, viability and number of fetuses. (Any four.)
(iii) Tetanus toxoid vaccine (now given as Td, tetanus-diphtheria): a primigravida needs two doses, the first at the first contact and the second 4 weeks later (at least 2 weeks before delivery), to protect her and the newborn from tetanus.
(iv) One iron-folic acid tablet supplied to antenatal clinics contains 60 mg of elemental iron (as ferrous sulphate, about 200 mg of the salt) and 400 micrograms (0.4 mg) of folic acid; one tablet daily is given throughout pregnancy and for 3 months after delivery (two tablets a day to treat anaemia). This follows the WHO recommendation of 30-60 mg elemental iron and 400 µg folic acid daily. (Older national tablets contained 100 mg elemental iron and 500 µg folic acid - accept either with the reason.)', null, '[{"point": "(i) Naegele''s rule: LMP + 9 months + 7 days (or + 280 days) = 4 May 2014", "marks": 2}, {"point": "(ii) Any four, 1 mark each: haemoglobin/ CBC; blood group and Rh type (antibody screen); VDRL/ RPR for syphilis; HIV test; HBsAg (hepatitis B); urine routine (protein, sugar, infection); blood sugar; ultrasound (dating, viability)", "marks": 4}, {"point": "(iii) Tetanus toxoid (TT/ Td): 2 doses 4 weeks apart for a primigravida (second dose at least 2 weeks before delivery)", "marks": 1}, {"point": "(iv) One iron-folic acid tablet: 60 mg elemental iron (as about 200 mg ferrous sulphate) and 400 micrograms (0.4 mg) folic acid, one daily (older tablets 100 mg iron + 500 µg folic acid; accept with reason)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2013-case1', 5, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
Answer the questions on the situations below.

Question 2.1
You are the only doctor in a district hospital in eastern Bhutan. A 25-year-old teacher has been referred to you from a nearby BHU Grade II. His main complaint is cough with expectoration for more than 2 weeks, which has not improved after a course of antibiotics and cough syrup. He also has loss of appetite, evening rise of temperature and loss of weight. Your probable diagnosis is pulmonary tuberculosis. Answer the questions that follow to confirm this diagnosis.
(i) The most cost-effective laboratory test to confirm the diagnosis is sputum examination. Which stain is used for this sputum examination? (2 marks)
(ii) How many sputum samples are required to make a diagnosis? (2 marks)
(iii) The laboratory sputum report comes back as 3+. Give four reasons for a false-positive sputum report. (4 marks)
(iv) List at least two other tests that are helpful in the diagnosis of pulmonary tuberculosis. (2 marks) (10 marks)', '(i) The Ziehl-Neelsen stain (hot carbol fuchsin, decolourised with acid-alcohol, counterstained with methylene blue): acid-fast bacilli appear as red, slightly curved rods on a blue background. (Auramine-O fluorescent staining is used with LED microscopes in many laboratories.)
(ii) Two sputum samples - a spot sample at the first visit and an early-morning sample the next day (spot-morning), as recommended by WHO since 2007 and by the national programme; older guidelines used three samples (spot-morning-spot). One positive smear of the two (with quality-assured laboratories) confirms pulmonary TB. Today Xpert MTB/RIF on one sample is the preferred first test where available.
(iii) Reasons for a false-positive smear:
1. Clerical error - mislabelling or mixing up of specimens or slides, so another patient''s positive result is reported.
2. Cross-contamination - transfer of bacilli from a positive slide via shared staining jars, blotting paper, the immersion-oil dropper or reused slides.
3. Saprophytic or non-tuberculous (environmental) mycobacteria in tap water, distilled water or contaminated reagents.
4. Artefacts mistaken for AFB - precipitated stain crystals (unfiltered carbol fuchsin), scratches on old slides, food particles, plant fibres, pollen or spores.
5. Inadequate decolourisation so other organisms retain the red stain.
6. Dead bacilli in a patient who was treated before (smear positive but culture negative).
(iv) Other tests: chest X-ray (upper-zone infiltrates, cavities); Xpert MTB/RIF (detects M. tuberculosis and rifampicin resistance in 2 hours); sputum culture (Lowenstein-Jensen or liquid MGIT) with drug-susceptibility testing; tuberculin skin test or IGRA (supportive, mainly in children); ESR and blood count; HIV testing of all TB patients.', null, '[{"point": "(i) Ziehl-Neelsen (acid-fast) stain - acid-fast bacilli stain red on a blue background (auramine-rhodamine fluorescent stain for LED microscopy also accepted)", "marks": 2}, {"point": "(ii) Two samples (spot and early-morning) under current WHO/ national practice; older guidelines three (spot-morning-spot) - accept either with the reason", "marks": 2}, {"point": "(iii) Any four, 1 mark each: mixing up/ mislabelling of specimens or slides (wrong patient); transfer of bacilli from a positive slide (shared staining jars, blotting paper, immersion oil, reused slides); environmental/ saprophytic or non-tuberculous mycobacteria (tap water, contaminated reagents); artefacts misread as AFB (stain crystals, scratches, food/ plant fibres, spores); inadequate decolourisation; recording/ transcription error; dead bacilli in a previously treated patient", "marks": 4}, {"point": "(iv) Any two: chest X-ray; Xpert MTB/RIF (GeneXpert); sputum culture (LJ/ liquid MGIT) and drug sensitivity; tuberculin skin test/ IGRA (supportive); ESR/ CBC; HIV test", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2013-case2', 1, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
Answer the questions on the situations below.

Question 2.2
Ap Pema, a 72-year-old man, comes to you with a 3-day history of right-sided chest pain. He denies any shortness of breath, nausea or vomiting. Examination shows a unilateral, erythematous, maculopapular rash extending from the anterior chest wall around to the back in a dermatomal pattern. The rest of the examination is normal.
(i) What is your diagnosis? (2 marks)
(ii) What is the likely cause? (2 marks)
(iii) What ages are commonly affected? (2 marks)
(iv) What is the most common complication of this condition? (2 marks)
(v) Which would be the drug of choice for treating the complication mentioned in (iv)? (2 marks) (10 marks)', '(i) Herpes zoster (shingles) affecting a right thoracic dermatome: pain followed by a unilateral band-like erythematous maculopapular rash (which becomes vesicular, then crusts) that does not cross the midline.
(ii) Reactivation of latent varicella-zoster virus (VZV, human herpesvirus 3). After chickenpox the virus lies dormant in the dorsal root (sensory) ganglion; when cell-mediated immunity falls - with ageing, stress, HIV infection, cancer, chemotherapy or steroids - it reactivates and travels along the sensory nerve to the skin of that dermatome.
(iii) Mainly older adults - over 50 years, with incidence rising sharply after 60-70 years (as in this 72-year-old). It can occur at any age in immunocompromised people (HIV) and occasionally in children who had chickenpox in infancy.
(iv) Post-herpetic neuralgia - burning, stabbing pain and allodynia in the affected dermatome persisting more than 3 months (90 days) after the rash heals; it is commoner with age and in severe or ophthalmic zoster. (Others: secondary bacterial infection, herpes zoster ophthalmicus, Ramsay Hunt syndrome, disseminated zoster.)
(v) Post-herpetic neuralgia is treated with drugs for neuropathic pain: a tricyclic antidepressant - amitriptyline 10-25 mg at night, increased gradually - or gabapentin/ pregabalin, as first-line; topical lidocaine 5% patches or capsaicin cream help localised pain. (Early antiviral treatment of the acute attack - aciclovir 800 mg five times a day or valaciclovir for 7 days, started within 72 hours - and the zoster vaccine reduce the risk.)', null, '[{"point": "(i) Herpes zoster (shingles) of a right thoracic dermatome", "marks": 2}, {"point": "(ii) Reactivation of latent varicella-zoster virus (VZV, HHV-3) in the dorsal root ganglion, years after chickenpox - triggered by ageing/ falling cell-mediated immunity, stress, HIV, cancer, immunosuppressive drugs", "marks": 2}, {"point": "(iii) Mostly older adults over 50 years (risk rises with age, highest over 60-70); any age if immunocompromised", "marks": 2}, {"point": "(iv) Post-herpetic neuralgia (pain persisting more than 90 days/ 3 months after the rash)", "marks": 2}, {"point": "(v) Amitriptyline (tricyclic) or gabapentin/ pregabalin (first-line for neuropathic pain); topical lidocaine/ capsaicin as adjuncts - accept amitriptyline or gabapentin/ pregabalin", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2013-case2', 2, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
Answer the questions on the situations below.

Question 2.3
A 25-year-old woman, G3 P2, presents to the emergency room with 6 weeks of amenorrhoea. She complains of crampy lower abdominal pain and significant vaginal bleeding, but no passage of products of conception. Her urine pregnancy test is positive.
(i) What is the patient''s most likely diagnosis? (2 marks)
(ii) What should be the most important step in her evaluation? (2 marks)
(iii) What would transvaginal ultrasonography most likely show? (2 marks)
(iv) How would you manage this case? (2 marks)
(v) On discharge from hospital she asks for a temporary method of family planning. Name at least two temporary methods of family planning available at district hospitals in Bhutan. (2 marks) (10 marks)', '(i) Spontaneous abortion (miscarriage). With crampy pain and significant bleeding at 6 weeks it is most likely an inevitable or incomplete abortion (a threatened abortion if the os is closed and bleeding is slight). Ectopic pregnancy must always be excluded in early pregnancy with pain and bleeding.
(ii) First assess her general condition - pulse, blood pressure, signs of shock - and resuscitate if needed; then the key step is a speculum and bimanual pelvic examination to see whether the internal cervical os is open (inevitable/ incomplete abortion) or closed (threatened/ complete abortion or ectopic), whether products of conception are in the os, and the size of the uterus and adnexal tenderness; with quantitative serum beta-hCG.
(iii) Transvaginal ultrasound would most likely show an intrauterine pregnancy that is failing - a gestational sac that is irregular or low in the uterus (passing through the cervix), with or without a fetal pole and without cardiac activity - or retained products of conception (heterogeneous material in the cavity). It also excludes ectopic pregnancy (no adnexal mass or free fluid).
(iv) Management: insert an IV line, send blood for Hb, grouping and cross-matching, give fluids/ blood if needed; remove products from the os (this reduces bleeding and pain); evacuate the uterus by manual vacuum aspiration (or suction evacuation), or medical management with misoprostol (e.g. 600 µg orally or 400 µg sublingually) if she is stable; give oxytocin/ ergometrine for bleeding, analgesia, antibiotics if there are signs of infection, and anti-D immunoglobulin if she is Rh negative. Counsel her, check Hb before discharge and give iron.
(v) Temporary (reversible) family planning methods available at district hospitals in Bhutan: combined oral contraceptive pills; progestogen-only pills; injectable depot medroxyprogesterone acetate (DMPA, Depo-Provera, every 3 months); intrauterine contraceptive device (Copper T 380A); implant (Jadelle); male condoms. (Any two.) Contraception can be started immediately after a first-trimester abortion.', null, '[{"point": "(i) Spontaneous abortion (miscarriage) - most likely inevitable/ incomplete abortion (threatened if the os is closed); ectopic pregnancy must be excluded", "marks": 2}, {"point": "(ii) Assess haemodynamic status (pulse, BP, resuscitate if shocked) and do a speculum/ pelvic examination to see whether the cervical os is open and products are in the os, with quantitative beta-hCG", "marks": 2}, {"point": "(iii) An intrauterine gestational sac (often irregular, low-lying or without fetal cardiac activity) or retained products of conception in the uterine cavity; no adnexal mass", "marks": 2}, {"point": "(iv) Resuscitate if needed (IV line, Hb, group and cross-match); evacuate the uterus - manual vacuum aspiration (or misoprostol/ expectant care if stable); oxytocics for bleeding; analgesia, antibiotics if infection; anti-D if Rh negative; counselling", "marks": 2}, {"point": "(v) Any two available methods: combined oral contraceptive pills, progestogen-only pills, injectable DMPA (Depo-Provera), intrauterine device (Copper T), implant (Jadelle), male condoms", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2013-case2', 3, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
Answer the questions on the situations below.

Question 2.4
Read the two situations and answer the questions.
Situation A: A 24-year-old woman has been referred to a psychiatrist by her primary care physician. She complains of pain all over the body, frequent episodes of abdominal discomfort, decreased sexual desire and occasional weakness of her right arm. According to her, all these symptoms have been present for less than a year.
(i) What is the most appropriate diagnosis? (1 mark)
(ii) Justify your answer. (4 marks)
Situation B: After about 2.5 weeks of treatment with tricyclic antidepressants, a patient with severe depression and marked psychomotor retardation shows signs of improvement. His psychomotor retardation improves markedly, although he continues to report severe ideas of worthlessness and hopelessness. One week later he commits suicide by hanging.
(iii) What description fits this suicide? (1 mark)
(iv) Justify your answer. (4 marks) (10 marks)', '(i) Undifferentiated somatoform disorder (DSM-IV-TR). Under DSM-5 this would be somatic symptom disorder.
(ii) Justification: she has several physical complaints that are not explained by a medical condition and that involve different body systems - pain (pain all over the body), gastrointestinal (frequent abdominal discomfort), sexual (decreased sexual desire) and pseudoneurological (occasional weakness of the right arm). This is the pattern of somatization disorder, but somatization disorder requires many symptoms beginning before the age of 30 and occurring over a period of several years. Because her symptoms have been present for less than a year (at least 6 months is required), the diagnosis is undifferentiated somatoform disorder. The symptoms are not intentionally produced (not factitious disorder or malingering), are not better explained by depression, anxiety or psychosis, and cause distress and repeated medical consultation. (Conversion disorder alone would be only the arm weakness; hypochondriasis is fear of having a serious disease.)
(iii) This is suicide in the early phase of recovery from depression - the ''paradoxical'' rise in suicide risk soon after starting antidepressant treatment.
(iv) Justification: antidepressants (here a tricyclic) first improve energy, sleep and psychomotor activity - often within 1-3 weeks - while depressed mood, hopelessness and worthlessness take longer (3-6 weeks or more) to lift. A severely retarded patient may have suicidal ideas but lacks the energy and initiative to act on them; as the retardation lifts while hopelessness persists, he gains the drive to carry out the plan. This is why the risk of suicide is highest in the first weeks of treatment, on early improvement and after discharge from hospital. Tricyclics are also lethal in overdose. Patients must be closely watched in this period, asked directly about suicidal thoughts, given only small supplies of medicine, and families warned.', null, '[{"point": "(i) Undifferentiated somatoform disorder (DSM-IV; under DSM-5 somatic symptom disorder) - not full somatization disorder because the symptoms have lasted less than a year", "marks": 1}, {"point": "(ii) Multiple unexplained physical complaints from different systems: pain (all over), gastrointestinal (abdominal discomfort), sexual (decreased desire) and pseudoneurological (arm weakness) - the full somatization pattern, but somatization disorder needs many symptoms over several years beginning before age 30; here less than a year, so undifferentiated (at least 6 months); no organic cause/ not intentional (not factitious or malingering); not explained by depression/ anxiety; causes distress", "marks": 4}, {"point": "(iii) Suicide during early recovery from depression (the ''paradoxical'' increase in suicide risk early in antidepressant treatment)", "marks": 1}, {"point": "(iv) Antidepressants improve psychomotor retardation and energy (1-3 weeks) before mood and hopeless/ worthless thinking improve (3-6 weeks); the patient now has the energy and drive to act on persistent suicidal ideas; risk highest in the first weeks of treatment and on discharge; tricyclics are also dangerous in overdose - close monitoring, limited supply", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2013-case2', 4, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
Answer the questions on the situations below.

Question 2.5
Mr Phuba, a 55-year-old man, has come to you for preventive health care. He is obese (BMI 30), has smoked regularly for 25 years and has a family history of diabetes and stomach cancer. Disease prevention can be classified into three types: primary, secondary and tertiary prevention.
(i) Explain briefly what you understand by each type of prevention. (4 marks)
(ii) Mr Phuba is diagnosed with type 2 diabetes and is put on an oral anti-diabetic drug, dietary control and physical activity. What type of prevention is this? (2 marks)
(iii) Mr Phuba comes regularly for screening for stomach cancer and high blood pressure. What type of prevention is this? (2 marks)
(iv) Mr Phuba was advised to stop smoking as it can cause lung cancer; at the next visit he has stopped smoking, fearing lung cancer. What type of prevention is this? (2 marks) (10 marks)', '(i) Levels of prevention (Leavell and Clark; Park):
- Primary prevention: action taken before the onset of disease to stop it occurring, in healthy people at risk. It has two parts - health promotion (health education, good nutrition, physical activity, not smoking, healthy environment) and specific protection (immunisation, iodised salt, protective equipment, chemoprophylaxis). It can also target the whole population (reducing risk factors) or high-risk groups.
- Secondary prevention: action that halts the progress of a disease at its early (often symptomless) stage and prevents complications - early diagnosis by screening and case-finding, and prompt, adequate treatment (e.g. screening for hypertension, diabetes, cervical cancer).
- Tertiary prevention: action when the disease has already caused damage, to reduce disability and complications and help the person function as well as possible - disability limitation and rehabilitation (medical, vocational, social, psychological), e.g. physiotherapy after stroke, foot care and amputation rehabilitation in diabetes.
(ii) Secondary prevention: the disease (type 2 diabetes) has been diagnosed and is being treated early and adequately (oral drug, diet, exercise) to halt its progress and prevent complications. (Some authors class treatment of established disease to prevent complications as tertiary prevention; credit is given if this is explained.)
(iii) Secondary prevention: regular screening to detect stomach cancer and high blood pressure early, before symptoms, so that they can be treated promptly.
(iv) Primary prevention: stopping smoking removes a risk factor before lung cancer (or other smoking-related disease) develops - health promotion/ risk-factor modification in a person who does not have the disease.', null, '[{"point": "(i) Primary: prevents disease before it occurs in healthy people - health promotion (diet, exercise, no smoking) and specific protection (immunisation) (1.5); secondary: early detection and prompt treatment to halt progress and prevent complications - screening, case finding (1.5); tertiary: when disease is established, limits disability and rehabilitates (1)", "marks": 4}, {"point": "(ii) Secondary prevention - early diagnosis and adequate treatment to stop progression and prevent complications (some texts call treatment of established disease to prevent complications tertiary - accept with the reason)", "marks": 2}, {"point": "(iii) Secondary prevention - screening for early detection", "marks": 2}, {"point": "(iv) Primary prevention - health promotion/ risk-factor removal before disease (lung cancer) develops", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2013-case2', 5, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In acute appendicitis, pain felt in the right iliac fossa when pressure is applied in the left iliac fossa is called', null, 'Rovsing''s sign: pressing the left iliac fossa pushes gas and bowel towards the right and causes pain in the right iliac fossa in appendicitis. Murphy''s sign is for acute cholecystitis, Cullen''s (periumbilical bruising) for haemorrhagic pancreatitis, Kernig''s for meningitis.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Kernig''s sign', false, 1), ('B', 'Cullen''s sign', false, 2), ('C', 'Rovsing''s sign', true, 3), ('D', 'Murphy''s sign', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A 6-year-old boy has fever of 39.5 °C and a hot, swollen, very painful knee, and refuses to move it or bear weight. The joint aspirate is turbid. The most likely diagnosis is', null, 'High fever with an acutely hot, swollen, very painful joint, refusal to move it and turbid (purulent) aspirate is septic arthritis (usually Staphylococcus aureus) - a surgical emergency needing drainage and IV antibiotics.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Septic arthritis', true, 1), ('B', 'Haemophilic arthropathy', false, 2), ('C', 'Rheumatic fever', false, 3), ('D', 'Juvenile idiopathic arthritis', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient has a painful red eye, blurred vision, coloured haloes around lights, a fixed mid-dilated pupil and a stony-hard eyeball. The most likely diagnosis is', null, 'These are the features of acute angle-closure glaucoma (very high intraocular pressure with corneal oedema): an emergency needing pressure-lowering drugs and laser iridotomy. Conjunctivitis does not reduce vision or change the pupil.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Chalazion', false, 1), ('B', 'Blepharitis', false, 2), ('C', 'Acute angle-closure glaucoma', true, 3), ('D', 'Acute conjunctivitis', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A man has been preoccupied for years with the belief that his nose is badly deformed, although others see no defect, and keeps seeking cosmetic surgery. The most likely diagnosis is', null, 'Body dysmorphic disorder is preoccupation with an imagined or slight defect in appearance, with repeated checking and seeking of cosmetic treatment (DSM-5: obsessive-compulsive and related disorders). Hypochondriasis is fear of having a serious illness.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Somatization disorder', false, 1), ('B', 'Body dysmorphic disorder', true, 2), ('C', 'Generalised anxiety disorder', false, 3), ('D', 'Illness anxiety disorder (hypochondriasis)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Koplik''s spots, seen in the prodrome of measles, are found on the', null, 'Koplik''s spots are small white spots (like grains of salt) on a red base on the buccal mucosa opposite the lower molars, appearing 1-2 days before the rash; they are diagnostic of measles.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Buccal mucosa opposite the lower molar teeth', true, 1), ('B', 'Soft palate', false, 2), ('C', 'Tonsils', false, 3), ('D', 'Dorsum of the tongue', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In an adult who aspirates while upright or sitting, the aspirated material most often enters the', null, 'The right main bronchus is wider, shorter and more vertical than the left, so aspirated material in an upright patient usually goes to the right lower lobe (basal segments); when supine, to the posterior segment of the right upper lobe and apical segments of the lower lobes.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Left lower lobe', false, 1), ('B', 'Right lower lobe', true, 2), ('C', 'Left upper lobe', false, 3), ('D', 'Lingula', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Cervical cancer most commonly arises in the', null, 'Almost all cervical cancers (and CIN) start in the transformation zone, where columnar epithelium is replaced by squamous metaplasia and high-risk HPV infects dividing cells; this is the area sampled in Pap/ VIA screening.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Outer ectocervix far from the os', false, 1), ('B', 'Transformation zone (squamocolumnar junction) of the cervix', true, 2), ('C', 'Vaginal fornix', false, 3), ('D', 'Endometrium of the uterine body', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
commit;

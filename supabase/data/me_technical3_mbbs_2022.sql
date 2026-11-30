-- ME Paper III (Technical, MBBS / Medicine): BCSE 2022, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'mbbs-medicine', 'MBBS / Medicine' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'mbbs-medicine') is null then raise exception 'unknown specialisation mbbs-medicine'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Magnesium sulfate is used in pre-eclampsia to', null, 'Magnesium sulphate is given in pre-eclampsia to prevent (and treat) eclamptic seizures.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'prevent seizures.', true, 1), ('B', 'prevent preterm labour.', false, 2), ('C', 'control BP.', false, 3), ('D', 'prevent foetal death.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A female patient presents with vulvar irritation and pruritis. There was hyperemia and edema of the vagina with odorless discharge. The most likely diagnosis is:', null, 'Vulval itching with red, swollen vagina and an odourless (curd-like) discharge suggests candidiasis.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Bacterial vaginosis', false, 1), ('B', 'Gonococcal vaginitis', false, 2), ('C', 'Trichomoniasis', false, 3), ('D', 'Candidiasis', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Molar pregnancy occur mostly during_______________.', null, 'Molar pregnancy usually presents and is diagnosed in the first trimester (bleeding, uterus large for dates).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '3rd trimester', false, 1), ('B', 'All 3 trimesters', false, 2), ('C', '1st trimester', true, 3), ('D', '2nd trimester', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is a sexually transmitted disease?', null, 'Pediculosis pubis (pubic lice) is spread mainly by sexual contact.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Pediculosis capitis', false, 1), ('B', 'None of the above', false, 2), ('C', 'Pediculosis corporis', false, 3), ('D', 'Pediculosis pubis', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The most common site for osteosarcoma is:', null, 'The distal femur (around the knee) is the commonest site of osteosarcoma.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Distal femur', true, 1), ('B', 'Proximal tibia', false, 2), ('C', 'Lower end of tibia', false, 3), ('D', 'Shaft of fibula', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Massive hemoptysis is usually caused by', null, 'Tuberculosis and bronchiectasis are the usual causes of massive haemoptysis.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'bronchiectasis and asthma.', false, 1), ('B', 'tuberculosis and bronchiectasis.', true, 2), ('C', 'chronic obstructive lung disease and pulmonary embolism.', false, 3), ('D', 'tuberculosis and asthma.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The most common site of carcinoma stomach is', null, 'The pyloric (antral) region is the commonest site of gastric carcinoma.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Pyloric region', true, 1), ('B', 'Whole of stomach', false, 2), ('C', 'Cardia and fundus', false, 3), ('D', 'Body of stomach', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In Paracetamol poisoning,', null, 'N-acetylcysteine replenishes glutathione and prevents liver damage, best within 8-10 hours (still useful later).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'N-acetylcysteine is of no use after 24 hours post ingestion.', false, 1), ('B', 'N-acetylcysteine prevents development of hepatotoxicity.', true, 2), ('C', 'N-acetylcysteine prevents development of encephalopathy.', false, 3), ('D', 'The hepatic injury dose is less than 8 grams.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Patients with snake bites should', null, 'Antivenom is given only when there are signs of systemic or severe local envenoming (WHO).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'receive antivenom after identifying the snake.', false, 1), ('B', 'receive antivenom when there is evidence of envenoming.', true, 2), ('C', 'receive antivenom as per body weight.', false, 3), ('D', 'receive antivenom as soon as they reach emergency department.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following is a feature of true labour pain?', null, 'True labour causes progressive effacement and dilatation of the cervix.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'There is an increased fetal movements.', false, 1), ('B', 'Progressive effacement and continuous pain.', false, 2), ('C', 'Progressive effacement and dilatation of the cervix.', true, 3), ('D', 'Contraction with mild intensity.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Corticoid therapy is given to', null, 'Antenatal corticosteroids are given when preterm birth is expected before 34 weeks to mature the foetal lungs.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'all high-risk pregnancies for preterm labour.', false, 1), ('B', 'all preterm labour.', false, 2), ('C', 'delay the delivery.', false, 3), ('D', 'preterm labour of less than 34 weeks.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Second stage of prolonged labour is defined as', null, 'Prolonged second stage (no epidural): more than 2 hours in a primigravida and 1 hour in a multigravida.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'lasting more than 2 hours for primi and 1 hour for multigravida.', true, 1), ('B', 'variable degrees of moulding but no caput formation.', false, 2), ('C', 'lasting more than 2 hours for both primi and multi gravida.', false, 3), ('D', 'non descend of the presenting part after 8cm dilatation of the cervix.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The most common causative organism of acute otitis media is', null, 'Streptococcus pneumoniae and Haemophilus influenzae are the commonest causes of acute otitis media.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Streptococcus pneumonia and Hemophilus influenzae.', true, 1), ('B', 'Group A streptococcus and Hemophilus influenza.', false, 2), ('C', 'Staphylococcus and streptococcus pneumonia.', false, 3), ('D', 'Streptococcus pneumonia and Group A streptococcus.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The best treatment of choice for Delirium tremens is', null, 'Benzodiazepines (e.g. diazepam, lorazepam) are the treatment of choice for delirium tremens.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Intravenous Phenobarbitone', false, 1), ('B', 'Oral Phenobarbitone', false, 2), ('C', 'Benzodiazepines', true, 3), ('D', 'Propafol', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Cerebral malaria is caused by', null, 'Cerebral malaria is caused by Plasmodium falciparum.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'plasmodium malariae', false, 1), ('B', 'Plasmodium falciparum', true, 2), ('C', 'Plasmodium vivax', false, 3), ('D', 'Plasmodium ovale', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following vaccines are given at 14 weeks of age in Bhutan?', null, 'At 14 weeks the third doses are given: OPV3 and pentavalent 3, with IPV.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'OPV, pentavalent 1 and IPV', false, 1), ('B', 'OPV, pentavalent 2 and PCV', false, 2), ('C', 'OPV, pentavalent 3 and IPV', true, 3), ('D', 'OPV, pentavalent 1 and PCV', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Adverse Events Following Immunisation due to program errors EXCEPT', null, 'Vaccine product-related reactions are not programme (immunisation) errors.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Incorrect route', false, 1), ('B', 'Reconstitution errors', false, 2), ('C', 'Non sterile injections', false, 3), ('D', 'Vaccine product related reaction', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Thick purulent discharge in conjunctivitis is seen in', null, 'Thick purulent discharge is typical of bacterial conjunctivitis.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Allergic conjunctivitis', false, 1), ('B', 'All of the above', false, 2), ('C', 'Viral conjunctivitis', false, 3), ('D', 'Bacterial conjunctivitis', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A 9-month-old child was brought for immunisation. The record shows that the child has received the vaccines up to date.

a) Name the vaccines the child had received at his age. (2 marks)', 'a) By 9 months, following the national (WHO-EPI based) schedule: at birth - BCG, hepatitis B birth dose (within 24 hours) and OPV-0; at 6, 10 and 14 weeks - OPV 1, 2, 3 and pentavalent 1, 2, 3 (diphtheria, pertussis, tetanus, hepatitis B and Haemophilus influenzae type b); IPV at 14 weeks; and pneumococcal conjugate vaccine (PCV) doses at the ages set in the current schedule.', null, '[{"point": "Birth: BCG, hepatitis B birth dose, OPV-0; 6, 10 and 14 weeks: OPV 1-3 and pentavalent 1-3 (DPT-HepB-Hib), IPV (14 weeks) and PCV doses as per the national schedule", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2022-s1', 1, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A 9-month-old child was brought for immunisation. The record shows that the child has received the vaccines up to date.

b) What vaccine should the child receive today? (1 mark)', 'b) The first dose of measles-rubella (MR) vaccine at 9 months (subcutaneous, right upper arm), together with any other vaccine the current schedule gives at 9 months (such as a PCV booster dose).', null, '[{"point": "Measles-rubella (MR) first dose at 9 months (plus any vaccine the current schedule gives at 9 months, e.g. PCV booster)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2022-s1', 2, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A 9-month-old child was brought for immunisation. The record shows that the child has received the vaccines up to date.

c) Define immunisation. (1 mark)', 'c) Immunisation is the process by which a person is made immune or resistant to an infectious disease, usually by giving a vaccine that stimulates the body''s own immune system (active immunisation); giving ready-made antibodies is passive immunisation.', null, '[{"point": "Making a person immune/ resistant to an infectious disease, usually by giving a vaccine (active) or antibodies (passive)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2022-s1', 3, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A 9-month-old child was brought for immunisation. The record shows that the child has received the vaccines up to date.

d) When should the child receive human papillomavirus (HPV) vaccine? (1 mark)', 'd) HPV vaccine is not given in infancy; it is given at about 12 years of age through the school-based adolescent programme (originally girls; boys were later included), before exposure to the virus.', null, '[{"point": "At about 12 years of age (school-based, class 6/ adolescent programme); not at 9 months", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2022-s1', 4, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S1d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S1d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A 35-year-old man presented with a history of fever and rash, generalised headache and myalgia. There was an eschar at the site of an unknown bite.

a) What is the most probable diagnosis? (1 mark)', 'a) Scrub typhus (the eschar with fever, rash, headache and myalgia is typical).', null, '[{"point": "Scrub typhus", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2022-s2', 1, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A 35-year-old man presented with a history of fever and rash, generalised headache and myalgia. There was an eschar at the site of an unknown bite.

b) What is the causative organism? (1 mark)', 'b) Orientia tsutsugamushi, an intracellular bacterium transmitted by the bite of larval trombiculid mites (chiggers) found in scrub vegetation.', null, '[{"point": "Orientia tsutsugamushi (transmitted by the bite of trombiculid mite larvae - chiggers)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2022-s2', 2, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A 35-year-old man presented with a history of fever and rash, generalised headache and myalgia. There was an eschar at the site of an unknown bite.

c) What is the treatment? (1 mark)', 'c) Doxycycline 100 mg orally twice daily for 7 days (fever usually settles within 48 hours); azithromycin is used in pregnancy and young children; chloramphenicol or rifampicin are alternatives. Supportive care with fluids and antipyretics.', null, '[{"point": "Doxycycline 100 mg twice daily for 7 days (azithromycin in pregnancy/ young children; chloramphenicol or rifampicin alternatives)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2022-s2', 3, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S2c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S2c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A 35-year-old man presented with a history of fever and rash, generalised headache and myalgia. There was an eschar at the site of an unknown bite.

d) Name the complications of this disease if untreated. (2 marks)', 'd) Untreated, it can cause interstitial pneumonitis and acute respiratory distress syndrome, myocarditis, meningoencephalitis, acute kidney injury, hepatitis with jaundice, thrombocytopenia and DIC with bleeding, septic shock and multi-organ failure, and death.', null, '[{"point": "Any four: pneumonitis/ ARDS, myocarditis, meningoencephalitis, acute kidney injury, hepatitis/ jaundice, septic shock/ multi-organ failure, DIC/ bleeding, death", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2022-s2', 4, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S2d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S2d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A 25-year-old primigravida was brought to the emergency room with a retained placenta. On examination the vital signs were stable, with minimal vaginal bleeding.

a) Define retained placenta. (1 mark)', 'a) Retained placenta is failure of the placenta to be delivered within 30 minutes of the birth of the baby when the third stage is actively managed (within 60 minutes with physiological/expectant management).', null, '[{"point": "Placenta not delivered within 30 minutes of the birth of the baby with active management of the third stage (60 minutes with physiological management)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2022-s3', 1, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A 25-year-old primigravida was brought to the emergency room with a retained placenta. On examination the vital signs were stable, with minimal vaginal bleeding.

b) Name the types of retained placenta. (2 marks)', 'b) Types: (1) placenta adherens - the placenta remains attached because the uterus fails to contract behind it; (2) trapped (incarcerated) placenta - the placenta has separated but is held behind a closed cervix or constriction ring; (3) morbidly adherent placenta - placenta accreta, increta or percreta, with abnormal invasion into the myometrium; a partially separated placenta (which bleeds) is also described.', null, '[{"point": "Placenta adherens (atonic/ failure of contraction), trapped/ incarcerated placenta (separated but held by a closed cervix), morbidly adherent placenta (accreta, increta, percreta); partially separated", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2022-s3', 2, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A 25-year-old primigravida was brought to the emergency room with a retained placenta. On examination the vital signs were stable, with minimal vaginal bleeding.

c) How will you manage this patient? (2 marks)', 'c) Because she is stable with little bleeding: call for help, insert an IV line, send blood for haemoglobin and grouping/cross-match; empty the bladder (catheter); give oxytocin 10 IU IM/IV if not already given and attempt controlled cord traction with the uterus contracted. If the placenta is still not delivered, perform manual removal of the placenta in theatre under anaesthesia (spinal or general) with a single dose of prophylactic antibiotic, then give uterotonics (oxytocin infusion) and check the placenta for completeness. If there is no plane of cleavage (accreta), avoid forceful removal and prepare for laparotomy/hysterectomy. Monitor closely for postpartum haemorrhage and shock.', null, '[{"point": "IV line, group and cross-match, Hb; empty the bladder; oxytocin 10 IU (if not given) and controlled cord traction; if this fails - manual removal under anaesthesia with antibiotics and uterotonics after; laparotomy/ hysterectomy if accreta; watch for PPH", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2022-s3', 3, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S3c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S3c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A 41-year-old woman presented to the OPD with tiredness, cold intolerance and weight gain for 2 months. On examination there was swelling (oedema) of the legs and cold clammy skin. The pulse rate was 60/minute.

a) What is the most probable diagnosis? (1 mark)', 'a) Hypothyroidism (most likely primary hypothyroidism, e.g. Hashimoto''s thyroiditis): tiredness, cold intolerance, weight gain, oedema, cold skin and bradycardia.', null, '[{"point": "Hypothyroidism (primary, e.g. Hashimoto''s thyroiditis)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2022-s4', 1, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A 41-year-old woman presented to the OPD with tiredness, cold intolerance and weight gain for 2 months. On examination there was swelling (oedema) of the legs and cold clammy skin. The pulse rate was 60/minute.

b) Mention three other symptoms you would ask the patient about. (3 marks)', 'b) Constipation; dry, coarse skin and hair loss; hoarseness of voice; menstrual irregularities (often heavy periods); slowed thinking, poor memory and depression; muscle aches and cramps; swelling in the neck (goitre); puffiness of the face and eyelids; decreased hearing.', null, '[{"point": "Any three: constipation, dry skin/ hair loss, hoarseness of voice, menstrual irregularity (menorrhagia), slowed thinking/ poor memory/ depression, muscle cramps/ aches, neck swelling (goitre), puffy face, hearing loss", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2022-s4', 2, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A 41-year-old woman presented to the OPD with tiredness, cold intolerance and weight gain for 2 months. On examination there was swelling (oedema) of the legs and cold clammy skin. The pulse rate was 60/minute.

c) What specific test would you order? (1 mark)', 'c) Serum TSH, the most useful single test (raised in primary hypothyroidism), with free T4 (low). Anti-TPO antibodies help confirm autoimmune thyroiditis.', null, '[{"point": "Thyroid function test: serum TSH (with free T4)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2022-s4', 3, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S4c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S4c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Weight loss, thirst and polyuria in a man with hypertension
A 35-year-old man came to the OPD with loss of weight over the past 3 months. He had increased thirst and frequency of urine. He eats more than 3 meals a day but still feels hungry. He is a known hypertensive on treatment. On examination his blood pressure was 150/100 mmHg. There were no leg ulcers.

1. What other symptoms of the disease would you ask about? (2 marks)', 'Tiredness and weakness; blurred vision; recurrent infections (skin boils, urinary tract infection, genital itching or thrush); slow healing of cuts and wounds; numbness, tingling or burning of the feet; nocturia; erectile dysfunction; abdominal pain or vomiting (ketosis).', null, '[{"point": "Any four: tiredness/ weakness, blurred vision, recurrent infections (skin boils, UTI, genital thrush), slow wound healing, numbness/ tingling of feet, nocturia, erectile dysfunction, itching", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2022-case1', 1, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Weight loss, thirst and polyuria in a man with hypertension
A 35-year-old man came to the OPD with loss of weight over the past 3 months. He had increased thirst and frequency of urine. He eats more than 3 meals a day but still feels hungry. He is a known hypertensive on treatment. On examination his blood pressure was 150/100 mmHg. There were no leg ulcers.

2. What could be the diagnosis? (2 marks)', 'Diabetes mellitus, most likely type 2, in a known hypertensive - the classic osmotic symptoms of polyuria, polydipsia and polyphagia with weight loss indicate symptomatic hyperglycaemia (type 1 or latent autoimmune diabetes should be considered if he is lean or ketotic).', null, '[{"point": "Diabetes mellitus (most likely type 2) with hypertension - symptomatic hyperglycaemia (polyuria, polydipsia, polyphagia, weight loss)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2022-case1', 2, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Weight loss, thirst and polyuria in a man with hypertension
A 35-year-old man came to the OPD with loss of weight over the past 3 months. He had increased thirst and frequency of urine. He eats more than 3 meals a day but still feels hungry. He is a known hypertensive on treatment. On examination his blood pressure was 150/100 mmHg. There were no leg ulcers.

3. How will you confirm the diagnosis, and what investigations would you order? (5 marks)', 'Confirm by plasma glucose: fasting plasma glucose of 126 mg/dL (7.0 mmol/L) or more, 2-hour plasma glucose of 200 mg/dL (11.1 mmol/L) or more in a 75 g OGTT, HbA1c of 6.5% or more, or a random plasma glucose of 200 mg/dL or more with classic symptoms (in a person without symptoms, an abnormal result is repeated). Further investigations: urine for glucose and ketones; urine albumin-creatinine ratio (nephropathy); serum creatinine, eGFR and electrolytes; fasting lipid profile; ECG; fundoscopy (retinopathy); liver function tests and complete blood count; baseline foot examination.', null, '[{"point": "Diagnosis (WHO/ ADA): fasting plasma glucose ≥126 mg/dL (7.0 mmol/L), 2-h OGTT ≥200 mg/dL (11.1), HbA1c ≥6.5%, or random glucose ≥200 mg/dL with symptoms; repeat if no symptoms", "marks": 3}, {"point": "Other tests: urine glucose/ ketones, urine albumin-creatinine ratio, serum creatinine/ eGFR and electrolytes, lipid profile, ECG, fundoscopy, LFT, CBC", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2022-case1', 3, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Weight loss, thirst and polyuria in a man with hypertension
A 35-year-old man came to the OPD with loss of weight over the past 3 months. He had increased thirst and frequency of urine. He eats more than 3 meals a day but still feels hungry. He is a known hypertensive on treatment. On examination his blood pressure was 150/100 mmHg. There were no leg ulcers.

4. Mention two causes of this disease. (2 marks)', '1. Insulin resistance with progressive beta-cell failure (relative insulin deficiency) - type 2 diabetes. 2. Autoimmune destruction of pancreatic beta cells (absolute insulin deficiency) - type 1 diabetes. Others: diseases of the pancreas (chronic pancreatitis, pancreatectomy, cystic fibrosis), drugs (corticosteroids, high-dose thiazides) and endocrine disorders (Cushing''s syndrome, acromegaly).', null, '[{"point": "Any two: insulin resistance with relative insulin deficiency (type 2); autoimmune destruction of beta cells (type 1); pancreatic disease (pancreatitis, pancreatectomy); drugs (steroids, thiazides); endocrine (Cushing''s, acromegaly)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2022-case1', 4, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Weight loss, thirst and polyuria in a man with hypertension
A 35-year-old man came to the OPD with loss of weight over the past 3 months. He had increased thirst and frequency of urine. He eats more than 3 meals a day but still feels hungry. He is a known hypertensive on treatment. On examination his blood pressure was 150/100 mmHg. There were no leg ulcers.

5. State two risk factors for the disease. (2 marks)', 'Overweight/obesity (especially central obesity) and physical inactivity; also a family history of diabetes, an unhealthy diet high in refined carbohydrates and sugar, increasing age, hypertension and dyslipidaemia, previous gestational diabetes, and smoking or harmful alcohol use.', null, '[{"point": "Any two: obesity/ central obesity, family history, physical inactivity, unhealthy diet, age > 35-40, hypertension/ dyslipidaemia, previous GDM, smoking/ alcohol", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2022-case1', 5, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Weight loss, thirst and polyuria in a man with hypertension
A 35-year-old man came to the OPD with loss of weight over the past 3 months. He had increased thirst and frequency of urine. He eats more than 3 meals a day but still feels hungry. He is a known hypertensive on treatment. On examination his blood pressure was 150/100 mmHg. There were no leg ulcers.

6. What are the clinical features of diabetic retinopathy? (4 marks)', 'Symptoms: usually none in the early stages (hence annual screening); later blurred or fluctuating vision, floaters and sudden painless loss of vision. Signs on fundoscopy: non-proliferative retinopathy - microaneurysms, dot and blot haemorrhages, hard exudates, cotton-wool spots, venous beading and intraretinal microvascular abnormalities; proliferative retinopathy - new vessels on the disc or elsewhere, pre-retinal or vitreous haemorrhage, fibrosis and tractional retinal detachment; maculopathy - macular oedema and exudates near the fovea (the commonest cause of visual loss).', null, '[{"point": "Often no symptoms early; later blurred vision, floaters, sudden loss of vision", "marks": 1}, {"point": "Non-proliferative: microaneurysms, dot-blot haemorrhages, hard exudates, cotton-wool spots, venous beading, IRMA", "marks": 1.5}, {"point": "Proliferative: new vessels (disc/ elsewhere), vitreous haemorrhage, tractional retinal detachment; maculopathy - macular oedema", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2022-case1', 6, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C1Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Weight loss, thirst and polyuria in a man with hypertension
A 35-year-old man came to the OPD with loss of weight over the past 3 months. He had increased thirst and frequency of urine. He eats more than 3 meals a day but still feels hungry. He is a known hypertensive on treatment. On examination his blood pressure was 150/100 mmHg. There were no leg ulcers.

7. Mention the risk factors for this disease during pregnancy (gestational diabetes). (5 marks)', 'Risk factors for diabetes in pregnancy (gestational diabetes): obesity (BMI above 30 kg/m²); gestational diabetes in a previous pregnancy; a previous baby weighing 4-4.5 kg or more; diabetes in a first-degree relative; high-prevalence ethnic origin (South Asian); older maternal age (over 25-35 years); polycystic ovary syndrome; previous unexplained stillbirth or baby with a congenital anomaly; polyhydramnios or glycosuria in the current pregnancy.', null, '[{"point": "BMI > 30 kg/m²/ obesity; previous gestational diabetes", "marks": 1}, {"point": "Previous macrosomic baby (≥4-4.5 kg)", "marks": 1}, {"point": "Family history of diabetes (first-degree relative)", "marks": 1}, {"point": "High-risk ethnicity (South Asian), maternal age > 25-35 years", "marks": 1}, {"point": "PCOS, previous unexplained stillbirth/ congenital anomaly, polyhydramnios, glycosuria", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2022-case1', 7, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C1Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Weight loss, thirst and polyuria in a man with hypertension
A 35-year-old man came to the OPD with loss of weight over the past 3 months. He had increased thirst and frequency of urine. He eats more than 3 meals a day but still feels hungry. He is a known hypertensive on treatment. On examination his blood pressure was 150/100 mmHg. There were no leg ulcers.

8. Classify the drugs used to treat this disease, with examples. (10 marks)', '1. Insulins - rapid-acting (lispro, aspart), short-acting (regular/soluble insulin), intermediate-acting (NPH/isophane), long-acting (glargine, detemir, degludec) and premixed (30/70).
2. Oral and other non-insulin drugs:
(i) Biguanides - metformin (reduces hepatic glucose output; first line).
(ii) Sulfonylureas - glibenclamide, gliclazide, glimepiride (increase insulin secretion).
(iii) Meglitinides - repaglinide, nateglinide (short-acting secretagogues).
(iv) Thiazolidinediones - pioglitazone (insulin sensitisers).
(v) DPP-4 inhibitors - sitagliptin, vildagliptin, linagliptin.
(vi) GLP-1 receptor agonists (injectable) - liraglutide, dulaglutide, semaglutide.
(vii) SGLT2 inhibitors - empagliflozin, dapagliflozin (increase urinary glucose loss).
(viii) Alpha-glucosidase inhibitors - acarbose (slow carbohydrate absorption).', null, '[{"point": "Insulins: rapid-acting (lispro, aspart), short-acting (regular/ soluble), intermediate (NPH/ isophane), long-acting (glargine, detemir), premixed (30/70)", "marks": 3}, {"point": "Insulin secretagogues: sulfonylureas (glibenclamide, gliclazide, glimepiride); meglitinides (repaglinide)", "marks": 2}, {"point": "Insulin sensitisers: biguanides (metformin); thiazolidinediones (pioglitazone)", "marks": 2}, {"point": "Incretin-based: DPP-4 inhibitors (sitagliptin, vildagliptin), GLP-1 receptor agonists (liraglutide, semaglutide)", "marks": 2}, {"point": "SGLT2 inhibitors (empagliflozin, dapagliflozin); alpha-glucosidase inhibitors (acarbose)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2022-case1', 8, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C1Q8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Weight loss, thirst and polyuria in a man with hypertension
A 35-year-old man came to the OPD with loss of weight over the past 3 months. He had increased thirst and frequency of urine. He eats more than 3 meals a day but still feels hungry. He is a known hypertensive on treatment. On examination his blood pressure was 150/100 mmHg. There were no leg ulcers.

9. Name the emergency conditions that can occur with this disease. (6 marks)', 'Diabetic ketoacidosis (hyperglycaemia, ketosis and metabolic acidosis); hyperosmolar hyperglycaemic state (very high glucose and dehydration without significant ketosis, mainly in type 2); hypoglycaemia caused by insulin or sulfonylureas; lactic acidosis (rare, with metformin in renal failure); and acute vascular events (often silent myocardial infarction, stroke) and severe infections such as sepsis or diabetic foot infection.', null, '[{"point": "Diabetic ketoacidosis (DKA)", "marks": 2}, {"point": "Hyperosmolar hyperglycaemic state (HHS)", "marks": 2}, {"point": "Hypoglycaemia (from insulin/ sulfonylureas)", "marks": 1}, {"point": "Others: lactic acidosis (metformin), acute MI (silent)/ stroke, severe infections/ sepsis, diabetic foot sepsis", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2022-case1', 9, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C1Q9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q9' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C1Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C1Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Weight loss, thirst and polyuria in a man with hypertension
A 35-year-old man came to the OPD with loss of weight over the past 3 months. He had increased thirst and frequency of urine. He eats more than 3 meals a day but still feels hungry. He is a known hypertensive on treatment. On examination his blood pressure was 150/100 mmHg. There were no leg ulcers.

10. Which antihypertensive drug should not be used for this patient? (2 marks)', 'Avoid beta-blockers (e.g. propranolol, atenolol) as a first choice - they mask the warning symptoms of hypoglycaemia, delay recovery from it and worsen glucose tolerance; high-dose thiazide diuretics also raise blood glucose and lipids. An ACE inhibitor (e.g. enalapril) or ARB (e.g. losartan), which also protect the kidneys, is preferred, with a calcium channel blocker (amlodipine) if needed.', null, '[{"point": "Beta-blockers (especially non-selective, e.g. propranolol, atenolol) - mask hypoglycaemia and worsen glucose control; high-dose thiazide diuretics also worsen glycaemia (prefer ACE inhibitor/ ARB)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2022-case1', 10, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C1Q10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q10' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C1Q10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C1Q10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Weight loss, thirst and polyuria in a man with hypertension
A 35-year-old man came to the OPD with loss of weight over the past 3 months. He had increased thirst and frequency of urine. He eats more than 3 meals a day but still feels hungry. He is a known hypertensive on treatment. On examination his blood pressure was 150/100 mmHg. There were no leg ulcers.

11. How would you manage this patient? (10 marks)', 'Educate the patient about diabetes, its complications and self-care. Lifestyle: a diabetic diet (regular meals, less sugar and refined carbohydrate, more fibre, vegetables and pulses, smaller rice portions, less salt and fat), at least 150 minutes of moderate exercise a week, weight control, stopping smoking and limiting alcohol. Glucose control: metformin as first line (500 mg once or twice daily, increased gradually), adding a sulfonylurea or other agent if targets are not met; because he is symptomatic with weight loss, start insulin if glucose is very high (e.g. HbA1c above 10%) or ketones are present. Targets: HbA1c below 7%, fasting glucose 80-130 mg/dL. Blood pressure: aim for below 130/80 mmHg using an ACE inhibitor or ARB (add amlodipine if needed) and review his current drug. Cardiovascular protection: statin; aspirin only if he has established cardiovascular disease. Screening for complications at diagnosis and yearly: fundoscopy, urine albumin and creatinine, foot examination, ECG and lipids. Teach self-monitoring of glucose, recognition and treatment of hypoglycaemia and sick-day rules; give influenza and pneumococcal vaccines; review every 3 months with HbA1c.', null, '[{"point": "Education and lifestyle: diabetic diet (low sugar/ refined carbs, high fibre, portion control), exercise 150 min/week, weight control, stop smoking/ alcohol, self-monitoring", "marks": 3}, {"point": "Glucose lowering: metformin first line (titrate), add other agents; insulin if very high glucose/ ketosis/ marked weight loss; targets HbA1c < 7%", "marks": 3}, {"point": "BP control to < 130/80 with ACE inhibitor/ ARB (± CCB); statin; aspirin if established CVD", "marks": 2}, {"point": "Complication screening (eyes, kidneys, feet, ECG) and regular follow-up; treat infections, vaccinations, sick-day rules, hypoglycaemia education", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2022-case1', 11, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C1Q11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q11' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q11';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q11';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Persistent cough and poor weight gain in a child
A 4-year-old boy presented to the paediatric OPD with persistent cough and poor weight gain for 1 month. The child had mild fever, no appetite and was not as active as his classmates. Two courses of antibiotics have not cured his symptoms. On examination there were a few matted, non-tender cervical lymph nodes. His body weight was 12 kg.

1. What is the most probable diagnosis? (2 marks)', 'Presumptive childhood tuberculosis - pulmonary TB with tuberculous cervical lymphadenitis (persistent cough over 2 weeks not responding to antibiotics, fever, poor appetite, failure to gain weight, reduced activity and matted non-tender cervical lymph nodes).', null, '[{"point": "Tuberculosis in a child: pulmonary TB with cervical TB lymphadenitis (presumptive TB)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2022-case2', 1, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Persistent cough and poor weight gain in a child
A 4-year-old boy presented to the paediatric OPD with persistent cough and poor weight gain for 1 month. The child had mild fever, no appetite and was not as active as his classmates. Two courses of antibiotics have not cured his symptoms. On examination there were a few matted, non-tender cervical lymph nodes. His body weight was 12 kg.

2. How would you proceed to confirm the diagnosis, and what investigations would you order? (10 marks)', 'History: ask about contact with an adult with TB or chronic cough (household source case), duration of symptoms, night sweats, BCG vaccination and HIV risk; examine fully and plot the weight on a growth chart (failure to thrive). Bacteriological confirmation: collect specimens - induced sputum or gastric aspirate on two consecutive mornings (or nasopharyngeal aspirate, stool in young children) - for a rapid molecular test (Xpert MTB/RIF or Ultra, which also detects rifampicin resistance), smear microscopy for acid-fast bacilli and culture with drug susceptibility testing. Fine-needle aspiration (or excision biopsy) of a cervical lymph node for Xpert, AFB smear and cytology/histology (caseating granulomas). Tuberculin skin test (Mantoux: induration of 10 mm or more, or 5 mm or more if malnourished or HIV-positive) or an interferon-gamma release assay as evidence of infection. Chest X-ray (postero-anterior, with lateral if possible). Also HIV testing, complete blood count and ESR. If tests are negative but clinical, contact and X-ray features fit, diagnose clinically using the national paediatric TB algorithm and start treatment.', null, '[{"point": "History: contact with an adult with TB (household), symptoms, BCG status, HIV risk; examination and growth/ weight chart (weight for age)", "marks": 2}, {"point": "Bacteriological confirmation: induced sputum or gastric aspirate (2 samples)/ stool for Xpert MTB/RIF (Ultra), smear microscopy and culture/ drug susceptibility", "marks": 3}, {"point": "Lymph node fine-needle aspiration/ biopsy: Xpert, AFB smear, cytology/ histology (caseating granuloma)", "marks": 2}, {"point": "Tuberculin skin test (Mantoux; ≥10 mm, ≥5 mm if malnourished/ HIV) or IGRA; chest X-ray", "marks": 2}, {"point": "HIV test, CBC/ ESR; if bacteriologically negative - clinical diagnosis using the national algorithm", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2022-case2', 2, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Persistent cough and poor weight gain in a child
A 4-year-old boy presented to the paediatric OPD with persistent cough and poor weight gain for 1 month. The child had mild fever, no appetite and was not as active as his classmates. Two courses of antibiotics have not cured his symptoms. On examination there were a few matted, non-tender cervical lymph nodes. His body weight was 12 kg.

3. Who else should be screened for the disease? (3 marks)', 'All household and close contacts - parents, grandparents, siblings and other caregivers - with active search for the infectious adult source case (reverse contact tracing), since young children are usually infected by an adult at home. Close contacts in day-care or school (classmates and teachers) may also be screened. Contacts with symptoms are investigated; children under 5 and people with HIV in whom active TB is excluded should receive TB preventive treatment.', null, '[{"point": "Household and close contacts: parents, siblings, grandparents, caregivers - especially look for the adult source case (reverse contact tracing)", "marks": 2}, {"point": "Other close contacts: day-care/ school classmates and teachers; contacts under 5 years and with HIV get TB preventive treatment if TB excluded", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2022-case2', 3, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Persistent cough and poor weight gain in a child
A 4-year-old boy presented to the paediatric OPD with persistent cough and poor weight gain for 1 month. The child had mild fever, no appetite and was not as active as his classmates. Two courses of antibiotics have not cured his symptoms. On examination there were a few matted, non-tender cervical lymph nodes. His body weight was 12 kg.

4. What vaccine is used to prevent this disease, and what is its route of administration? (3 marks)', 'BCG (Bacillus Calmette-Guérin) vaccine, a live attenuated strain of Mycobacterium bovis, given at birth or as early as possible. Route: intradermal injection over the insertion of the left deltoid (upper arm), 0.05 mL for infants under 1 year (0.1 mL for older children); it leaves a small scar.', null, '[{"point": "BCG (Bacillus Calmette-Guérin), live attenuated, given at birth", "marks": 1.5}, {"point": "Intradermal, left upper arm (deltoid insertion), 0.05 mL in infants (0.1 mL older)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2022-case2', 4, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Persistent cough and poor weight gain in a child
A 4-year-old boy presented to the paediatric OPD with persistent cough and poor weight gain for 1 month. The child had mild fever, no appetite and was not as active as his classmates. Two courses of antibiotics have not cured his symptoms. On examination there were a few matted, non-tender cervical lymph nodes. His body weight was 12 kg.

5. Which forms of the disease does the vaccine protect against? (4 marks)', 'BCG mainly protects infants and young children against the severe, life-threatening forms of TB - tuberculous meningitis and miliary (disseminated) tuberculosis. Its protection against pulmonary TB in adolescents and adults, and against infection itself, is limited and variable, so it does not stop transmission.', null, '[{"point": "Severe forms in young children: tuberculous meningitis", "marks": 2}, {"point": "Miliary (disseminated) TB; limited/ variable protection against adult pulmonary TB and infection", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2022-case2', 5, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Persistent cough and poor weight gain in a child
A 4-year-old boy presented to the paediatric OPD with persistent cough and poor weight gain for 1 month. The child had mild fever, no appetite and was not as active as his classmates. Two courses of antibiotics have not cured his symptoms. On examination there were a few matted, non-tender cervical lymph nodes. His body weight was 12 kg.

6. What would be the chest X-ray findings in this disease? (8 marks)', 'In children the typical finding is enlargement of hilar and/or mediastinal (paratracheal) lymph nodes, often with a primary (Ghon) complex - a small parenchymal focus with enlarged hilar nodes. Enlarged nodes may compress the airways causing segmental or lobar collapse or obstructive hyperinflation; there may be persistent consolidation or bronchopneumonic patches not clearing with antibiotics. Other findings: miliary pattern (diffuse fine nodules of similar size), pleural effusion, and in older children and adolescents adult-type disease with upper-lobe infiltrates and cavities. Healed lesions may calcify. A normal X-ray does not exclude TB.', null, '[{"point": "Hilar and/ or mediastinal (paratracheal) lymphadenopathy - commonest in children", "marks": 2}, {"point": "Primary (Ghon) complex: parenchymal focus with enlarged hilar nodes", "marks": 1}, {"point": "Airway compression by nodes: segmental/ lobar collapse or hyperinflation; consolidation", "marks": 2}, {"point": "Miliary pattern (fine nodules), pleural effusion", "marks": 2}, {"point": "Cavities/ upper-lobe infiltrates in older children/ adolescents; calcification; X-ray may be normal", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2022-case2', 6, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C2Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Persistent cough and poor weight gain in a child
A 4-year-old boy presented to the paediatric OPD with persistent cough and poor weight gain for 1 month. The child had mild fever, no appetite and was not as active as his classmates. Two courses of antibiotics have not cured his symptoms. On examination there were a few matted, non-tender cervical lymph nodes. His body weight was 12 kg.

7. Describe the treatment regimen of the disease, including the doses and side effects of the drugs used in Bhutan. (10 marks)', 'Treatment follows the national TB guideline (based on WHO) with daily child-friendly dispersible fixed-dose combinations (FDCs) given by weight band.
Regimen: intensive phase of 2 months with isoniazid (H), rifampicin (R) and pyrazinamide (Z), adding ethambutol (E) in extensive disease or where HIV or isoniazid resistance is common; continuation phase of 4 months with H and R - 2HRZ(E)/4HR. (WHO 2022 allows a 4-month regimen, 2HRZ(E)/2HR, for non-severe TB in children aged 3 months to 16 years; peripheral lymph node TB counts as non-severe.)
Doses: isoniazid 10 mg/kg (7-15), rifampicin 15 mg/kg (10-20), pyrazinamide 35 mg/kg (30-40), ethambutol 20 mg/kg (15-25). For this 12 kg child (12-15.9 kg band): 3 tablets of RHZ 75/50/150 mg daily (plus ethambutol 100 mg x 3 if used) for 2 months, then 3 tablets of RH 75/50 mg daily; pyridoxine if malnourished. Doses are adjusted as the child gains weight.
Side effects: isoniazid - peripheral neuropathy (prevented by pyridoxine), hepatitis, rash; rifampicin - orange-red urine, tears and sweat, hepatitis, flu-like illness, thrombocytopenia, many drug interactions; pyrazinamide - hepatitis, joint pains (raised uric acid), rash; ethambutol - optic neuritis (reduced visual acuity and red-green colour vision). Jaundice, persistent vomiting or visual problems need urgent review.', null, '[{"point": "Regimen (national guideline, WHO-based): intensive phase 2 months HRZ (+E in extensive disease), continuation 4 months HR (2HRZ(E)/4HR); non-severe disease may be shortened to 4 months (2HRZ(E)/2HR) per WHO 2022", "marks": 3}, {"point": "Doses/kg: isoniazid 10 (7-15) mg/kg, rifampicin 15 (10-20) mg/kg, pyrazinamide 35 (30-40) mg/kg, ethambutol 20 (15-25) mg/kg; child dispersible FDC by weight band (12 kg: 3 tablets RHZ 75/50/150, then RH 75/50); daily, pyridoxine", "marks": 3}, {"point": "Side effects: isoniazid - peripheral neuropathy, hepatitis; rifampicin - orange urine/ tears, hepatitis, flu-like, drug interactions; pyrazinamide - hepatitis, joint pains (hyperuricaemia); ethambutol - optic neuritis (visual acuity/ colour vision)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2022-case2', 7, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C2Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Persistent cough and poor weight gain in a child
A 4-year-old boy presented to the paediatric OPD with persistent cough and poor weight gain for 1 month. The child had mild fever, no appetite and was not as active as his classmates. Two courses of antibiotics have not cured his symptoms. On examination there were a few matted, non-tender cervical lymph nodes. His body weight was 12 kg.

8. How would you manage adherence to treatment in this child? (10 marks)', 'Counsel the parents and caregivers at the start and at every visit: what TB is, that it is curable, the duration of treatment, the importance of giving every dose even when the child feels better, how to give the drugs and which side effects to report; identify a responsible treatment supporter. Use directly observed treatment - by a health worker, or by a trained family member/community volunteer with regular supervision (video-observed therapy where available) - and keep a treatment card. Use child-friendly dispersible FDC tablets dissolved in a little water, at the correct weight-band dose, given at the same time each day with routine activities. Follow up at least monthly: weigh the child, adjust the dose, check symptoms, side effects and pill counts; treat side effects promptly so they do not cause stopping. Trace missed doses quickly (contact the family within 1-2 days) and use phone reminders. Give nutritional support and counselling, ensure free drugs and help with travel costs, reduce stigma and involve the school so the child can continue attending once non-infectious. Screen and treat the family''s source case. Record treatment and report the outcome (cured/treatment completed).', null, '[{"point": "Counsel and educate parents/ caregivers on TB, duration, importance of every dose, side effects; involve family; treatment supporter", "marks": 3}, {"point": "Directly observed treatment (DOT) by health worker or trained caregiver/ community supporter; treatment card; video-observed where available", "marks": 2}, {"point": "Child-friendly dispersible FDCs, correct weight-band dosing, give with food/ routine; manage side effects promptly", "marks": 2}, {"point": "Monthly follow-up (weight, dose adjustment, symptoms), missed-dose tracing within 1-2 days, reminders; nutritional support, free drugs/ transport support, address stigma, school support; record and report outcome", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2022-case2', 8, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C2Q8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In chlorination of drinking water, the recommended minimum free residual chlorine at the end of one hour of contact is', null, 'A free residual chlorine of 0.5 mg/L after one hour of contact is the standard (Park).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '5 mg/L', false, 1), ('B', '0.5 mg/L', true, 2), ('C', '2 mg/L', false, 3), ('D', '0.1 mg/L', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Using a 75 g oral glucose tolerance test (WHO 2013), gestational diabetes is diagnosed if the fasting plasma glucose is at least', null, 'WHO 2013: GDM if fasting ≥5.1 mmol/L, 1-hour ≥10.0 or 2-hour ≥8.5 mmol/L.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '11.1 mmol/L (200 mg/dL)', false, 1), ('B', '5.1 mmol/L (92 mg/dL)', true, 2), ('C', '6.1 mmol/L (110 mg/dL)', false, 3), ('D', '7.8 mmol/L (140 mg/dL)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A man has fractures of the left lower ribs after a fall and is hypotensive. Which organ is most likely to be injured?', null, 'Left lower rib fractures are associated with splenic injury (right lower ribs with liver injury).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Stomach', false, 1), ('B', 'Pancreas', false, 2), ('C', 'Spleen', true, 3), ('D', 'Liver', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Mpox (monkeypox) virus belongs to which genus?', null, 'Mpox virus is an orthopoxvirus, like the smallpox (variola) virus.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Varicellovirus', false, 1), ('B', 'Molluscipoxvirus', false, 2), ('C', 'Parapoxvirus', false, 3), ('D', 'Orthopoxvirus', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Subacute sclerosing panencephalitis (SSPE) is a late complication of', null, 'SSPE is a rare, fatal degenerative brain disease appearing years after measles infection.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'mumps', false, 1), ('B', 'measles', true, 2), ('C', 'rubella', false, 3), ('D', 'chickenpox', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A trauma patient has severe breathlessness, hypotension, distended neck veins, absent breath sounds on one side and a deviated trachea. What is the immediate treatment?', null, 'Tension pneumothorax is a clinical diagnosis: decompress immediately with a needle, then insert a chest drain.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Pericardiocentesis', false, 1), ('B', 'Chest X-ray before any procedure', false, 2), ('C', 'Needle decompression of the affected side', true, 3), ('D', 'Intravenous antibiotics', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The first stage of labour ends with', null, 'The first stage lasts from the onset of true labour to full (10 cm) cervical dilatation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'full dilatation of the cervix', true, 1), ('B', 'delivery of the placenta', false, 2), ('C', 'delivery of the baby', false, 3), ('D', 'rupture of the membranes', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Umbilical cord prolapse is diagnosed with a live foetus. What is the immediate management?', null, 'Relieve cord compression by elevating the presenting part (knee-chest or Trendelenburg, bladder filling) and deliver urgently.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'N8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Lift the presenting part off the cord (knee-chest position) and arrange urgent delivery', true, 1), ('B', 'Start oxytocin to speed up labour', false, 2), ('C', 'Push the cord back into the uterus and wait', false, 3), ('D', 'Rupture the membranes', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N8';
commit;

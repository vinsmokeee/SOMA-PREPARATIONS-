-- ME Paper III (Technical, MBBS / Medicine): BCSE 2021, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'mbbs-medicine', 'MBBS / Medicine' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'mbbs-medicine') is null then raise exception 'unknown specialisation mbbs-medicine'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The treatment of post thyroidectomy patient who develops tetany is', null, 'Post-thyroidectomy tetany is due to hypocalcaemia (parathyroid injury); symptomatic tetany is treated with slow IV 10% calcium gluconate.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'IV calcium gluconate', true, 1), ('B', 'Calcitonin', false, 2), ('C', 'Bicarbonate', false, 3), ('D', 'Thyroxine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The cause of death in placenta previa is due to', null, 'Placenta praevia kills mainly through haemorrhage - antepartum and postpartum - and haemorrhagic shock.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Infection', false, 1), ('B', 'Hemorrhage', true, 2), ('C', 'Toxemia', false, 3), ('D', 'Thrombophlebitis', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Covishield (Astrazeneca) Covid-19 vaccine is', null, 'Covishield (ChAdOx1 nCoV-19, Oxford-AstraZeneca) uses a non-replicating chimpanzee (simian) adenovirus vector.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'simian adeno virus vector vaccine.', true, 1), ('B', 'whole virus vaccine.', false, 2), ('C', 'attenuated virus vaccine.', false, 3), ('D', 'mRNA vaccine.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Endotracheal intubation is performed for the following, EXCEPT', null, 'Intubation is done to maintain and protect the airway and allow mechanical ventilation; giving drugs is not an indication (the tracheal route is only a last-resort route when IV/IO access is unavailable).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Maintain the airway', false, 1), ('B', 'Provide mechanical ventilation', false, 2), ('C', 'Protect the airway', false, 3), ('D', 'Administer drugs', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The classical triad of hypertensive encephalopathy are', null, 'Hypertensive encephalopathy: severe hypertension with altered consciousness (headache, confusion, seizures) and papilloedema.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Severe hypertension, altered level of consciousness and neuropathy', false, 1), ('B', 'Severe hypertension, altered level of consciousness and retinopathy', false, 2), ('C', 'Severe hypertension, altered level of consciousness and nephropathy', false, 3), ('D', 'Severe hypertension, altered level of consciousness and papilloedema.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following features are seen in iron-deficiency anemia?', null, 'Iron deficiency gives hypochromic, microcytic red cells with low serum ferritin.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'There are hypochromic and macrocytic erythrocytes.', false, 1), ('B', 'There are hypochromic and microcytic erythrocytes.', true, 2), ('C', 'There is hyperchromic and microcytosis.', false, 3), ('D', 'There is macrocytic erythrocytes and reduced serum ferritin value.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In hypocalcemia, which one of the following is true?', null, 'Hypocalcaemia causes neuromuscular irritability: Chvostek and Trousseau signs are positive, reflexes are brisk and the QT interval is prolonged; symptoms depend on ionised calcium.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'There is shortening of QT interval.', false, 1), ('B', 'The signs and symptoms of hypocalcemia is due to total calcium.', false, 2), ('C', 'Trousseau sign positive and negative deep tendon reflexes.', false, 3), ('D', 'Chvostek sign is positive.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Giardia intestinalis causes disease in the', null, 'Giardia lamblia (intestinalis) infects the small intestine (duodenum and jejunum), causing diarrhoea, bloating and malabsorption.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'rectum and causes bleeding.', false, 1), ('B', 'large intestine and causes diarrhoea.', false, 2), ('C', 'small intestine and causes diarrhea.', true, 3), ('D', 'ascending colon and causes obstruction.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All of the following regarding hydatidiform mole are true, EXCEPT', null, 'Choriocarcinoma is a rare complication (about 2-3% of complete moles); the other statements are true - moles are partial or complete, may pass vesicles, and are evacuated by suction curettage.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'choriocarcinoma is common complication.', true, 1), ('B', 'treatment is by dilation and curettage.', false, 2), ('C', 'passing grape like cysts per vagina.', false, 3), ('D', 'partial or complete mole.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The most common carcinoma of lungs is', null, 'Adenocarcinoma is now the most common type of lung cancer overall, including in non-smokers and women.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Squamous cell carcinoma.', false, 1), ('B', 'Small cell carcinoma.', false, 2), ('C', 'Adenocarcinoma.', true, 3), ('D', 'Bronchoalveolar cell carcinoma.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Combined Oral pills used for family planning contain', null, 'The standard low-dose combined pill contains levonorgestrel 0.15 mg and ethinylestradiol 0.03 mg (written ''oestradiol'' in the paper).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Levonorgestrel 1.50 mg and oestradiol 0. 30mg', false, 1), ('B', 'Levonorgestrel 0.10 mg and oestradiol 0.01mg', false, 2), ('C', 'Levonorgestrel 0.15 mg and oestradiol 0.03mg', true, 3), ('D', 'Levonorgestrel 0.5 mg and oestradiol 0.30mg', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Glipizide is a', null, 'Glipizide is a second-generation sulfonylurea that stimulates insulin release from pancreatic beta cells.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Sulfonylurea', true, 1), ('B', 'Alpha-glucosidase inhibitor', false, 2), ('C', 'Insulin sensitizer', false, 3), ('D', 'Non-sulfonylurea', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In woman yield of gonococci is best from', null, 'In women gonococci are best recovered from the endocervix (cervical swab).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Posterior vaginal fornix', false, 1), ('B', 'Vulva', false, 2), ('C', 'Cervix', true, 3), ('D', 'Urethra', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A 40-year-old man presented to the OPD with fever for 5 days, severe headache and bone pain. Patient had been to Gelephu and had stayed for 10 days. On examination, the temperature of 39.5 °C and petechiae on the upper part of body was observed.

a) What is the most probable diagnosis? (1 mark)', 'a) Dengue fever - acute fever with severe headache, retro-orbital and bone (''break-bone'') pain and petechiae after a stay in Gelephu, where dengue occurs in the southern foothills.', null, '[{"point": "Dengue fever (with warning signs to be looked for)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2021-s1', 1, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A 40-year-old man presented to the OPD with fever for 5 days, severe headache and bone pain. Patient had been to Gelephu and had stayed for 10 days. On examination, the temperature of 39.5 °C and petechiae on the upper part of body was observed.

b) Name the vectors that transmit the disease? (2 marks)', 'b) Female Aedes mosquitoes: Aedes aegypti (main vector) and Aedes albopictus, which bite during the day and breed in clean stored water.', null, '[{"point": "Aedes aegypti (main) and Aedes albopictus mosquitoes (day-biting)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2021-s1', 2, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A 40-year-old man presented to the OPD with fever for 5 days, severe headache and bone pain. Patient had been to Gelephu and had stayed for 10 days. On examination, the temperature of 39.5 °C and petechiae on the upper part of body was observed.

c) Mention the warning signs from progression to severe stage of the disease. (2 marks)', 'c) WHO (2009) warning signs, usually around defervescence (days 3-7): abdominal pain or tenderness; persistent vomiting; clinical fluid accumulation (ascites, pleural effusion); mucosal bleeding (gums, nose, gastrointestinal); lethargy or restlessness; liver enlargement more than 2 cm; and a rising haematocrit together with a rapid fall in platelet count. A patient with any warning sign needs admission and close monitoring for severe dengue (plasma leakage with shock, severe bleeding, organ impairment).', null, '[{"point": "Any four: abdominal pain/ tenderness, persistent vomiting, clinical fluid accumulation (ascites, pleural effusion), mucosal bleeding, lethargy/ restlessness, liver enlargement >2 cm, rising haematocrit with rapid fall in platelets", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2021-s1', 3, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A 48-year-old female presented to the OPD with headache and giddiness for a duration of 2 weeks. She is a diabetic on treatment. Her BP was 160/100 mmHg. Systemic examination was normal.

a) Write two differential diagnosis of the patient? (2 marks)', 'a) 1. Stage 2 (grade 2) essential hypertension in a diabetic patient, causing headache and giddiness. 2. Secondary hypertension due to diabetic kidney disease (diabetic nephropathy) or another renal cause. Other possibilities: hypoglycaemia from her diabetes drugs or poorly controlled diabetes causing giddiness; thyroid disease or Cushing''s syndrome.', null, '[{"point": "Any two: primary (essential) hypertension stage 2 with diabetes; secondary hypertension from diabetic kidney disease/ renal cause; hypoglycaemia or poorly controlled diabetes (hyperglycaemia) causing headache and giddiness; (other causes: thyroid, Cushing''s)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2021-s2', 1, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A 48-year-old female presented to the OPD with headache and giddiness for a duration of 2 weeks. She is a diabetic on treatment. Her BP was 160/100 mmHg. Systemic examination was normal.

b) Mention the relevant blood tests for the patient. (1 mark)', 'b) Fasting blood glucose and HbA1c; serum creatinine (eGFR), urea and electrolytes (especially potassium); lipid profile; plus urine for albumin/ protein (urine albumin-creatinine ratio) and an ECG.', null, '[{"point": "Blood glucose (fasting/ HbA1c), renal function (creatinine, urea, electrolytes/ potassium), lipid profile (± urine albumin)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2021-s2', 2, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A 48-year-old female presented to the OPD with headache and giddiness for a duration of 2 weeks. She is a diabetic on treatment. Her BP was 160/100 mmHg. Systemic examination was normal.

c) Name one antihypertensive drug each from angiotensin receptor blocker (ARB) and diuretic. (2 marks)', 'c) Angiotensin receptor blocker: losartan (or telmisartan, olmesartan, valsartan) - preferred in diabetes because it protects the kidneys. Diuretic: hydrochlorothiazide (or chlorthalidone, indapamide).', null, '[{"point": "ARB: losartan (telmisartan, olmesartan, valsartan); diuretic: hydrochlorothiazide (chlorthalidone, indapamide)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2021-s2', 3, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S2c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S2c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A 45-year-old male had been consuming alcohol for the last 20 years. He was presented to the Emergency department with complaints of distension of abdomen and blood in stool. He was disoriented.

a) Write three causes of the above condition. (2 marks)', 'a) Causes of cirrhosis (chronic liver disease): chronic alcohol use; chronic hepatitis B; chronic hepatitis C; also non-alcoholic fatty liver disease, autoimmune hepatitis, Wilson''s disease and haemochromatosis. (If the question is read as the causes of his bleeding: oesophageal or gastric varices, portal hypertensive gastropathy and peptic ulcer/ gastritis.)', null, '[{"point": "Decompensated chronic liver disease/ cirrhosis with portal hypertension - any three causes: alcohol, chronic hepatitis B, hepatitis C, non-alcoholic fatty liver disease, autoimmune hepatitis, Wilson''s disease, haemochromatosis; (also accept causes of the bleeding: oesophageal/ gastric varices, portal hypertensive gastropathy, peptic ulcer)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Part a) ''three causes of the above condition'' is ambiguous: the key accepts causes of cirrhosis or causes of the bleeding."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2021-s3', 1, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A 45-year-old male had been consuming alcohol for the last 20 years. He was presented to the Emergency department with complaints of distension of abdomen and blood in stool. He was disoriented.

b) Name one complication of the above condition. (1 mark)', 'b) Hepatic encephalopathy (others: variceal haemorrhage, spontaneous bacterial peritonitis, hepatorenal syndrome, hepatocellular carcinoma, coagulopathy).', null, '[{"point": "Any one: hepatic encephalopathy, variceal bleeding, spontaneous bacterial peritonitis, hepatorenal syndrome, hepatocellular carcinoma, coagulopathy", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Part a) ''three causes of the above condition'' is ambiguous: the key accepts causes of cirrhosis or causes of the bleeding."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2021-s3', 2, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A 45-year-old male had been consuming alcohol for the last 20 years. He was presented to the Emergency department with complaints of distension of abdomen and blood in stool. He was disoriented.

c) Name the three stages of the alcohol liver disease. (2 marks)', 'c) 1. Alcoholic fatty liver (steatosis) - reversible on stopping alcohol. 2. Alcoholic hepatitis - inflammation and liver cell necrosis. 3. Alcoholic cirrhosis - fibrosis and regenerating nodules, irreversible.', null, '[{"point": "Alcoholic fatty liver (steatosis), alcoholic hepatitis, alcoholic cirrhosis", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Part a) ''three causes of the above condition'' is ambiguous: the key accepts causes of cirrhosis or causes of the bleeding."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2021-s3', 3, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S3c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S3c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A 3-year-old child was brought by his mother to the pediatric OPD with fever, headache, irritability and drowsiness for the duration of 5 days. The mother of a child said that the child had loss of appetite and weight for the period of 2 weeks. On examination, the child was irritable.

a) What is the most probable diagnosis? (1 mark)', 'a) Tuberculous meningitis (subacute fever, headache, irritability and drowsiness in a young child after two weeks of anorexia and weight loss).', null, '[{"point": "Tuberculous meningitis", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2021-s4', 1, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A 3-year-old child was brought by his mother to the pediatric OPD with fever, headache, irritability and drowsiness for the duration of 5 days. The mother of a child said that the child had loss of appetite and weight for the period of 2 weeks. On examination, the child was irritable.

b) Name the common features of the 2nd stage of this disease. (2 marks)', 'b) Stage II (meningitic stage): the child is drowsy or confused but not in coma, with signs of meningeal irritation (neck stiffness, positive Kernig''s and Brudzinski''s signs), vomiting and headache, cranial nerve palsies (especially the sixth, also third and seventh), focal neurological signs such as hemiparesis, convulsions and signs of raised intracranial pressure. (Stage I is the non-specific prodrome with a normal level of consciousness; stage III is coma, decerebrate or decorticate posture and dense deficits.)', null, '[{"point": "Stage II (meningitic): signs of meningeal irritation (neck stiffness, Kernig''s), drowsiness/ confusion, cranial nerve palsies (VI, III, VII), vomiting, focal deficits, convulsions, raised ICP", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2021-s4', 2, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A 3-year-old child was brought by his mother to the pediatric OPD with fever, headache, irritability and drowsiness for the duration of 5 days. The mother of a child said that the child had loss of appetite and weight for the period of 2 weeks. On examination, the child was irritable.

c) What is the most important diagnostic test and describe the findings. (2 marks)', 'c) Lumbar puncture with cerebrospinal fluid (CSF) analysis (after excluding raised ICP clinically or by CT): raised opening pressure; clear or slightly turbid fluid that forms a cobweb clot on standing; moderately raised cells (about 50-500/mm3), mainly lymphocytes; markedly raised protein (1-5 g/L); low glucose (less than half the blood glucose); acid-fast bacilli on smear (rarely) and positive Xpert MTB/RIF or culture for Mycobacterium tuberculosis.', null, '[{"point": "Lumbar puncture - CSF: raised pressure, clear/ cobweb clot, lymphocytes (about 50-500/mm3), high protein, low glucose (<50% of blood), AFB/ Xpert MTB/RIF positive", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2021-s4', 3, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S4c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S4c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
A 25-year-old married lady presented to emergency with per vaginal bleeding for a duration of 2 days and pain in the lower abdomen for 1 day. On examination, Her BP was 160/110mmHg, abdomen was soft and mildly tender. On vaginal examination, os was 2cm dilated with active bleeding with clots.

1. Mention three relevant questions you would ask regarding the diagnosis. (3 marks)', '1. When was your last menstrual period (how many months pregnant are you) and has pregnancy been confirmed (pregnancy test or ultrasound)? 2. Have you passed any fleshy tissue, products of conception or grape-like vesicles? 3. Do you have headache, blurring of vision, swelling or epigastric pain, or known high blood pressure? Other useful questions: previous abortions and obstetric history, any trauma or attempt to end the pregnancy, fever or foul-smelling discharge, and the amount of bleeding (pads soaked).', null, '[{"point": "Any three: date of last menstrual period/ duration of amenorrhoea (gestational age), urine pregnancy test/ previous scan, passage of products of conception or grape-like tissue, history of hypertension/ headache/ visual symptoms, previous abortions/ obstetric history, trauma or interference, fever", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2021-case1', 1, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
A 25-year-old married lady presented to emergency with per vaginal bleeding for a duration of 2 days and pain in the lower abdomen for 1 day. On examination, Her BP was 160/110mmHg, abdomen was soft and mildly tender. On vaginal examination, os was 2cm dilated with active bleeding with clots.

2. What are the most probable diagnosis? (3 marks)', 'With a dilated os (2 cm), active bleeding with clots and lower abdominal pain, the most probable diagnosis in early pregnancy is an inevitable abortion (incomplete abortion if products have been partly passed). Her BP of 160/110 mmHg is unusual in early pregnancy and should raise the possibility of a hydatidiform (molar) pregnancy, in which pre-eclampsia can appear before 20 weeks. If the pregnancy is beyond 20 weeks, the bleeding is antepartum haemorrhage - most likely abruptio placentae associated with severe pre-eclampsia - with the woman in (preterm) labour.', null, '[{"point": "Inevitable abortion (os dilated with active bleeding and pain) - if before 20 weeks; incomplete abortion if tissue passed", "marks": 1.5}, {"point": "With hypertension 160/110: early-onset hypertension suggests hydatidiform mole; if beyond 20 weeks - antepartum haemorrhage (abruptio placentae) with severe pre-eclampsia / preterm labour", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2021-case1', 2, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
A 25-year-old married lady presented to emergency with per vaginal bleeding for a duration of 2 days and pain in the lower abdomen for 1 day. On examination, Her BP was 160/110mmHg, abdomen was soft and mildly tender. On vaginal examination, os was 2cm dilated with active bleeding with clots.

3. Mention five types of abortions and define them. (5 marks)', 'Abortion is the end of pregnancy before the foetus is viable (before 20 weeks in the WHO definition or 28 weeks in some national definitions, or foetal weight under 500 g).
1. Threatened abortion: vaginal bleeding, with or without mild pain, with the cervical os closed; the pregnancy may continue.
2. Inevitable abortion: bleeding with pain and a dilated cervical os; the pregnancy cannot be saved.
3. Incomplete abortion: part of the products of conception has been expelled and part is retained; os open, bleeding continues.
4. Complete abortion: all products of conception have been expelled; the os closes and bleeding and pain settle.
5. Missed abortion: the embryo or foetus has died but is retained in the uterus, with the os closed and often no bleeding.
Others: septic abortion (abortion complicated by infection of the uterus), recurrent (habitual) abortion (three or more consecutive spontaneous abortions), and induced abortion (therapeutic or unsafe/ criminal).', null, '[{"point": "Threatened: bleeding with/ without mild pain, os closed, pregnancy continues", "marks": 1}, {"point": "Inevitable: bleeding and pain, os open, pregnancy cannot continue", "marks": 1}, {"point": "Incomplete: some products expelled, some retained, os open", "marks": 1}, {"point": "Complete: all products expelled, os closed, bleeding settles", "marks": 1}, {"point": "Missed (silent): foetus dead but retained, os closed; also septic abortion (infected), recurrent abortion (3 or more consecutive)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2021-case1', 3, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
A 25-year-old married lady presented to emergency with per vaginal bleeding for a duration of 2 days and pain in the lower abdomen for 1 day. On examination, Her BP was 160/110mmHg, abdomen was soft and mildly tender. On vaginal examination, os was 2cm dilated with active bleeding with clots.

4. Name three signs of ectopic pregnancy. (3 marks)', 'Lower abdominal tenderness with guarding and rebound (peritonism); cervical motion (excitation) tenderness on vaginal examination; a tender adnexal mass with a uterus smaller than expected for dates; with rupture - pallor, tachycardia, hypotension and shock, shoulder-tip pain and a full, tender pouch of Douglas.', null, '[{"point": "Any three: abdominal/ adnexal tenderness and guarding, cervical motion (excitation) tenderness, adnexal mass, uterus smaller than dates, signs of shock (pallor, tachycardia, hypotension), shoulder-tip pain/ peritonism, bulging pouch of Douglas", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2021-case1', 4, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
A 25-year-old married lady presented to emergency with per vaginal bleeding for a duration of 2 days and pain in the lower abdomen for 1 day. On examination, Her BP was 160/110mmHg, abdomen was soft and mildly tender. On vaginal examination, os was 2cm dilated with active bleeding with clots.

5. Mention two relevant blood test to be done for this patient. (3 marks)', '1. Complete blood count - haemoglobin (blood loss) and platelets (low in severe pre-eclampsia/ HELLP). 2. Blood grouping, Rh typing and cross-matching (for transfusion and anti-D). Because of her high blood pressure and possible molar pregnancy also: serum beta-hCG, liver and renal function tests, coagulation profile, with urine for protein and an ultrasound scan.', null, '[{"point": "Complete blood count/ haemoglobin and platelets", "marks": 1}, {"point": "Blood group, Rh type and cross-match", "marks": 1}, {"point": "Others for hypertension/ mole: serum beta-hCG, renal and liver function tests, coagulation profile (with urine protein)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2021-case1', 5, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
A 25-year-old married lady presented to emergency with per vaginal bleeding for a duration of 2 days and pain in the lower abdomen for 1 day. On examination, Her BP was 160/110mmHg, abdomen was soft and mildly tender. On vaginal examination, os was 2cm dilated with active bleeding with clots.

6. Define heterotopic pregnancy. (2 marks)', 'Heterotopic pregnancy is the coexistence of an intrauterine pregnancy and an ectopic pregnancy (usually tubal) at the same time. It is rare in natural conception (about 1 in 30,000) but much commoner after assisted reproduction such as IVF or ovulation induction.', null, '[{"point": "Simultaneous intrauterine and ectopic (usually tubal) pregnancy", "marks": 1.5}, {"point": "Rare naturally (about 1 in 30,000), more common after assisted reproduction (IVF/ ovulation induction)", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2021-case1', 6, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C1Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
A 25-year-old married lady presented to emergency with per vaginal bleeding for a duration of 2 days and pain in the lower abdomen for 1 day. On examination, Her BP was 160/110mmHg, abdomen was soft and mildly tender. On vaginal examination, os was 2cm dilated with active bleeding with clots.

7. What drug and dose is used for the treatment of Rh negative mothers and when? (3 marks)', 'Anti-D immunoglobulin (Rh immune globulin) is given intramuscularly to an Rh-negative woman who is not already sensitised (indirect Coombs test negative). Dose: 300 µg (1500 IU) after the birth of an Rh-positive baby (more if the Kleihauer test shows a large feto-maternal haemorrhage); after abortion or ectopic pregnancy - 50 µg before 12 weeks and 300 µg after 12 weeks; routine antenatal prophylaxis of 300 µg at 28 weeks where the programme uses it. Timing: within 72 hours of delivery or of any sensitising event (abortion, ectopic pregnancy, antepartum haemorrhage, amniocentesis, external cephalic version, abdominal trauma).', null, '[{"point": "Drug: anti-D immunoglobulin, IM, to Rh-negative non-sensitised (indirect Coombs negative) mother", "marks": 1}, {"point": "Dose: 300 µg (1500 IU) after delivery of an Rh-positive baby; 50 µg after abortion/ ectopic before 12 weeks (300 µg after 12 weeks); 300 µg antenatal prophylaxis at 28 weeks where used", "marks": 1}, {"point": "When: within 72 hours of delivery or a sensitising event (abortion, ectopic, APH, amniocentesis, external cephalic version, trauma)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2021-case1', 7, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C1Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C1Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
A 25-year-old married lady presented to emergency with per vaginal bleeding for a duration of 2 days and pain in the lower abdomen for 1 day. On examination, Her BP was 160/110mmHg, abdomen was soft and mildly tender. On vaginal examination, os was 2cm dilated with active bleeding with clots.

8. Define antepartum haemorrhage. (2 marks)', 'Antepartum haemorrhage is bleeding from or into the genital tract occurring after the period of viability (from 20 weeks in WHO usage; 24 or 28 weeks in some guidelines) and before the birth of the baby.', null, '[{"point": "Bleeding from or into the genital tract after the period of viability (after 20 weeks, or 24/28 weeks by some definitions) and before the birth of the baby", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2021-case1', 8, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C1Q8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C1Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C1Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
A 25-year-old married lady presented to emergency with per vaginal bleeding for a duration of 2 days and pain in the lower abdomen for 1 day. On examination, Her BP was 160/110mmHg, abdomen was soft and mildly tender. On vaginal examination, os was 2cm dilated with active bleeding with clots.

9. Mention three causes of antepartum hemorrhage. (3 marks)', '1. Placenta praevia. 2. Abruptio placentae (accidental haemorrhage). 3. Other causes: vasa praevia, local lesions of the cervix and vagina (cervical polyp, ectropion, cervicitis, carcinoma, trauma), uterine rupture, a heavy ''show'' of labour, and unexplained (indeterminate) bleeding.', null, '[{"point": "Placenta praevia", "marks": 1}, {"point": "Abruptio placentae (accidental haemorrhage)", "marks": 1}, {"point": "Local/ other: vasa praevia, cervical/ vaginal lesions (polyp, cervicitis, carcinoma), uterine rupture, show of labour, unexplained", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2021-case1', 9, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C1Q9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q9' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C1Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
A 25-year-old married lady presented to emergency with per vaginal bleeding for a duration of 2 days and pain in the lower abdomen for 1 day. On examination, Her BP was 160/110mmHg, abdomen was soft and mildly tender. On vaginal examination, os was 2cm dilated with active bleeding with clots.

10. How will you manage this patient including investigations? (10 marks)', 'Immediate care: call for senior help; assess airway, breathing and circulation; insert two large-bore IV cannulae, start crystalloids and send blood for group, Rh and cross-match; transfuse if heavily bleeding or in shock; monitor pulse, BP, respiration, SpO2, bleeding and urine output (catheter).
Investigations: CBC (haemoglobin, platelets), blood group and Rh, cross-match, coagulation profile (PT, aPTT, fibrinogen), renal function, liver enzymes, uric acid, urine for protein; serum beta-hCG; pelvic/ obstetric ultrasound to determine gestational age, viability, retained products, molar (''snowstorm'') pattern and placental site.
Blood pressure: 160/110 mmHg is severe-range and must be lowered promptly - labetalol IV (20 mg, then 40-80 mg every 10 minutes, maximum 300 mg), hydralazine 5 mg IV, or oral nifedipine 10 mg - to about 140-150/90-100 mmHg; give magnesium sulphate for seizure prophylaxis if there are features of severe pre-eclampsia.
Definitive treatment depends on gestation:
- Early pregnancy (inevitable/ incomplete abortion): evacuate the uterus - manual vacuum aspiration or suction evacuation (or misoprostol if appropriate), with oxytocin to contract the uterus; send tissue for histology. If a molar pregnancy is confirmed: suction evacuation, chest X-ray and serial beta-hCG follow-up, with contraception during follow-up.
- Beyond 20 weeks (abruption with pre-eclampsia): stabilise, then deliver - usually vaginally after amniotomy and oxytocin, caesarean section for maternal or foetal indications; be ready for PPH and DIC.
Also: anti-D immunoglobulin if Rh negative; antibiotics if there are signs of infection; analgesia; postpartum/ post-abortion monitoring of BP; counselling, family planning and follow-up for hypertension.', null, '[{"point": "Resuscitation: call for help, ABC, two large-bore IV cannulae, fluids, blood cross-match and transfusion, vital signs and urine output monitoring", "marks": 2.5}, {"point": "Investigations: CBC, platelets, blood group/ Rh, cross-match, coagulation profile, RFT, LFT, urine protein, beta-hCG, ultrasound (gestational age, viability, retained products, mole, placental site)", "marks": 2.5}, {"point": "Control severe BP: labetalol IV/ hydralazine IV/ oral nifedipine to about 140-150/90-100; MgSO4 if severe pre-eclampsia features", "marks": 2}, {"point": "Definitive: early pregnancy - evacuate the uterus (MVA/ suction evacuation, misoprostol), oxytocin; mole - suction evacuation and hCG follow-up; >20 weeks - stabilise and deliver; anti-D if Rh negative; antibiotics if septic; counselling, contraception/ follow-up", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2021-case1', 10, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C1Q10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q10' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
A 25-year-old married lady presented to emergency with per vaginal bleeding for a duration of 2 days and pain in the lower abdomen for 1 day. On examination, Her BP was 160/110mmHg, abdomen was soft and mildly tender. On vaginal examination, os was 2cm dilated with active bleeding with clots.

11. What is HELLP syndrome? (3 marks)', 'HELLP syndrome is a severe variant of pre-eclampsia characterised by Haemolysis, Elevated Liver enzymes and Low Platelets. It usually occurs in the third trimester or soon after delivery and presents with epigastric or right upper quadrant pain, nausea, vomiting and malaise; hypertension and proteinuria may be mild. Laboratory criteria (Tennessee): haemolysis (schistocytes on smear, LDH 600 IU/L or more, raised bilirubin), AST or ALT about twice the upper limit of normal, and platelets below 100,000/µL. It can lead to DIC, placental abruption, liver haematoma or rupture, renal failure and maternal and foetal death. Management is to stabilise the mother (BP control, magnesium sulphate, blood products) and deliver.', null, '[{"point": "Haemolysis, Elevated Liver enzymes, Low Platelets", "marks": 1.5}, {"point": "Severe form/ complication of pre-eclampsia (may occur without marked hypertension), presents with epigastric/ RUQ pain, nausea, malaise", "marks": 0.5}, {"point": "Criteria/ significance: LDH ≥600 IU/L or schistocytes, AST/ALT about twice normal, platelets <100,000/µL; risks DIC, liver rupture, abruption, renal failure - treat by stabilising and delivery", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2021-case1', 11, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C1Q11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q11' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C1Q11';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q11';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
A 25-year-old married lady presented to emergency with per vaginal bleeding for a duration of 2 days and pain in the lower abdomen for 1 day. On examination, Her BP was 160/110mmHg, abdomen was soft and mildly tender. On vaginal examination, os was 2cm dilated with active bleeding with clots.

12. What is the drug used for the treatment of eclampsia, dosage and route, mechanism of action, side effects, and treatment of the side effect. (10 marks)', 'Drug: magnesium sulphate (MgSO4), the drug of choice for preventing and treating eclamptic seizures.
Dosage and route: Pritchard (IM) regimen - loading dose 4 g IV as a 20% solution over 5-15 minutes, followed immediately by 10 g of 50% solution deep IM (5 g in each buttock, with 1 mL 2% lignocaine); maintenance 5 g IM every 4 hours in alternate buttocks. Zuspan (IV) regimen - 4-6 g IV loading over 15-20 minutes, then 1-2 g per hour by IV infusion. Continue for 24 hours after delivery or after the last seizure, whichever is later. If seizures recur, give a further 2 g IV (2-4 g depending on weight) over 5 minutes.
Mechanism of action: magnesium is a physiological calcium antagonist and blocks NMDA (glutamate) receptors, reducing neuronal excitability and raising the seizure threshold; it causes cerebral vasodilatation, relieving cerebral vasospasm and ischaemia, and protects the blood-brain barrier; at the neuromuscular junction it reduces acetylcholine release.
Side effects: flushing, feeling of warmth, sweating, nausea, vomiting, headache, pain at the injection site, mild hypotension. Toxicity (therapeutic level about 4-7 mEq/L): loss of patellar reflex (above about 10 mEq/L), respiratory depression and arrest (about 15 mEq/L), cardiac conduction defects and cardiac arrest (above about 25 mEq/L); toxicity is more likely with oliguria because magnesium is excreted by the kidneys. Before each dose check that the patellar reflex is present, respiratory rate is at least 16/min and urine output at least 30 mL/hour (100 mL in 4 hours).
Treatment of the side effect (toxicity): stop magnesium sulphate; give the antidote calcium gluconate 1 g (10 mL of 10% solution) IV slowly over 10 minutes; give oxygen and support breathing (bag-mask ventilation or intubation if respiratory arrest); monitor until reflexes and breathing recover.', null, '[{"point": "Drug: magnesium sulphate (MgSO4)", "marks": 1}, {"point": "Dosage and route: Pritchard - loading 4 g IV (20% solution over 5-15 min) plus 10 g IM (5 g each buttock), maintenance 5 g IM 4-hourly alternate buttocks; or Zuspan - 4-6 g IV loading then 1-2 g/h IV infusion; continue 24 h after delivery or last fit; extra 2 g IV if fits recur", "marks": 3}, {"point": "Mechanism: calcium antagonist/ NMDA receptor blocker - reduces neuronal excitability and raises seizure threshold, cerebral vasodilatation reducing cerebral vasospasm/ ischaemia, reduces acetylcholine release at neuromuscular junction", "marks": 2}, {"point": "Side effects: flushing, warmth, nausea, injection pain; toxicity - loss of patellar reflex, respiratory depression, oliguria-related accumulation, hypotension, cardiac arrest; monitor reflexes, RR ≥16, urine ≥30 mL/h", "marks": 2}, {"point": "Treatment of toxicity: stop MgSO4, calcium gluconate 10% 10 mL (1 g) IV slowly over 10 minutes, oxygen/ ventilatory support", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2021-case1', 12, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C1Q12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q12' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q12';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q12';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
A 40-year-old male visited the OPD of a hospital with productive cough for a duration of 20 days. He had loss of weight and mild fever. There was no improvement of his symptoms with antibiotics. On examination, he was pale, BP 120/72 mmHg, crepitations present on the left side chest. He was a smoker for more than 10 years.

1. Write two differential diagnoses for the above patient? (6 marks)', '1. Pulmonary tuberculosis: productive cough for 20 days (more than two weeks), weight loss, low-grade fever, pallor and no improvement with ordinary antibiotics are typical of TB, the commonest cause of this picture in Bhutan.
2. Carcinoma of the lung (bronchogenic carcinoma): a 40-year-old man who has smoked for more than 10 years, with weight loss and persistent localised crepitations on the left side (possibly post-obstructive pneumonia) that do not resolve with antibiotics.
Other differentials: unresolved pneumonia or lung abscess, bronchiectasis, and chronic obstructive pulmonary disease with infection. Investigations (sputum for AFB and Xpert MTB/RIF, chest X-ray, and CT/ bronchoscopy if needed) separate them.', null, '[{"point": "Pulmonary tuberculosis - cough >2 weeks, weight loss, fever, no response to antibiotics, pallor", "marks": 3}, {"point": "Carcinoma of the lung (bronchogenic carcinoma) - smoker >10 years, 40 years, weight loss, unresolved left-sided signs (others accepted: unresolved pneumonia/ lung abscess, bronchiectasis, COPD exacerbation)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2021-case2', 1, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
A 40-year-old male visited the OPD of a hospital with productive cough for a duration of 20 days. He had loss of weight and mild fever. There was no improvement of his symptoms with antibiotics. On examination, he was pale, BP 120/72 mmHg, crepitations present on the left side chest. He was a smoker for more than 10 years.

2. What is presumptive TB? (6 marks)', 'Presumptive TB (the WHO 2013 term replacing ''TB suspect'') refers to a patient who presents with symptoms or signs suggestive of TB. For pulmonary TB the main symptom is a cough of two weeks or more (cough of any duration in people living with HIV), often with fever, night sweats, weight loss, loss of appetite, haemoptysis, chest pain or breathlessness; in children - persistent cough, fever and failure to thrive. Presumptive extrapulmonary TB depends on the site (e.g. chronic lymph node swelling, signs of meningitis). Every person with presumptive TB must be evaluated: sputum examined by a WHO-recommended rapid molecular test (Xpert MTB/RIF) or smear microscopy, and chest X-ray, with further tests as needed. Contacts of TB patients and high-risk groups (people with HIV, diabetes, malnutrition, prisoners) should be actively screened.', null, '[{"point": "Definition (WHO): a patient who presents with symptoms or signs suggestive of TB (formerly ''TB suspect'')", "marks": 2}, {"point": "Symptoms/ signs: cough of 2 weeks or more (any duration in PLHIV), fever, night sweats, weight loss, haemoptysis, chest pain, loss of appetite; in children - persistent cough, fever, failure to thrive", "marks": 2}, {"point": "Action: must be evaluated - sputum for rapid molecular test (Xpert MTB/RIF) or smear, chest X-ray; contacts and high-risk groups (PLHIV, diabetics, prisoners) screened", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2021-case2', 2, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
A 40-year-old male visited the OPD of a hospital with productive cough for a duration of 20 days. He had loss of weight and mild fever. There was no improvement of his symptoms with antibiotics. On examination, he was pale, BP 120/72 mmHg, crepitations present on the left side chest. He was a smoker for more than 10 years.

3. Define bacteriologically confirmed TB case. (8 marks)', 'A bacteriologically confirmed TB case is one from whom a biological specimen is positive by smear microscopy, culture or a WHO-approved rapid diagnostic test such as Xpert MTB/RIF (WHO definitions, 2013). All such cases should be notified, whether or not treatment has begun. The specimen may be sputum (pulmonary TB) or a specimen from another site (CSF, pleural fluid, pus, lymph node aspirate, urine - extrapulmonary TB).
It is contrasted with a clinically diagnosed TB case: a patient who does not fulfil the criteria for bacteriological confirmation but has been diagnosed with active TB by a clinician who has decided to give a full course of treatment - for example on the basis of chest X-ray abnormalities, suggestive histology or extrapulmonary disease without laboratory confirmation. If a clinically diagnosed case is later found bacteriologically positive, it is reclassified as bacteriologically confirmed.
The distinction matters because bacteriologically confirmed pulmonary cases are the most infectious, need follow-up sputum examinations, should have rifampicin resistance tested (Xpert), and only they can have the treatment outcome ''cured''.', null, '[{"point": "Definition: a patient from whom a biological specimen is positive by smear microscopy, culture or a WHO-approved rapid diagnostic test (e.g. Xpert MTB/RIF)", "marks": 3}, {"point": "All such cases are notified whether or not treatment has started; applies to pulmonary and extrapulmonary specimens (e.g. sputum, CSF, pus, lymph node aspirate)", "marks": 2}, {"point": "Contrast with clinically diagnosed TB: not bacteriologically confirmed but diagnosed by a clinician (X-ray, histology, clinical features) and given a full course of treatment; reclassified if later confirmed", "marks": 2}, {"point": "Importance: infectiousness, monitoring (follow-up smears), drug resistance testing (rifampicin resistance), outcome definitions (cured)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2021-case2', 3, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
A 40-year-old male visited the OPD of a hospital with productive cough for a duration of 20 days. He had loss of weight and mild fever. There was no improvement of his symptoms with antibiotics. On examination, he was pale, BP 120/72 mmHg, crepitations present on the left side chest. He was a smoker for more than 10 years.

4. Write three characteristics of CSF TB meningitis. (6 marks)', '1. Appearance and pressure: raised opening pressure; the fluid is clear or slightly turbid and forms a fine ''cobweb'' clot (pellicle) on standing.
2. Cells: a moderate rise in white cells, usually 50-500 per mm3, mainly lymphocytes (neutrophils may predominate very early).
3. Biochemistry: markedly raised protein (usually 1-5 g/L, higher with spinal block) and low glucose (less than 50% of the simultaneous blood glucose); chloride is often low.
Microbiology: acid-fast bacilli on Ziehl-Neelsen stain (low yield), positive Xpert MTB/RIF (Ultra) and culture for Mycobacterium tuberculosis; adenosine deaminase (ADA) is raised.', null, '[{"point": "Appearance and pressure: raised opening pressure; clear or slightly turbid, cobweb clot on standing", "marks": 1.5}, {"point": "Cells: moderately raised, about 50-500/mm3, mainly lymphocytes (neutrophils early)", "marks": 1.5}, {"point": "Biochemistry: high protein (1-5 g/L), low glucose (<50% of blood glucose), low chloride", "marks": 1.5}, {"point": "Microbiology: AFB on Ziehl-Neelsen smear (low yield), Xpert MTB/RIF (Ultra), culture positive; raised ADA", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2021-case2', 4, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
A 40-year-old male visited the OPD of a hospital with productive cough for a duration of 20 days. He had loss of weight and mild fever. There was no improvement of his symptoms with antibiotics. On examination, he was pale, BP 120/72 mmHg, crepitations present on the left side chest. He was a smoker for more than 10 years.

5. Define Multi drug resistant TB? (6 marks)', 'Multidrug-resistant TB (MDR-TB) is TB caused by Mycobacterium tuberculosis that is resistant to at least isoniazid and rifampicin, the two most powerful first-line anti-TB drugs.
Related definitions: rifampicin-resistant TB (RR-TB) - resistance to rifampicin detected, with or without other resistance; it is treated as MDR-TB. Pre-extensively drug-resistant TB (pre-XDR-TB) - MDR/RR-TB also resistant to any fluoroquinolone. Extensively drug-resistant TB (XDR-TB, WHO 2021) - MDR/RR-TB resistant to a fluoroquinolone and to at least one of bedaquiline or linezolid.
MDR-TB arises from incomplete or irregular treatment, wrong regimens or poor-quality drugs (acquired resistance), or by transmission from a person with MDR-TB (primary resistance). It is detected by Xpert MTB/RIF (rifampicin resistance), line probe assay and culture-based drug susceptibility testing, and treated with second-line regimens (e.g. the six-month BPaLM regimen or longer regimens) under the national programme with close monitoring.', null, '[{"point": "MDR-TB: TB caused by M. tuberculosis resistant to at least isoniazid and rifampicin (the two most powerful first-line drugs)", "marks": 3}, {"point": "Related terms: RR-TB (rifampicin resistant, treated as MDR), pre-XDR (MDR/RR plus a fluoroquinolone), XDR-TB (plus bedaquiline and/or linezolid - WHO 2021)", "marks": 1.5}, {"point": "Causes and diagnosis/ treatment: inadequate/ irregular treatment, primary transmission; diagnosed by Xpert MTB/RIF, line probe assay, culture DST; treated with second-line regimens (e.g. BPaLM/ longer regimens)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2021-case2', 5, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
A 40-year-old male visited the OPD of a hospital with productive cough for a duration of 20 days. He had loss of weight and mild fever. There was no improvement of his symptoms with antibiotics. On examination, he was pale, BP 120/72 mmHg, crepitations present on the left side chest. He was a smoker for more than 10 years.

6. In children, what are the four cardinal symptoms of TB? Describe them. (10 marks)', 'The four cardinal symptoms of TB in children (WHO and national guidance) are:
1. Persistent cough: a cough lasting more than two weeks that is not improving and has not responded to antibiotics or other treatment (e.g. for asthma).
2. Persistent fever: fever of more than 38 °C for more than two weeks, after common causes such as malaria, pneumonia or urinary infection have been excluded.
3. Weight loss or failure to thrive: documented weight loss, or failure to gain weight, with the child falling across centiles on the growth chart, especially if not responding to nutritional rehabilitation (or deworming and feeding).
4. Fatigue or reduced playfulness: the child becomes tired, lethargic and less active, and does not play as before.
A child with these symptoms, especially with a history of contact with an adult with TB, should be evaluated for TB (clinical examination, chest X-ray, sputum or gastric aspirate/ stool Xpert, tuberculin skin test, and HIV testing).', null, '[{"point": "Persistent cough: cough for more than 2 weeks that is not improving (not responding to antibiotics/ bronchodilators)", "marks": 2.5}, {"point": "Persistent fever: fever (>38 °C) for more than 2 weeks after common causes (malaria, pneumonia) excluded", "marks": 2.5}, {"point": "Weight loss/ failure to thrive: documented weight loss or failure to gain weight, falling across growth chart centiles, not responding to nutritional rehabilitation", "marks": 2.5}, {"point": "Fatigue/ reduced playfulness: less active, lethargic, tired, not playing as before", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2021-case2', 6, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C2Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
A 40-year-old male visited the OPD of a hospital with productive cough for a duration of 20 days. He had loss of weight and mild fever. There was no improvement of his symptoms with antibiotics. On examination, he was pale, BP 120/72 mmHg, crepitations present on the left side chest. He was a smoker for more than 10 years.

7. What are the features of TB lymphadenitis in children? (8 marks)', 'Tuberculous lymphadenitis (scrofula) is the commonest extrapulmonary TB in children.
Site and onset: usually the cervical nodes (anterior or posterior triangle), less often axillary or other groups; unilateral or bilateral; slow, painless enlargement over more than four weeks, typically to more than 2 cm, not responding to antibiotics.
Clinical stages: (1) enlarged, firm, discrete mobile nodes; (2) periadenitis - nodes matted together and fixed; (3) central caseation and softening - a fluctuant ''cold abscess'' (not hot or very tender); (4) collar-stud abscess when pus breaks through the deep fascia; (5) skin breakdown with chronic discharging sinuses and scarring (scrofuloderma).
Systemic features: may have low-grade fever, weight loss, poor appetite and night sweats, a history of contact with an adult with TB, and coexisting pulmonary TB.
Diagnosis: fine-needle aspiration (caseous material, acid-fast bacilli, Xpert MTB/RIF, granulomas with Langhans giant cells on cytology) or excision biopsy; positive tuberculin skin test; chest X-ray for lung disease. Treatment is with the standard anti-TB regimen.', null, '[{"point": "Site/ onset: most often cervical (anterior/ posterior triangle) nodes, unilateral or bilateral; slow, painless enlargement over weeks (>4 weeks), nodes >2 cm", "marks": 2}, {"point": "Stages/ examination: firm, discrete then matted (periadenitis), non-tender; caseation and softening - fluctuant cold abscess; skin involvement - discharging sinus (scrofuloderma)", "marks": 3}, {"point": "Systemic: may have fever, weight loss, night sweats; contact history; may coexist with pulmonary TB", "marks": 1.5}, {"point": "Diagnosis: fine-needle aspiration - caseous material, AFB/ Xpert, granulomas on cytology/ biopsy; tuberculin test positive; chest X-ray", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2021-case2', 7, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C2Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Cadaveric spasm differs from rigor mortis in that it', null, 'Cadaveric spasm (instantaneous rigor) occurs at the moment of death in muscles active at that time, with no primary flaccidity; it cannot be produced after death.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'begins at the moment of death, without a stage of primary relaxation', true, 1), ('B', 'can be produced after death by exposure to cold', false, 2), ('C', 'develops 2-6 hours after death in all muscles', false, 3), ('D', 'always starts in the small muscles of the eyelids', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Beck''s triad of cardiac tamponade consists of', null, 'Fluid in the pericardium prevents the heart filling: low BP, distended neck veins (raised JVP) and quiet heart sounds.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Chest pain, ST elevation and raised troponin', false, 1), ('B', 'Hypertension, bradycardia and irregular breathing', false, 2), ('C', 'Hypotension, raised jugular venous pressure and muffled heart sounds', true, 3), ('D', 'Hypotension, tachycardia and absent breath sounds on one side', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which spirometry finding best supports a diagnosis of bronchial asthma?', null, 'Asthma is shown by variable, reversible airflow obstruction (GINA: FEV1 rise >12% and >200 mL after bronchodilator). Fixed obstruction suggests COPD; low FVC with normal ratio suggests restriction.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Tidal volume below 500 mL', false, 1), ('B', 'Reduced FVC with a normal or high FEV1/FVC ratio', false, 2), ('C', 'FEV1/FVC below 0.7 that does not change after a bronchodilator', false, 3), ('D', 'An increase in FEV1 of more than 12% and 200 mL after an inhaled bronchodilator', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The most common cause of acute upper gastrointestinal bleeding is', null, 'Peptic (gastric and duodenal) ulcers, often linked to NSAIDs and H. pylori, cause about half of upper GI bleeds.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mallory-Weiss tear', false, 1), ('B', 'Peptic ulcer disease', true, 2), ('C', 'Gastric carcinoma', false, 3), ('D', 'Oesophageal varices', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In alcoholic hepatitis, the ratio of AST to ALT is typically', null, 'In alcoholic liver disease AST is usually raised more than ALT, with an AST:ALT ratio of 2 or more (AST rarely above 300 U/L).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Less than 1', false, 1), ('B', 'About 1', false, 2), ('C', 'More than 2', true, 3), ('D', 'More than 10', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An acute haemolytic transfusion reaction is most often caused by', null, 'Acute intravascular haemolysis is usually due to ABO incompatibility after a sampling, labelling or bedside identification error.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ABO-incompatible blood given because of a clerical or patient identification error', true, 1), ('B', 'Antibodies to donor IgA in an IgA-deficient patient', false, 2), ('C', 'Bacterial contamination of platelet units', false, 3), ('D', 'Transfusing blood too fast in a patient with heart failure', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Neostigmine (given with atropine) is a useful addition to antivenom for neurotoxic envenoming by the', null, 'Cobra venom has postsynaptic neurotoxins that block acetylcholine receptors, so an anticholinesterase can improve the paralysis; vipers mainly cause bleeding and local damage.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Green pit viper', false, 1), ('B', 'Cobra', true, 2), ('C', 'Saw-scaled viper', false, 3), ('D', 'Russell''s viper', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The activated partial thromboplastin time (aPTT) is used to monitor treatment with', null, 'aPTT tests the intrinsic and common pathways and monitors unfractionated heparin; warfarin is monitored by PT/INR.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'N8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Aspirin', false, 1), ('B', 'Warfarin', false, 2), ('C', 'Clopidogrel', false, 3), ('D', 'Unfractionated heparin', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which human papillomavirus (HPV) types cause about 70% of cervical cancers?', null, 'HPV 16 and 18 are the high-risk types behind about 70% of cervical cancers; types 6 and 11 cause genital warts.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'N9', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Types 31 and 33', false, 1), ('B', 'Types 16 and 18', true, 2), ('C', 'Types 1 and 2', false, 3), ('D', 'Types 6 and 11', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Secondary postpartum haemorrhage is abnormal bleeding from the genital tract occurring', null, 'Secondary PPH occurs from 24 hours after birth up to the end of the puerperium (6 weeks; some guidelines say 12 weeks), commonly from retained tissue or infection.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'N10', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Within 24 hours of delivery', false, 1), ('B', 'After 20 weeks of pregnancy but before delivery', false, 2), ('C', 'Before delivery of the placenta', false, 3), ('D', 'After 24 hours of delivery and within the puerperium', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is a recognised complication of pre-eclampsia?', null, 'Pre-eclampsia predisposes to abruption, eclampsia, HELLP, foetal growth restriction (not macrosomia) and oligohydramnios.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'N11', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Polyhydramnios', false, 1), ('B', 'Placental abruption', true, 2), ('C', 'Placenta praevia', false, 3), ('D', 'Foetal macrosomia', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ACE inhibitors such as enalapril are contraindicated in', null, 'In bilateral renal artery stenosis ACE inhibitors can cause acute kidney injury; they are indicated in heart failure, diabetic nephropathy and after MI (and are also contraindicated in pregnancy).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'N12', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Bilateral renal artery stenosis', true, 1), ('B', 'Heart failure', false, 2), ('C', 'Patients after myocardial infarction', false, 3), ('D', 'Diabetic nephropathy', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N12';
commit;

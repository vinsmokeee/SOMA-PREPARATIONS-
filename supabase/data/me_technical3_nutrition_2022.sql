-- ME Paper III (Technical, Nutrition and Dietetics): BCSE 2022, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'nutrition-and-dietetics', 'Nutrition and Dietetics' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'nutrition-dietetics') is null then raise exception 'unknown specialisation nutrition-dietetics'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Indicator of iron deficiency anaemia for pregnant women is:', null, 'WHO: anaemia in pregnancy is haemoglobin below 11 g/dL.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hemoglobin < 11g/100 ml', true, 1), ('B', 'Hemoglobin < 13g/100 ml', false, 2), ('C', 'Hemoglobin < 12g/100 ml', false, 3), ('D', 'Hemoglobin < 14g/100 ml', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Fatty acids with 4 to 6 carbon atoms, produced in the human colon are:', null, 'Colonic bacteria ferment fibre to short-chain fatty acids (acetate, propionate, butyrate).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Short-chain fatty acids', true, 1), ('B', 'Non-essential fatty acids', false, 2), ('C', 'Medium-chain fatty acids', false, 3), ('D', 'Long-chain fatty acids', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Thiamine deficiency causes:', null, 'Thiamine (B1) deficiency causes beriberi and Wernicke''s encephalopathy.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Arthritis', false, 1), ('B', 'Scurvy', false, 2), ('C', 'Wernicke’s Encephalopathy', true, 3), ('D', 'Night blindness', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The primary emphasis in the dietary management of gas production in the colon is to reduce the intake of carbohydrates like:', null, 'Legumes and fermentable starches/ oligosaccharides are fermented in the colon, producing gas.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Wheat', false, 1), ('B', 'Legumes and fermentable starches', true, 2), ('C', 'Rice', false, 3), ('D', 'Yoghurt', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '__________ refers to the growth of malignant tissue that spreads to surrounding tissues or organs.', null, 'Metastasis is the spread of malignant tissue to other tissues or organs.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Neutropenia', false, 1), ('B', 'Metastasis', true, 2), ('C', 'Neoplasm', false, 3), ('D', 'Cachexia', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A cluster of metabolic disorders, including type 2 diabetes mellitus, hypertension, and dyslipidemia, that is characterized by insulin resistance is:', null, 'Metabolic syndrome clusters insulin resistance, central obesity, hypertension, dyslipidaemia and hyperglycaemia.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Diploid syndrome', false, 1), ('B', 'Babinski syndrome', false, 2), ('C', 'Caplan’s syndrome', false, 3), ('D', 'Metabolic syndrome', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A malabsorption syndrome resulting from major resections of the small bowel; characterized by diarrhea, steatorrhea, and malnutrition is:', null, 'Short bowel syndrome follows major small-bowel resection.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Sprue', false, 1), ('B', 'Crohn’s disease', false, 2), ('C', 'Diverticulitis', false, 3), ('D', 'Short bowel syndrome', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The complex of symptoms that involve weight loss and lessening of the body’s fat and muscle stores that accompany advanced cancer is:', null, 'Cancer cachexia is loss of fat and muscle with advanced cancer.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hypogeusia', false, 1), ('B', 'Dysgeusia', false, 2), ('C', 'Cachexia', true, 3), ('D', 'Ageusia', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Gathering and evaluating a patient’s medical, nutritional, physical examination, laboratory data, and medication history is:', null, 'Nutrition assessment collects and interprets medical, dietary, physical, laboratory and medication data.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Nutrition intervention', false, 1), ('B', 'Nutritional assessment', true, 2), ('C', 'Nutrition diagnosis', false, 3), ('D', 'Nutrition screening', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The process of adding hydrogen across the unsaturated fatty acid double bond of oil to increase saturation is:', null, 'Hydrogenation adds hydrogen to double bonds, making oils more saturated.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Transamination', false, 1), ('B', 'Deamination', false, 2), ('C', 'Emulsification', false, 3), ('D', 'Hydrogenation', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The android obesity is most commonly found in:', null, 'Android (apple-shaped, central) obesity is typical of men.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Female', false, 1), ('B', 'Children', false, 2), ('C', 'Male', true, 3), ('D', 'Elderly', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following is the symptom of goiters disease?', null, 'Goitre is an enlarged thyroid, seen as a swelling in the neck.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Very short', false, 1), ('B', 'Swelling in the neck', true, 2), ('C', 'Swelling in both hands', false, 3), ('D', 'Extremely Tall', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Example of non-communicable disease is:', null, 'Cancer is a non-communicable disease.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Diarrhea', false, 1), ('B', 'Tuberculosis', false, 2), ('C', 'Cancer', true, 3), ('D', 'Enteritis', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An abnormal accumulation of fluid in the intercellular tissue spaces or body cavities is known as:', null, 'Oedema is abnormal fluid accumulation in tissue spaces or body cavities.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Intoxication', false, 1), ('B', 'Edema', true, 2), ('C', 'Acidosis', false, 3), ('D', 'Alkalosis', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A complication caused by both enteral and parenteral feeding is:', null, 'Refeeding syndrome can occur with oral, enteral or parenteral feeding of a malnourished patient.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Thrombophlebitis', false, 1), ('B', 'Tube obstruction', false, 2), ('C', 'Refeeding syndrome', true, 3), ('D', 'Aspiration', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Provision of nutrients into the gastrointestinal tract through a tube or catheter when oral intake is inadequate:', null, 'Enteral nutrition delivers nutrients into the GI tract by tube.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Nasal feeding', false, 1), ('B', 'Transitional nutrition', false, 2), ('C', 'Enteral nutrition', true, 3), ('D', 'Parenteral nutrition', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Pregnancy-induced hypertension with proteinuria developing after the 20th week of gestation is:', null, 'Pre-eclampsia: new hypertension with proteinuria after 20 weeks of gestation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Preeclampsia', true, 1), ('B', 'Hyperemesis gravidarum', false, 2), ('C', 'Gestational diabetes', false, 3), ('D', 'Ptyalism', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Bitots Spot is a deficiency symptom caused by:', null, 'Bitot''s spots are a sign of vitamin A deficiency (xerophthalmia).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Vitamin A', true, 1), ('B', 'Vitamin E', false, 2), ('C', 'Vitamin K', false, 3), ('D', 'Vitamin D', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following hormones controls a hyperglycemic state?', null, 'Insulin lowers blood glucose; cortisol, glucagon and adrenaline raise it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Glucagon', false, 1), ('B', 'Cortisol', false, 2), ('C', 'Epinephrine', false, 3), ('D', 'Insulin', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A diet high in Saturated Fat can be linked to which of the following?', null, 'High saturated fat raises LDL cholesterol and cardiovascular disease risk.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Cholera', false, 1), ('B', 'Kidney Failure', false, 2), ('C', 'Anorexia', false, 3), ('D', 'Cardiovascular disease', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Angular stomatitis and glossitis are characteristic symptoms of deficiency of:', null, 'Angular stomatitis, cheilosis and glossitis are classic signs of riboflavin (B2) deficiency.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Niacin', false, 1), ('B', 'Riboflavin', true, 2), ('C', 'Folic acid', false, 3), ('D', 'Thiamin', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Parenteral Nutrition involves provision of nutritional support through:', null, 'Parenteral nutrition is given intravenously.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Veins', true, 1), ('B', 'Mouth', false, 2), ('C', 'Nose', false, 3), ('D', 'Gastro Intestinal tract', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Cut off for severe acute malnutrition in children (6-60 months) as recommended by WHO (2009) are:', null, 'WHO 2009: severe acute malnutrition = weight-for-height below -3 SD or MUAC below 115 mm (or bilateral oedema).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Weight for height<-3SD and MUAC <115mm', true, 1), ('B', 'Weight for height <-2SD and MUAC <115mm', false, 2), ('C', 'Weight for height<-3SD and MUAC <110mm', false, 3), ('D', 'Weight for height between –3SD and -2SD and MUAC <110mm', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '1 Kcal is equivalent to:', null, '1 kcal = 4.184 kJ.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '4184 KJ', false, 1), ('B', '4.184 MJ', false, 2), ('C', '4.184 KJ', true, 3), ('D', '4.4184 MJ', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The RDA of a nutrient is usually set at what level above the estimated average requirement?', null, 'RDA = EAR + 2 SD, covering 97-98% of healthy people.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2 SD', true, 1), ('B', 'Between 2 SD and 3 SD', false, 2), ('C', 'Between 1 SD and 2 SD', false, 3), ('D', '1 SD', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'B12 deficiency can result in:', null, 'Vitamin B12 deficiency (lack of intrinsic factor) causes pernicious (megaloblastic) anaemia.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Night blindness', false, 1), ('B', 'Pernicious anemia', true, 2), ('C', 'Beri Beri', false, 3), ('D', 'Neural Tube defects', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 2. Many Bhutanese today believe that juice is a healthy drink. The nutrition information panel for 1000 mL of fresh fruit juice (one serving) is:
Energy: 1440 kcal
Protein: 10 g
Total fat: 0.9 g (saturated fat 0.2 g)
Total carbohydrate: 300 g (sugars 70 g)
Sodium: 19 mg

a) Carbohydrates provide 4 kcal of energy per gram. Calculate the proportion (%) of the total energy of one serving of juice that comes from carbohydrates. Show your calculations and round your answer to the nearest whole number. (3 marks)', 'Energy from carbohydrate = 300 g x 4 kcal/g = 1200 kcal. Proportion of total energy = (1200 ÷ 1440) x 100 = 83.3%, which rounds to 83%. So most of the juice''s energy comes from carbohydrate (sugar), which is why juice is not as healthy as people think - whole fruit is better.', null, '[{"point": "Energy from carbohydrate = 300 g x 4 kcal/g = 1200 kcal", "marks": 1.5}, {"point": "Proportion = 1200/1440 x 100 = 83.3% ≈ 83%", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2022-part2', 1, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 2. Many Bhutanese today believe that juice is a healthy drink. The nutrition information panel for 1000 mL of fresh fruit juice (one serving) is:
Energy: 1440 kcal
Protein: 10 g
Total fat: 0.9 g (saturated fat 0.2 g)
Total carbohydrate: 300 g (sugars 70 g)
Sodium: 19 mg

b) Calculate the total calories provided by protein and the proportion (%) it contributes to the total energy. Show your calculations and round your answer to the nearest whole number. (2 marks)
(i) Calories from protein = ? kcal (1 mark)
(ii) Proportion = ? % (1 mark)', '(i) Calories from protein = 10 g x 4 kcal/g = 40 kcal.
(ii) Proportion = (40 ÷ 1440) x 100 = 2.78%, which rounds to 3% of the total energy - juice is a very poor source of protein.', null, '[{"point": "(i) Protein energy = 10 g x 4 kcal/g = 40 kcal", "marks": 1}, {"point": "(ii) Proportion = 40/1440 x 100 = 2.8% ≈ 3%", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2022-part2', 2, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 3. Explain vitamin D. (5 marks)', 'Vitamin D is a fat-soluble vitamin that acts like a hormone. Sources: vitamin D3 (cholecalciferol) is made in the skin when it is exposed to ultraviolet-B sunlight and is found in fish liver oils, oily fish, egg yolk, liver and fortified milk; vitamin D2 (ergocalciferol) comes from plants and UV-exposed mushrooms. Metabolism: it is converted in the liver to 25-hydroxyvitamin D (the form measured to assess status) and in the kidney to the active form 1,25-dihydroxyvitamin D (calcitriol), under the control of parathyroid hormone. Functions: increases absorption of calcium and phosphate from the gut, helps mineralise bones and teeth, maintains blood calcium levels (with PTH), and supports muscle function, immunity and cell growth. Deficiency causes rickets in children (bowed legs, delayed growth), osteomalacia in adults (bone pain, weakness) and contributes to osteoporosis and fractures; at-risk groups are breastfed infants, elderly people, people with dark skin or little sun exposure, and those with fat malabsorption or kidney/liver disease. Requirement: about 400 IU (10 µg) a day for infants and 600 IU (15 µg) for most adults (800 IU over 70). Excess from supplements is toxic - hypercalcaemia, nausea, kidney stones and calcification of soft tissues.', null, '[{"point": "Nature and sources: fat-soluble; D3 (cholecalciferol) made in skin by UVB sunlight and from fish liver oils, oily fish, egg yolk, fortified foods; D2 (ergocalciferol) from plants/ mushrooms", "marks": 1}, {"point": "Metabolism: hydroxylated in the liver to 25-hydroxyvitamin D (status marker), then in the kidney to active 1,25-dihydroxyvitamin D (calcitriol), regulated by PTH", "marks": 1}, {"point": "Functions: increases intestinal calcium and phosphate absorption, bone mineralisation, calcium homeostasis; muscle, immune and cell functions", "marks": 1.5}, {"point": "Deficiency: rickets (children), osteomalacia (adults), osteoporosis/ fractures, hypocalcaemia/ tetany; risk groups (little sun, dark skin, elderly, breastfed infants, covering clothing)", "marks": 1}, {"point": "Requirement and toxicity: about 400-600 IU (10-15 µg)/day (800 IU elderly); excess causes hypercalcaemia, kidney stones, calcification", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2022-part2', 3, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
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
  values ('ME', 'short_answer', 'Part II, question 4. What are the functions of protein? (5 marks)', '1. Growth, maintenance and repair: protein builds and replaces body tissues - muscle, skin, organs, bone matrix - and structural proteins such as collagen, keratin, actin and myosin give strength and allow movement. 2. Enzymes and hormones: all enzymes (e.g. digestive enzymes) and many hormones (insulin, glucagon, growth hormone) are proteins that control body reactions. 3. Immunity and clotting: antibodies (immunoglobulins) fight infection; fibrinogen and other clotting factors stop bleeding. 4. Transport, storage and balance: haemoglobin carries oxygen, albumin, transferrin and lipoproteins carry nutrients and drugs, ferritin stores iron; plasma proteins maintain fluid balance (oncotic pressure - low protein causes oedema) and act as acid-base buffers. 5. Energy: protein provides 4 kcal/g and can be used for energy and glucose (gluconeogenesis) when carbohydrate and fat intake is inadequate; amino acids also form neurotransmitters and other compounds.', null, '[{"point": "Growth, maintenance and repair of body tissues (muscle, skin, organs); structural proteins - collagen, keratin, actin/ myosin", "marks": 1}, {"point": "Enzymes and hormones (e.g. digestive enzymes, insulin, growth hormone)", "marks": 1}, {"point": "Immunity: antibodies (immunoglobulins); blood clotting (fibrinogen)", "marks": 1}, {"point": "Transport and storage (haemoglobin, albumin, transferrin, lipoproteins, ferritin); fluid balance (oncotic pressure) and acid-base buffering", "marks": 1}, {"point": "Energy source (4 kcal/g) when carbohydrate/ fat is insufficient; gluconeogenesis; neurotransmitters/ other compounds", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2022-part2', 4, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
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
  values ('ME', 'passage', 'Question 1: Nutrition assessment in a man with COPD
Tenzin is a 42-year-old man with severe chronic obstructive pulmonary disease (COPD). He has been referred to your clinic for a nutrition assessment. Tenzin looks pale and has very little energy. His health affects his day-to-day functions and he is very limited in what he is able to do. He has never seen a dietitian before.
Weight history: height 168 cm; current weight 49 kg; usual weight 62 kg. The weight loss has occurred gradually over the last 6 years. Tenzin has had 5 hospital admissions this year. To feel much better, Tenzin must reach a goal weight of 62 kg.
Diet history:
Breakfast: 1 slice of bread and 1 cup of tea.
Lunch: 1 small bowl of rice.
Dinner: ½ cup of soup, a small amount of rice with 2 eggs and ½ cup of vegetables (sometimes too tired to eat).
Snacks: rarely.

1. Calculate Tenzin''s BMI and explain the severity of his condition based on the cut-off categories. (3 marks)', 'BMI = weight (kg) / height (m)² = 49 / (1.68)² = 49 / 2.82 = 17.4 kg/m². By WHO cut-offs (underweight below 18.5; 17.0-18.4 mild, 16.0-16.9 moderate, below 16 severe thinness) he is underweight (grade 1 thinness). The severity is greater than the BMI alone suggests: he has lost 13 kg, 21% of his usual weight, and in COPD a BMI below about 21 kg/m² and weight loss are linked with muscle wasting, more exacerbations and admissions, and higher mortality - he is malnourished.', null, '[{"point": "BMI = 49 / 1.68² = 49 / 2.82 = 17.4 kg/m²", "marks": 1.5}, {"point": "Underweight (< 18.5; 17.0-18.4 = mild/ grade 1 thinness); with 21% loss of usual weight, low BMI in COPD (< 21) means malnutrition and poor prognosis", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2022-case1', 1, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 1: Nutrition assessment in a man with COPD
Tenzin is a 42-year-old man with severe chronic obstructive pulmonary disease (COPD). He has been referred to your clinic for a nutrition assessment. Tenzin looks pale and has very little energy. His health affects his day-to-day functions and he is very limited in what he is able to do. He has never seen a dietitian before.
Weight history: height 168 cm; current weight 49 kg; usual weight 62 kg. The weight loss has occurred gradually over the last 6 years. Tenzin has had 5 hospital admissions this year. To feel much better, Tenzin must reach a goal weight of 62 kg.
Diet history:
Breakfast: 1 slice of bread and 1 cup of tea.
Lunch: 1 small bowl of rice.
Dinner: ½ cup of soup, a small amount of rice with 2 eggs and ½ cup of vegetables (sometimes too tired to eat).
Snacks: rarely.

2. Provide a summary nutrition assessment for Tenzin, based on his weight and activity status, noting any assumptions made. (5 marks)', 'Weight status: current weight 49 kg is 79% of his usual 62 kg - a loss of 13 kg (21%) over 6 years - with BMI 17.4 kg/m²: chronic disease-related (COPD) malnutrition with likely loss of muscle mass; he looks pale (possible anaemia) and has little energy. Activity status: his daily activity is very limited (sedentary, activity factor about 1.2), but breathing in severe COPD costs extra energy and the five admissions this year (infections, steroids) raise needs further. Estimated needs for repletion: about 35-40 kcal/kg = 1,700-2,000 kcal/day (Harris-Benedict BMR about 1,300 kcal x activity 1.2 x stress 1.3 ≈ 2,000 kcal), protein 1.2-1.5 g/kg = 60-75 g/day, fluid about 1.5-2 L. Estimated intake (assumptions: the tea has milk and sugar, a ''small bowl'' of rice is about 1 cup cooked, soup is clear vegetable soup, no snacks, and some dinners are missed): bread 70 kcal + tea 60 kcal + rice at lunch about 200 kcal + dinner (soup 30, rice 150, 2 eggs 150, vegetables 25) ≈ 650-700 kcal and about 25 g protein - well under half his needs, with almost no fruit, dairy or extra protein. Nutrition diagnosis: inadequate energy and protein intake related to breathlessness, fatigue and poor appetite, as evidenced by intake of about 40% of needs, 21% weight loss and BMI 17.4. Further data needed: haemoglobin, albumin, electrolytes (refeeding risk), medications (steroids) and any swallowing or chewing problems.', null, '[{"point": "Weight status: 49 kg, 79% of usual weight, 13 kg (21%) loss, BMI 17.4 - chronic disease-related malnutrition; pale (possible anaemia), low energy", "marks": 1.5}, {"point": "Activity: very limited/ sedentary but high energy cost of breathing in COPD; needs: ~35-40 kcal/kg ≈ 1,700-2,000 kcal and protein 1.2-1.5 g/kg ≈ 60-75 g/day for repletion", "marks": 1.5}, {"point": "Intake estimate (stating assumptions: tea with milk and sugar, small bowl ≈ 1 cup rice): about 650-800 kcal and 25 g protein/day - < 50% of needs; low fruit, vegetables, dairy, protein", "marks": 1.5}, {"point": "Nutrition diagnosis/ PES: inadequate energy-protein intake related to dyspnoea and fatigue, as evidenced by intake and weight loss; refeeding risk; need for biochemistry (Hb, albumin)", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2022-case1', 2, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 1: Nutrition assessment in a man with COPD
Tenzin is a 42-year-old man with severe chronic obstructive pulmonary disease (COPD). He has been referred to your clinic for a nutrition assessment. Tenzin looks pale and has very little energy. His health affects his day-to-day functions and he is very limited in what he is able to do. He has never seen a dietitian before.
Weight history: height 168 cm; current weight 49 kg; usual weight 62 kg. The weight loss has occurred gradually over the last 6 years. Tenzin has had 5 hospital admissions this year. To feel much better, Tenzin must reach a goal weight of 62 kg.
Diet history:
Breakfast: 1 slice of bread and 1 cup of tea.
Lunch: 1 small bowl of rice.
Dinner: ½ cup of soup, a small amount of rice with 2 eggs and ½ cup of vegetables (sometimes too tired to eat).
Snacks: rarely.

3. Compare the diet history against the recommendations of the core food groups in the Food Guide Pyramid. Draw (or describe layer by layer) the food guide pyramid and indicate the adequacy of each core food group. (7 marks)', 'Food Guide Pyramid (from base to top): (1) base - bread, cereals, rice and pasta, 6-11 servings a day; (2) vegetables 3-5 servings and fruits 2-4 servings; (3) milk, yoghurt and cheese 2-3 servings and meat, poultry, fish, dry beans, eggs and nuts 2-3 servings; (4) top - fats, oils and sweets, use sparingly.
Comparison with Tenzin''s diet:
Grains: 1 slice of bread + 1 small bowl of rice + a small amount of rice ≈ 3-4 servings - inadequate (below 6).
Vegetables: ½ cup at dinner ≈ 1 serving, and missed when too tired - inadequate (below 3).
Fruits: none - inadequate (0 of 2-4).
Milk group: only milk in tea, if any - inadequate (below 2).
Meat, eggs and legumes: 2 eggs ≈ 1 serving - inadequate (below 2), so protein is low.
Fats, oils and sweets: very little (sugar in tea) - not excessive; in his case extra healthy fats are useful to raise energy.
Overall every core food group is below recommendations, explaining his low energy, protein, iron and micronutrient intake.', null, '[{"point": "Pyramid layers: base grains/ cereals (6-11 servings); vegetables (3-5) and fruits (2-4); milk/ dairy (2-3) and meat, eggs, legumes, nuts (2-3); top fats, oils, sweets (use sparingly)", "marks": 2}, {"point": "Grains: about 3-4 servings (1 bread, 2-3 rice) - inadequate", "marks": 1}, {"point": "Vegetables: ½ cup ≈ 1 serving, irregular - inadequate; fruits: none - inadequate", "marks": 1.5}, {"point": "Dairy: only a little milk in tea (if any) - inadequate", "marks": 1}, {"point": "Meat/ eggs/ legumes: 2 eggs ≈ 1 serving - inadequate; fats/ oils: very low - could add for energy", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 7,
    756, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2022-case1', 3, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 4.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 1: Nutrition assessment in a man with COPD
Tenzin is a 42-year-old man with severe chronic obstructive pulmonary disease (COPD). He has been referred to your clinic for a nutrition assessment. Tenzin looks pale and has very little energy. His health affects his day-to-day functions and he is very limited in what he is able to do. He has never seen a dietitian before.
Weight history: height 168 cm; current weight 49 kg; usual weight 62 kg. The weight loss has occurred gradually over the last 6 years. Tenzin has had 5 hospital admissions this year. To feel much better, Tenzin must reach a goal weight of 62 kg.
Diet history:
Breakfast: 1 slice of bread and 1 cup of tea.
Lunch: 1 small bowl of rice.
Dinner: ½ cup of soup, a small amount of rice with 2 eggs and ½ cup of vegetables (sometimes too tired to eat).
Snacks: rarely.

4. Identify and justify the optimal clinical goals and objectives of dietary management for Tenzin, in order of priority. Include quantifiable goals. (5 marks)', '1. Stop weight loss by meeting energy and protein needs (highest priority - ongoing loss worsens breathing muscles and immunity): increase intake step by step to about 1,800-2,000 kcal and 60-75 g protein a day within 2 weeks, using six small, energy- and protein-dense meals plus oral nutritional supplements; start gradually and check electrolytes because of refeeding risk. 2. Restore weight gradually: gain about 0.25 kg a week (1 kg a month), first reaching BMI 18.5 (about 52 kg) in 3-6 months, then working towards his goal of 62 kg over 12 months or more - realistic for someone with severe COPD. 3. Preserve and rebuild muscle mass and function: adequate protein spread through the day with light resistance exercise or pulmonary rehabilitation, aiming to improve handgrip strength and walking distance and reduce admissions (for example fewer than 2 next year). 4. Correct micronutrient deficiencies and support symptom control: treat anaemia (iron, folate, B12 as indicated), adequate calcium and vitamin D (osteoporosis risk with steroids), avoid large meals that cause bloating and breathlessness, rest before meals and use oxygen while eating if prescribed.', null, '[{"point": "1. Stop further weight loss and meet needs: within 2 weeks reach ~1,800-2,000 kcal and 60-75 g protein/day (increase gradually - refeeding risk)", "marks": 1.5}, {"point": "2. Gradual weight gain 0.5-1 kg/month (0.25 kg/week) towards 62 kg; first BMI ≥ 18.5 (≥ 52 kg) in about 3-6 months", "marks": 1.5}, {"point": "3. Preserve/ build muscle and improve strength and breathing function (with pulmonary rehabilitation/ exercise); fewer admissions", "marks": 1}, {"point": "4. Correct micronutrient deficits (anaemia, vitamin D/ calcium if on steroids) and make eating easier (small frequent energy-dense meals, eat when least breathless, oral supplements)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2022-case1', 4, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 1: Nutrition assessment in a man with COPD
Tenzin is a 42-year-old man with severe chronic obstructive pulmonary disease (COPD). He has been referred to your clinic for a nutrition assessment. Tenzin looks pale and has very little energy. His health affects his day-to-day functions and he is very limited in what he is able to do. He has never seen a dietitian before.
Weight history: height 168 cm; current weight 49 kg; usual weight 62 kg. The weight loss has occurred gradually over the last 6 years. Tenzin has had 5 hospital admissions this year. To feel much better, Tenzin must reach a goal weight of 62 kg.
Diet history:
Breakfast: 1 slice of bread and 1 cup of tea.
Lunch: 1 small bowl of rice.
Dinner: ½ cup of soup, a small amount of rice with 2 eggs and ½ cup of vegetables (sometimes too tired to eat).
Snacks: rarely.

5. Prepare a plan to evaluate the effectiveness of your intervention in terms of Anthropometry, Biochemistry, Clinical and Dietary (ABCD) measures. (5 marks)', 'Anthropometry: weigh every 1-2 weeks (same scale, same time) aiming for about 0.25 kg/week; recalculate BMI monthly; measure mid-upper arm circumference and triceps skinfold for muscle and fat stores; handgrip strength as a functional measure of muscle. Biochemistry: haemoglobin (pallor/ anaemia), serum albumin or prealbumin, electrolytes including phosphate, potassium and magnesium daily for the first few days of increased feeding (refeeding syndrome), and vitamin D, blood glucose and arterial gases as needed. Clinical: energy level, breathlessness during meals, appetite, bowel habits and tolerance of supplements, functional capacity (6-minute walk test, ability to do daily activities), number of chest infections and hospital admissions, and use of steroids. Dietary: 3-day food diary or 24-hour recall at each visit, calorie and protein counts compared with targets (1,800-2,000 kcal, 60-75 g protein), amount of supplement taken and food group servings. Review every 2-4 weeks, compare with the goals and adjust the plan.', null, '[{"point": "A: weight every 1-2 weeks (target 0.25 kg/week), BMI, MUAC/ triceps skinfold, handgrip strength", "marks": 1.5}, {"point": "B: Hb, albumin/ prealbumin, electrolytes (phosphate, K, Mg in first week - refeeding), vitamin D/ glucose as needed", "marks": 1}, {"point": "C: energy level, breathlessness, appetite, functional capacity (6-minute walk, daily activities), infections/ hospital admissions, GI tolerance", "marks": 1.5}, {"point": "D: food diary/ 24-h recall, calorie and protein counts vs targets, supplement intake; review monthly and adjust", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2022-case1', 5, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 2: Weight management for a mother with obesity
Pema is a 43-year-old mother who has gained 24 kg since the birth of her youngest child 5 years ago. She is 163 cm tall and weighs 82 kg, with a BMI of 30.9 kg/m². Her waist circumference is 37 inches. She eats very little during the day when she is busy with her work, but she has cravings for sweets late into the night. She has a family history of diabetes and is worried that she may get the disease. Her recent medical check-up showed mildly elevated blood pressure, but all her blood tests were normal, including blood glucose and cholesterol. She loves to cook for her family, none of whom are overweight. She has started walking early in the mornings in a renewed effort to lose weight and get back in shape.

1. Based on her health history and physical measurements, describe how you would determine the seriousness of Pema''s weight in relation to her health. (3 marks)', 'Use BMI, waist circumference and the presence of risk factors or disease. BMI 30.9 kg/m² is obesity class I by WHO (30-34.9) and obese by the Asian cut-off (27.5 or more). Her waist of 37 inches (about 94 cm) is above 80 cm (Asian/IDF cut-off for women) and above 88 cm (WHO), showing central (abdominal) obesity, which carries the greatest metabolic risk. Risk factors: mildly raised blood pressure, family history of diabetes, rapid gain of 24 kg in 5 years, and a pattern of night-time sweet eating; her blood glucose and cholesterol are still normal. So her weight carries a high risk of type 2 diabetes, hypertension and heart disease, but she has no established complications yet (for example Edmonton Obesity Staging stage 1) - an ideal time to intervene.', null, '[{"point": "BMI 30.9 = obese class I (WHO ≥ 30; obese by Asian cut-off ≥ 27.5)", "marks": 1}, {"point": "Waist 37 in ≈ 94 cm > 80 cm (Asian/ IDF women) and > 88 cm (WHO) - central obesity, high risk", "marks": 1}, {"point": "Comorbidities/ risk factors: mildly raised BP, family history of diabetes, 24 kg gain in 5 years, night eating; normal glucose/ lipids - high risk but no disease yet (e.g. Edmonton stage 1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2022-case2', 1, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 2: Weight management for a mother with obesity
Pema is a 43-year-old mother who has gained 24 kg since the birth of her youngest child 5 years ago. She is 163 cm tall and weighs 82 kg, with a BMI of 30.9 kg/m². Her waist circumference is 37 inches. She eats very little during the day when she is busy with her work, but she has cravings for sweets late into the night. She has a family history of diabetes and is worried that she may get the disease. Her recent medical check-up showed mildly elevated blood pressure, but all her blood tests were normal, including blood glucose and cholesterol. She loves to cook for her family, none of whom are overweight. She has started walking early in the mornings in a renewed effort to lose weight and get back in shape.

2. What would be a reasonable amount of weight for Pema to lose over the next three months? (2 marks)', 'A safe, sustainable rate is about 0.5 kg (up to 1 kg) per week, from an energy deficit of about 500 kcal/day. Over 3 months that is about 5-6 kg (no more than 12 kg). A first goal of 5-10% of her body weight (4-8 kg, i.e. down to about 74-78 kg) is reasonable, because even this amount lowers blood pressure and the risk of diabetes, and gradual loss is easier to maintain.', null, '[{"point": "About 0.5 kg/week → about 5-6 kg in 3 months (up to 1 kg/week ≈ 12 kg maximum); i.e. 5-10% of body weight (4-8 kg) as the first goal; justified by health benefits and sustainability", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2022-case2', 2, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 2: Weight management for a mother with obesity
Pema is a 43-year-old mother who has gained 24 kg since the birth of her youngest child 5 years ago. She is 163 cm tall and weighs 82 kg, with a BMI of 30.9 kg/m². Her waist circumference is 37 inches. She eats very little during the day when she is busy with her work, but she has cravings for sweets late into the night. She has a family history of diabetes and is worried that she may get the disease. Her recent medical check-up showed mildly elevated blood pressure, but all her blood tests were normal, including blood glucose and cholesterol. She loves to cook for her family, none of whom are overweight. She has started walking early in the mornings in a renewed effort to lose weight and get back in shape.

3. What meal timing strategies could help Pema''s night-time food cravings? (5 marks)', 'Her cravings come mainly from eating too little during the day. Strategies: eat breakfast within 1-2 hours of waking and never skip lunch, even when busy - pack a lunch box; spread food over three meals and one or two planned snacks so there are no gaps longer than 4-5 hours, taking more of the day''s calories earlier; include protein and fibre at each meal (eggs, dal, beans, curd, vegetables, red rice) to keep her full; have a planned healthy afternoon snack (fruit with curd, roasted soybeans or nuts, a boiled egg) so she is not over-hungry at dinner; eat dinner at a regular, reasonable time with family, then ''close the kitchen'' and brush her teeth; if she wants something sweet, plan a small portion (a piece of fruit or a small dessert) after dinner rather than unplanned snacking; keep sweets out of the house; drink water or herbal tea in the evening; and get enough sleep and manage stress, since tiredness increases cravings.', null, '[{"point": "Eat a regular breakfast and do not skip lunch - spread intake through the day (3 meals + 1-2 planned snacks, no gaps > 4-5 h)", "marks": 1.5}, {"point": "Planned healthy mid-afternoon/ evening snack (protein + fibre, e.g. fruit with curd, roasted nuts, boiled egg)", "marks": 1}, {"point": "Protein and fibre at each meal for satiety; eat dinner at a regular time, not too late; one small planned dessert portion if needed", "marks": 1}, {"point": "Stop eating after a set time (close the kitchen, brush teeth), keep sweets out of the house, adequate sleep, manage stress/ boredom, drink water/ herbal tea", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2022-case2', 3, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 2: Weight management for a mother with obesity
Pema is a 43-year-old mother who has gained 24 kg since the birth of her youngest child 5 years ago. She is 163 cm tall and weighs 82 kg, with a BMI of 30.9 kg/m². Her waist circumference is 37 inches. She eats very little during the day when she is busy with her work, but she has cravings for sweets late into the night. She has a family history of diabetes and is worried that she may get the disease. Her recent medical check-up showed mildly elevated blood pressure, but all her blood tests were normal, including blood glucose and cholesterol. She loves to cook for her family, none of whom are overweight. She has started walking early in the mornings in a renewed effort to lose weight and get back in shape.

4. What are some advantages of Pema keeping a record of her food and exercise? What other habits besides food intake and physical activity may be useful for Pema to record? (3 marks)', 'Advantages: self-monitoring makes her aware of what, when and how much she actually eats and drinks (including hidden calories such as sweets, sugary tea and tasting while cooking); it reveals patterns and triggers such as skipping meals followed by night-time cravings; it increases accountability and motivation, lets her see progress in activity, and gives the dietitian accurate information to tailor advice - people who keep records lose more weight. Other habits worth recording: the time and place of eating and who she eats with; hunger and fullness ratings; mood, stress, boredom or tiredness when eating; sleep duration and quality; drinks (water, tea with sugar, alcohol); weekly weight and waist circumference; screen time; and any medicines or menstrual cycle changes that affect appetite.', null, '[{"point": "Advantages: awareness of what/ when/ how much she eats (hidden calories, sweets), identifies patterns and triggers (night cravings), accountability/ motivation, tracks progress, gives the dietitian data to tailor advice", "marks": 1.5}, {"point": "Other habits: time and place of eating, hunger/ fullness level, mood/ stress/ emotions, sleep duration and quality, drinks (water, sugary tea, alcohol), weekly weight/ waist, screen time, menstrual cycle/ medicines", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2022-case2', 4, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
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
  values ('ME', 'passage', 'Question 2: Weight management for a mother with obesity
Pema is a 43-year-old mother who has gained 24 kg since the birth of her youngest child 5 years ago. She is 163 cm tall and weighs 82 kg, with a BMI of 30.9 kg/m². Her waist circumference is 37 inches. She eats very little during the day when she is busy with her work, but she has cravings for sweets late into the night. She has a family history of diabetes and is worried that she may get the disease. Her recent medical check-up showed mildly elevated blood pressure, but all her blood tests were normal, including blood glucose and cholesterol. She loves to cook for her family, none of whom are overweight. She has started walking early in the mornings in a renewed effort to lose weight and get back in shape.

5. Why might strength training be an important addition to Pema''s exercise regimen? (5 marks)', 'Walking alone burns calories, but strength (resistance) training adds benefits: (1) it preserves and builds lean muscle while she is in an energy deficit, so more of the weight lost is fat and her resting metabolic rate does not fall as much, which helps prevent weight regain; (2) muscle is the main site of glucose uptake, so resistance training improves insulin sensitivity and blood glucose control - important given her family history of diabetes - and it helps lower blood pressure; (3) at 43 and approaching menopause, it strengthens bones (preventing osteoporosis), improves posture and joint support and reduces injuries; (4) it improves body shape and waist circumference even when weight changes slowly, and improves mood, energy and confidence, which help her keep going. Guidelines recommend muscle-strengthening activities for all major muscle groups on 2 or more days a week (body-weight exercises, resistance bands, carrying loads), in addition to 150-300 minutes of moderate aerobic activity such as her walking.', null, '[{"point": "Preserves/ builds lean muscle during weight loss, so resting metabolic rate is maintained (more fat lost, less muscle)", "marks": 1.5}, {"point": "Improves insulin sensitivity and glucose uptake by muscle - helps prevent type 2 diabetes (family history); helps lower BP", "marks": 1.5}, {"point": "Bone density (approaching menopause), strength, posture, joint support and fewer injuries; better body composition/ waist", "marks": 1}, {"point": "Mood, confidence and adherence; recommended 2-3 sessions/week of major muscle groups alongside walking", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2022-case2', 5, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 2: Weight management for a mother with obesity
Pema is a 43-year-old mother who has gained 24 kg since the birth of her youngest child 5 years ago. She is 163 cm tall and weighs 82 kg, with a BMI of 30.9 kg/m². Her waist circumference is 37 inches. She eats very little during the day when she is busy with her work, but she has cravings for sweets late into the night. She has a family history of diabetes and is worried that she may get the disease. Her recent medical check-up showed mildly elevated blood pressure, but all her blood tests were normal, including blood glucose and cholesterol. She loves to cook for her family, none of whom are overweight. She has started walking early in the mornings in a renewed effort to lose weight and get back in shape.

6. Prepare a 1500 kcal meal plan for Pema with a ratio of 50% carbohydrate : 30% fat : 20% protein. (7 marks)', 'Calculations: carbohydrate 50% of 1500 = 750 kcal ÷ 4 kcal/g = about 188 g; fat 30% = 450 kcal ÷ 9 kcal/g = 50 g; protein 20% = 300 kcal ÷ 4 kcal/g = 75 g.
Sample one-day plan (approximate):
Breakfast (7.30 am): 2 slices whole-wheat bread or 1 cup cooked oats/ buckwheat porridge with ½ cup low-fat milk, 1 boiled egg, 1 cup tea with little or no sugar - about 350 kcal.
Mid-morning (10.30 am): 1 apple or orange - about 70 kcal.
Lunch (1 pm): 1 cup cooked red rice, 1 cup dal, 1 cup mixed vegetable curry (little oil, a little cheese), salad - about 450 kcal.
Afternoon (4.30 pm): ½ cup curd with a handful of roasted soybeans or peanuts - about 180 kcal.
Dinner (7.30 pm): ¾ cup cooked red rice, 60-90 g chicken or fish curry (or paneer/ beans), 1 cup green leafy vegetables (saag), clear soup - about 400 kcal.
After dinner if craving (8.30 pm): 1 small fruit or a cup of warm low-fat milk - about 50 kcal.
Total about 1,500 kcal with roughly 185-190 g carbohydrate, 50 g fat (about 4 teaspoons of oil for cooking plus the fat in foods) and 75 g protein. Use little oil and salt, avoid sweets, sweetened drinks and fried snacks, and drink plenty of water.', null, '[{"point": "Carbohydrate 50% = 750 kcal ÷ 4 = about 188 g", "marks": 1}, {"point": "Fat 30% = 450 kcal ÷ 9 = 50 g", "marks": 1}, {"point": "Protein 20% = 300 kcal ÷ 4 = 75 g", "marks": 1}, {"point": "Meal plan of 3 meals + 2 snacks with portions/ local foods adding up to about 1500 kcal, more food earlier in the day, planned evening snack; fibre, vegetables, limited sugar/ salt", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 7,
    756, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2022-case2', 6, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C2Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 4.0, 1 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is one of the diagnostic criteria for metabolic syndrome (NCEP ATP III/ IDF)?', null, 'Criteria: central obesity, raised triglycerides, LOW HDL, raised BP and fasting glucose of 100 mg/dL or more; LDL is not a criterion.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Low serum triglycerides', false, 1), ('B', 'Fasting blood sugar below 100 mg/dL', false, 2), ('C', 'High LDL cholesterol', false, 3), ('D', 'Low HDL cholesterol', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 5. What is meant by the "double burden of malnutrition"? Give two ways it can appear in a population and two actions a dietitian can take to address it. (5 marks)', 'The double burden of malnutrition is the presence of undernutrition (stunting, wasting, underweight or micronutrient deficiencies such as anaemia) together with overweight, obesity or diet-related non-communicable diseases (such as diabetes and hypertension). It can occur within the same population, the same household (for example a stunted child living with an overweight mother) or even the same person at different stages of life (a child stunted in early life who later becomes obese). Another example is a community where many women are anaemic while adult obesity and diabetes are rising. A dietitian can address both sides at once with ''double-duty'' actions: promoting exclusive breastfeeding and diverse, nutrient-rich diets; counselling families to limit sugary drinks, refined snacks and highly processed foods; monitoring children''s growth and adults'' BMI and waist circumference; and supporting school meals and nutrition education that improve diet quality rather than just calories.', null, '[{"point": "Definition: undernutrition (stunting, wasting, micronutrient deficiency) and overweight/ obesity or diet-related NCDs occurring together", "marks": 1}, {"point": "Can appear in the same population, the same household or the same person over the life course", "marks": 1}, {"point": "Two examples, e.g. a stunted child with an overweight mother; anaemia alongside rising obesity/ diabetes in adults", "marks": 1}, {"point": "Two actions, e.g. promote breastfeeding and diverse diets; limit sugary drinks and processed foods; growth and BMI monitoring; school meal and nutrition education", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-nutri2022-part2', 5, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'SN1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'SN1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'SN1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'SN1';
commit;

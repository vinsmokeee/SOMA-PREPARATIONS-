-- ME Paper III (Technical, Nutrition and Dietetics): BCSE 2013, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'nutrition-and-dietetics', 'Nutrition and Dietetics' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'nutrition-dietetics') is null then raise exception 'unknown specialisation nutrition-dietetics'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Consuming fewer than 130 grams of carbohydrate per day may lead to:', null, '130 g/day is the carbohydrate RDA (brain glucose needs); with too little carbohydrate, fat breakdown produces ketone bodies - ketosis.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ketosis', true, 1), ('B', 'Marasmus', false, 2), ('C', 'Kwashiorkor', false, 3), ('D', 'Hypoglycemia', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Margarine is produced by the process of:', null, 'Margarine is made by (partial) hydrogenation of vegetable oils, which hardens them.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Chlorination', false, 1), ('B', 'Hydrogenation', true, 2), ('C', 'Dehydrogenation', false, 3), ('D', 'Emulsifying', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The statement ''approximately 12.7 % of Bhutanese children under the age of five were found to be underweight in the year 2010'' is a statement of:', null, 'The proportion of a population with a condition at one point in time is prevalence.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mortality', false, 1), ('B', 'Incidence', false, 2), ('C', 'Prevalence', true, 3), ('D', 'Morbidity', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Easily pluckable hair is a symptom of deficiency of which nutrient?', null, 'Sparse, easily pluckable hair is a sign of protein deficiency (kwashiorkor).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Fats', false, 1), ('B', 'Omega 3 fatty acids', false, 2), ('C', 'Protein', true, 3), ('D', 'Calcium', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A 49-year-old man has a 20 year history of chronic alcohol abuse. He has had worsening problems with ambulation for the past year. On physical examination his gait is ataxic. He is most likely to have a deficiency of which of the following vitamins?', null, 'Chronic alcohol use causes thiamine (B1) deficiency: Wernicke''s encephalopathy and cerebellar ataxia.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'B1', true, 1), ('B', 'E', false, 2), ('C', 'D', false, 3), ('D', 'A', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The amount of fat in a 2000 kcal diet providing 55% of energy from carbohydrates and 20% from protein is:', null, 'Fat = 100 - 55 - 20 = 25% of 2000 kcal = 500 kcal; 500 / 9 = 55.6 g.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '17 g', false, 1), ('B', '115 g', false, 2), ('C', '55.6 g', true, 3), ('D', '60 g', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Weight-for-height is one of the most common anthropometric indices used to assess the growth status of children. A child with a weight-for-height below -2 SD of the median would be classified as:', null, 'Low weight-for-height (below -2 SD) is wasting (acute malnutrition); stunting is low height-for-age.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Moderate to severe stunted', false, 1), ('B', 'Stunted', false, 2), ('C', 'Chronically malnourished', false, 3), ('D', 'Moderate to severe wasted', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Harris-Benedict equation is a method used to estimate an individual''s:', null, 'The Harris-Benedict equation estimates basal energy expenditure (BMR) from weight, height, age and sex.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Basal metabolic rate (BMR)', true, 1), ('B', 'Presence of sugars in urine', false, 2), ('C', 'Serum osmolality', false, 3), ('D', 'Glomerular filtration rate (GFR)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The RDAs for nutrients generally are:', null, 'RDAs are set to meet the needs of nearly all (97-98%) healthy people.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'More than twice the requirement', false, 1), ('B', 'Designed to be adequate for almost all healthy individuals', true, 2), ('C', 'The minimum amounts the average adult male requires', false, 3), ('D', 'Designed to prevent deficiency disease in half the population', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Acquiring sufficient vitamin B12 from the diet may be a problem for vegans because', null, 'Vitamin B12 occurs naturally only in animal foods, so vegans need fortified foods or supplements.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Phytic acid in vegetable proteins may inhibit its absorption', false, 1), ('B', 'It is only found in animal products', true, 2), ('C', 'Deficiency may result from high intakes of legumes', false, 3), ('D', 'They lack R-protein in the stomach', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Pre-hypertension is defined by:', null, 'JNC 7 ''pre-hypertension'' is 120-139 systolic and/or 80-89 diastolic (now called elevated BP/stage 1 by ACC/AHA 2017).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Systolic of 160 mmHg and/or diastolic of 100 mmHg', false, 1), ('B', 'Systolic less than 120 mmHg and diastolic less than 80 mmHg', false, 2), ('C', 'Systolic of 120-139 mmHg and/or diastolic of 80-89 mmHg', true, 3), ('D', 'Systolic of 140-159 mmHg and/or diastolic of 90-99 mmHg', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'This vitamin, when consumed during pregnancy, can help prevent neural tube defects like spina bifida', null, 'Folic acid before conception and in early pregnancy prevents neural tube defects.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Niacin', false, 1), ('B', 'Folate/folic acid', true, 2), ('C', 'Riboflavin', false, 3), ('D', 'B6', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Calories are a measure of', null, 'A calorie is a unit of heat energy.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Sugar and fats in food', false, 1), ('B', 'Nutrients in foods', false, 2), ('C', 'Fat in food', false, 3), ('D', 'Heat energy', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is a characteristic of lipids?', null, 'Lipids give 9 kcal/g - a concentrated energy store and fuel.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Add structural strength to bones and muscles', false, 1), ('B', 'Add sweetness to foods', false, 2), ('C', 'Supply 4 kcal per gram', false, 3), ('D', 'Supply concentrated form of fuel for the body', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The vitamins involved in red blood cell synthesis are', null, 'Vitamin B12 and folate are needed for DNA synthesis in red cell formation; lack of either causes megaloblastic anaemia.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Vitamin B 12 and folate', true, 1), ('B', 'Thiamine and niacin', false, 2), ('C', 'Folate and pantothenic acid', false, 3), ('D', 'Folate and thiamine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Fruits, vegetables and cereals are potent sources of:', null, 'Fruits, vegetables and whole cereals are rich in antioxidants (vitamins C, E, carotenoids, polyphenols).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Saturated fat', false, 1), ('B', 'Unsaturated fat', false, 2), ('C', 'Antioxidants', true, 3), ('D', 'Free radicals', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The essential fatty acids that must be derived from the diet are:', null, 'Linoleic (omega-6) and alpha-linolenic (omega-3) acids cannot be made by the body.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Eicosapentaenoic acid and docosapentaenoic acid', false, 1), ('B', 'Linoleic acid and alpha-linolenic acid', true, 2), ('C', 'Gamma-linolenic acid and arachidonic acid', false, 3), ('D', 'Stearidonic acid and eicosatetraenoic acid', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A 4-year-old child was born at term, with no congenital anomalies. She is now only 70% of normal body weight. On examination she shows dependent edema of the lower extremities as well as an enlarged abdomen with palpable fluid wave. Her skin shows irregular areas of de-pigmentation, and hyper-pigmentation. Which of the following nutritional problems is most likely present in this child?', null, 'Oedema, ascites and pigment changes in a child with 70% of expected weight point to kwashiorkor.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Scurvy', false, 1), ('B', 'Kwashiorkor', true, 2), ('C', 'Marasmus', false, 3), ('D', 'Niacin toxicity', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Blood sugar is well controlled when haemoglobin A1c (HbA1c) is:', null, 'An HbA1c below 7% is the usual target for good control in adults.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Below 7%', true, 1), ('B', 'Between 90 and 130 mg/dL', false, 2), ('C', 'Less than 180 mg/dL', false, 3), ('D', 'Between 12%-15%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following best describes parenteral feeding?', null, 'Parenteral nutrition is given intravenously, bypassing the gut.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Feeding administered subcutaneously', false, 1), ('B', 'Feeding administered directly into the stomach', false, 2), ('C', 'Feeding administered via a naso-gastric tube', false, 3), ('D', 'Feeding administered intravenously', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Saturated fats contain how many double bonds?', null, 'Saturated fatty acids have no carbon-carbon double bonds.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Zero', true, 1), ('B', 'One', false, 2), ('C', 'More than two', false, 3), ('D', 'Two', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Plasma loss resulting from a massive burn injury can cause what type of shock?', null, 'Loss of plasma from burns reduces circulating volume: hypovolaemic (burn) shock.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Septic', false, 1), ('B', 'Neurogenic', false, 2), ('C', 'Cardiogenic', false, 3), ('D', 'Hypovolaemic', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which food group is the body’s best source of energy?', null, 'Breads and cereals (starchy carbohydrates) are the main source of energy in the diet.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Fats, sweets and oils', false, 1), ('B', 'Breads and cereals', true, 2), ('C', 'Milk and cheese', false, 3), ('D', 'Meat group', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following statements regarding macronutrient energy value is TRUE?', null, 'Fat gives 9 kcal/g; carbohydrate and protein give 4 kcal/g.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Protein provides 2 kcal/gram', false, 1), ('B', 'Protein provides 7 kcal/gram', false, 2), ('C', 'Carbohydrates provide 9 kcal/gram', false, 3), ('D', 'Fat provides 9 kcal/gram', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 1. Explain the following:

a) Dyslipidaemia (2.5 marks)', 'a) Dyslipidaemia is an abnormal amount of lipids in the blood: raised total cholesterol (above about 200 mg/dL), raised LDL cholesterol, raised triglycerides (above 150 mg/dL) and/or low HDL cholesterol. It may be primary (genetic, such as familial hypercholesterolaemia) or secondary to a diet high in saturated and trans fats and refined sugar, obesity, physical inactivity, diabetes, hypothyroidism, kidney disease or alcohol. It is a major risk factor for atherosclerosis, heart attack and stroke. Management: a diet low in saturated and trans fat with more fibre, fruit, vegetables and unsaturated oils, weight loss, regular exercise, less alcohol, and lipid-lowering drugs (statins) when needed.', null, '[{"point": "a) Definition: abnormal blood lipid levels - raised total/ LDL cholesterol and/ or triglycerides and/ or low HDL", "marks": 1}, {"point": "a) Causes/ significance: diet high in saturated/ trans fat, obesity, inactivity, diabetes, genetics, alcohol; main risk factor for atherosclerosis, heart disease and stroke; managed by diet (less saturated fat, more fibre), exercise, weight loss, statins", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2013-part2', 1, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 1. Explain the following:

b) Exclusive breastfeeding (2.5 marks)', 'b) Exclusive breastfeeding means the infant receives only breast milk - no other liquids or solids, not even water - except oral rehydration salts and drops or syrups of vitamins, minerals or medicines. WHO and UNICEF recommend starting breastfeeding within the first hour of birth and breastfeeding exclusively for the first six months, then adding safe, adequate complementary foods while breastfeeding continues to two years or beyond. Benefits: breast milk meets all the baby''s needs, is clean and free, contains antibodies that protect against diarrhoea and pneumonia, supports growth and brain development and bonding; for the mother it delays pregnancy (lactational amenorrhoea) and lowers the risk of breast and ovarian cancer.', null, '[{"point": "b) Definition: infant receives only breast milk (no other food or drink, not even water) except ORS, drops/ syrups of vitamins, minerals, medicines", "marks": 1}, {"point": "b) Recommended from birth (within 1 hour) to 6 months, then complementary foods with breastfeeding to 2 years or more; benefits: complete nutrition, antibodies, fewer diarrhoea/ pneumonia, bonding, maternal benefits (LAM, less cancer)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2013-part2', 2, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 1. Explain the following:

c) Trans fat (2.5 marks)', 'c) Trans fats are unsaturated fatty acids in which at least one double bond has the hydrogen atoms on opposite sides (trans configuration), making them straight and solid like saturated fats. Most come from partial hydrogenation of vegetable oils to make vanaspati, hard margarine and shortenings used in biscuits, bakery products and fried snacks (also from repeatedly reheated frying oil); small amounts occur naturally in meat and milk of ruminants. They raise LDL (''bad'') cholesterol and lower HDL (''good'') cholesterol and promote inflammation, so they increase the risk of heart disease more than any other fat. WHO recommends less than 1% of energy from trans fat and has called for industrial trans fats to be removed from the food supply.', null, '[{"point": "c) Definition: unsaturated fatty acids with at least one double bond in the trans configuration; mainly from partial hydrogenation of vegetable oils (vanaspati, margarine, bakery, fried snacks), small amounts naturally in ruminant meat/ dairy", "marks": 1.25}, {"point": "c) Health effects: raise LDL and lower HDL, increase heart disease risk more than saturated fat; WHO: below 1% of energy, aims to eliminate industrial trans fat", "marks": 1.25}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2013-part2', 3, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'S1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 1. Explain the following:

d) Macronutrients (2.5 marks)', 'd) Macronutrients are nutrients that the body needs in large amounts (grams a day) to supply energy and materials for growth and body functions: carbohydrates, proteins and fats (water is sometimes included). Carbohydrates (4 kcal/g; rice, wheat, maize, potatoes) are the main source of energy, especially for the brain. Proteins (4 kcal/g; pulses, meat, fish, eggs, milk) provide amino acids for growth, repair, enzymes, hormones and antibodies. Fats (9 kcal/g; oils, butter, nuts) are a concentrated energy store and supply essential fatty acids and help absorb vitamins A, D, E and K. A balanced diet gives about 45-65% of energy from carbohydrate, 10-35% from protein and 20-35% from fat. By contrast, micronutrients (vitamins and minerals) are needed in milligrams or micrograms.', null, '[{"point": "d) Definition: nutrients needed in large amounts (grams) that supply energy and building material: carbohydrates, proteins, fats (water sometimes included)", "marks": 1}, {"point": "d) Energy values and functions: carbohydrate 4 kcal/g main energy; protein 4 kcal/g growth and repair; fat 9 kcal/g energy store, fat-soluble vitamins, EFA; typical share 45-65/10-35/20-35% of energy; contrast micronutrients", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2013-part2', 4, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'S1d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S1d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 2. Differentiate between marasmus and kwashiorkor. (5 marks)', 'Marasmus vs kwashiorkor:
1. Cause: marasmus is severe lack of energy and nutrients overall (starvation); kwashiorkor is mainly a lack of protein with relatively adequate energy (starchy diet), often set off by infection.
2. Age: marasmus is common in infants under 1 year (early weaning, diluted feeds); kwashiorkor usually at 1-3 years, after weaning from the breast.
3. Oedema: absent in marasmus; present in kwashiorkor (pitting oedema of the feet, legs and face) - its defining sign.
4. Body appearance: marasmus shows extreme wasting of muscle and fat (''skin and bones'', wrinkled ''old man'' face, weight below 60% of expected); in kwashiorkor wasting is hidden by oedema, the face is round (moon face) and the liver is enlarged and fatty.
5. Skin and hair: in marasmus the skin is dry and loose and the hair thin; in kwashiorkor there is flaky-paint dermatosis with patches of de- and hyperpigmentation, and the hair is sparse, discoloured (flag sign) and easily plucked.
6. Behaviour and appetite: the marasmic child is usually alert and hungry; the child with kwashiorkor is apathetic, irritable and has a poor appetite.
7. Biochemistry: serum albumin is very low in kwashiorkor and near normal in marasmus. Both need careful WHO-protocol refeeding; mixed forms (marasmic kwashiorkor) occur.', null, '[{"point": "Cause/ age: marasmus - severe deficit of energy (and protein), often under 1 year/ early weaning; kwashiorkor - mainly protein deficit with relatively adequate energy, often 1-3 years after weaning, often triggered by infection", "marks": 1}, {"point": "Oedema: absent in marasmus; present (pitting, feet/ face) in kwashiorkor - defining sign", "marks": 1}, {"point": "Appearance: marasmus severe wasting, ''skin and bones'', old man face, no subcutaneous fat; kwashiorkor less wasting (masked by oedema), moon face, fatty liver/ enlarged liver", "marks": 1}, {"point": "Skin/ hair: marasmus dry, wrinkled skin, hair thin; kwashiorkor flaky-paint dermatosis, depigmented hair (flag sign), easily pluckable", "marks": 1}, {"point": "Behaviour/ appetite/ biochemistry: marasmus alert, hungry; kwashiorkor apathetic, irritable, anorexia; serum albumin very low in kwashiorkor, near normal in marasmus; prognosis", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2013-part2', 5, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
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
  values ('ME', 'short_answer', 'Part II, question 3. Explain the food guide pyramid. (5 marks)', 'The food guide pyramid is a picture used in nutrition education (first published by the US Department of Agriculture in 1992) to show what kinds of food, and in what proportions, make up a healthy daily diet. It teaches variety (eat from all groups), proportion (more from the bottom, less from the top) and moderation.
Levels (daily servings for adults):
- Base: bread, cereals, rice and pasta - 6-11 servings (the main energy source; whole grains preferred).
- Second level: vegetables 3-5 servings and fruits 2-4 servings (vitamins, minerals, fibre).
- Third level: milk, yoghurt and cheese 2-3 servings (protein, calcium) and meat, poultry, fish, dry beans, eggs and nuts 2-3 servings (protein, iron, zinc).
- Tip: fats, oils and sweets - use sparingly (high energy, few nutrients).
The number of servings depends on age, sex and activity. The pyramid was replaced in the USA by MyPyramid (2005) and MyPlate (2011), and many countries use their own food-based dietary guidelines (pyramids or plates) built on local foods - in Bhutan, for example, red rice, buckwheat, maize, dal, vegetables, ema and dairy.', null, '[{"point": "Definition/ purpose: a graphic nutrition education tool (USDA 1992) showing kinds and proportions of foods for a healthy diet - variety, proportion, moderation", "marks": 1}, {"point": "Levels with servings: base bread, cereal, rice, pasta 6-11; vegetables 3-5; fruits 2-4; milk, yoghurt, cheese 2-3; meat, poultry, fish, beans, eggs, nuts 2-3; tip fats, oils, sweets use sparingly", "marks": 2.5}, {"point": "Use and limits: eat more from the base, less from the top; servings depend on energy needs; later MyPyramid (2005), MyPlate (2011); national food-based dietary guidelines adapt it to local foods", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2013-part2', 6, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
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
  values ('ME', 'passage', 'Question 1: Hypertension, raised HbA1c and raised blood lipids
A 40-year-old woman with a body weight of 65 kg and a height of 155 cm is referred to you after her annual health check-up. Her blood pressure is 140/100 mmHg. Blood tests show HbA1c 6.6%, blood cholesterol 260 mg/dL and triglycerides 265 mg/dL.

a) What are the possible medical conditions the patient suffers from? (6 marks)', '1. Overweight: BMI = 65 / (1.55 x 1.55) = 65 / 2.40 = 27.1 kg/m² - overweight by WHO (25-29.9), and at the top of the Asian overweight band (23-27.4), close to obesity; a waist measurement would show central obesity. 2. Hypertension: 140/100 mmHg is stage 2 hypertension (diastolic 100 or more), to be confirmed by repeated readings. 3. Type 2 diabetes mellitus: HbA1c 6.6% is at or above the diagnostic cut-off of 6.5% (to be confirmed by a repeat HbA1c or fasting glucose). 4. Dyslipidaemia: high total cholesterol (260 mg/dL; desirable below 200, high 240 or more) and high triglycerides (265 mg/dL; normal below 150). Together - central obesity, raised BP, raised glucose and high triglycerides - she has the metabolic syndrome and a high risk of heart disease and stroke.', null, '[{"point": "BMI = 65 / 1.55² = 27.1 kg/m²: overweight (WHO 25-29.9; Asian cut-offs: high end of overweight, near obese at 27.5)", "marks": 1.5}, {"point": "Hypertension: 140/100 mmHg = stage 2 (diastolic ≥ 100; JNC 7), to confirm with repeated readings", "marks": 1.5}, {"point": "Diabetes mellitus (type 2): HbA1c 6.6% ≥ 6.5% (confirm with repeat test/ fasting glucose)", "marks": 1.5}, {"point": "Dyslipidaemia: hypercholesterolaemia (260 ≥ 240 high) and hypertriglyceridaemia (265, high 200-499); together = metabolic syndrome, high cardiovascular risk", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2013-case1', 1, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 1: Hypertension, raised HbA1c and raised blood lipids
A 40-year-old woman with a body weight of 65 kg and a height of 155 cm is referred to you after her annual health check-up. Her blood pressure is 140/100 mmHg. Blood tests show HbA1c 6.6%, blood cholesterol 260 mg/dL and triglycerides 265 mg/dL.

b) Describe the nutrition care process for this patient. (13 marks)', 'The Nutrition Care Process (Academy of Nutrition and Dietetics) has four steps:
1. Nutrition assessment (ABCD): Anthropometry - weight 65 kg, height 155 cm, BMI 27.1 kg/m², waist circumference, weight history. Biochemistry - HbA1c 6.6%, cholesterol 260 mg/dL, triglycerides 265 mg/dL; also fasting glucose, LDL, HDL, kidney function, urine albumin. Clinical - BP 140/100 mmHg, symptoms, family history, medicines, smoking. Dietary - 24-hour recall and food frequency (rice portions, oil, butter, cheese, salt and ezay, sugar in tea, sweets, alcohol, fruit and vegetables), meal pattern, physical activity, knowledge and readiness to change.
2. Nutrition diagnosis (PES statements), e.g. ''Excessive energy and saturated fat intake related to frequent fried and fatty foods and large rice portions, as evidenced by BMI 27.1 kg/m² and cholesterol 260 mg/dL''; ''Excessive sodium intake related to salty foods, as evidenced by BP 140/100 mmHg''; ''Altered nutrition-related laboratory values (glucose) related to high refined carbohydrate intake, as evidenced by HbA1c 6.6%''.
3. Nutrition intervention: set goals (lose 5-10% of weight - about 3-6 kg in 6 months; BP below 130-140/80-90; HbA1c below 7%; lower LDL and triglycerides). Prescription: about 1300-1500 kcal (a 500 kcal deficit); carbohydrate 45-55% mainly from whole grains (red rice, buckwheat) in controlled portions spread through the day; protein 15-20%; fat 25-30% with saturated fat below 7-10%, no trans fat; sodium below 2 g (salt below 5 g); fibre 25-30 g; limit sugar and alcohol; DASH-style diet. Education and counselling with her family, written meal plan, and coordination with the doctor (medicines).
4. Monitoring and evaluation: follow up every 2-4 weeks at first - weight and waist, BP, diet records, physical activity; HbA1c every 3 months, lipids after 3 months; compare with goals and adjust the plan.', null, '[{"point": "Step 1 Nutrition assessment (ABCD): anthropometry (weight, height, BMI 27.1, waist), biochemical (HbA1c, lipids, glucose, renal), clinical (BP, history, medications, family history), dietary (24-h recall, FFQ - salt, fat, sugar, alcohol, activity)", "marks": 4}, {"point": "Step 2 Nutrition diagnosis with PES statements, e.g. excessive fat/ sodium/ energy intake related to ... as evidenced by BMI, BP, lipids, HbA1c", "marks": 3}, {"point": "Step 3 Nutrition intervention: goals and prescription (energy deficit ~500 kcal, carbohydrate control, sodium < 2 g, saturated fat < 7-10%, fibre), education and counselling, coordination with doctor", "marks": 4}, {"point": "Step 4 Monitoring and evaluation: weight, BP, HbA1c, lipids, diet adherence at follow-up, adjust plan", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 13,
    1404, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2013-case1', 2, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 8.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 1: Hypertension, raised HbA1c and raised blood lipids
A 40-year-old woman with a body weight of 65 kg and a height of 155 cm is referred to you after her annual health check-up. Her blood pressure is 140/100 mmHg. Blood tests show HbA1c 6.6%, blood cholesterol 260 mg/dL and triglycerides 265 mg/dL.

c) What would you recommend to the patient? (6 marks)', '1. Lose weight gradually (5-10% over 6 months) by eating smaller portions - for example one cup of rice per meal instead of two, preferably red rice - and less oil, butter, cheese and fried foods. 2. Be active for at least 30 minutes on most days (150 minutes a week of brisk walking or similar). 3. Follow a DASH-type diet: half the plate vegetables, more fruit, pulses and whole grains, low-fat milk and curd. 4. Cut salt to less than 5 g a day: less salt in curries and suja, fewer pickles, ezay, instant noodles and processed snacks. 5. Control blood sugar: avoid sugar in tea, sweets, soft drinks and juice; eat regular meals with controlled carbohydrate. 6. Lower cholesterol and triglycerides: replace butter and fatty meat with small amounts of vegetable oil, fish or pulses; avoid vanaspati and bakery fats; eat more fibre (oats, beans, vegetables); limit or stop alcohol; do not smoke or chew tobacco. 7. Take prescribed medicines and return for follow-up of weight, BP, HbA1c and lipids.', null, '[{"point": "Weight loss 5-10% by energy reduction (smaller rice portions, less oil/ butter/ cheese/ fried food) and physical activity 150 min/ week", "marks": 2}, {"point": "DASH-type diet: more vegetables, fruit, pulses, whole grains, low-fat dairy; salt < 5 g/day (less ezay, pickles, processed food, salt in suja)", "marks": 1.5}, {"point": "Diabetes and lipids: limit sugar, sweets, sugary drinks; regular meals, controlled carbohydrate; replace saturated fat with unsaturated oils; avoid trans fat; fibre; limit alcohol, stop smoking", "marks": 1.5}, {"point": "Follow-up: medicines as prescribed, monitor BP/ glucose, regular review", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2013-case1', 3, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 2: Failure to thrive and malnutrition risk in an older woman
Part A: An eight-month-old girl is referred to you with a diagnosis of failure to thrive (FTT). After a thorough medical examination she was not found to have any other medical condition.
Part B: Mrs Tenzin, a 70-year-old retired schoolteacher, is admitted to hospital with pneumonia. She has a history of chronic heart failure. She routinely takes several medications and the physician has also ordered antibiotics for the pneumonia. At the initial nutrition screening she says she has been eating very poorly for the past two weeks. She usually weighs about 55 kg. She feels she has been losing weight but does not know how much or since when. She now weighs 51 kg and is 155 cm tall. Physical examination shows oedema, and tests confirm that she is retaining fluid. After screening she is referred to you for a complete nutrition assessment.

Part A (a) What tools would you use to confirm the girl''s malnutrition status? Are there any factors you should consider when you do the dietary assessment? (5 marks)', 'Tools: weigh and measure the child accurately (length on a length board) and plot on the WHO Child Growth Standards - weight-for-age, length-for-age and weight-for-length Z-scores (below -2 SD moderate, below -3 SD severe), and look at serial weights to see the growth curve falling; measure mid-upper arm circumference (from 6 months: below 115 mm severe acute malnutrition, 115-125 mm moderate); check for bilateral pitting oedema; measure head circumference; look for clinical signs (wasting, skin and hair changes, pallor) and check haemoglobin. Factors in the dietary assessment: breast milk intake is hard to measure - ask about the number and length of feeds; when complementary foods began, how often she is fed, the consistency (watery or thick), energy density, variety and amount at each meal; who feeds her and whether feeding is responsive; appetite, illnesses such as diarrhoea; hygiene and water; the family''s food security, the mother''s health and workload; cultural beliefs about foods for infants; and the limits of the mother''s recall (use a 24-hour recall with household measures and repeat it).', null, '[{"point": "Tools: WHO growth standards/ charts - weight-for-age, length-for-age, weight-for-length Z-scores, growth trajectory (serial weights); MUAC (6-59 months: < 115 mm severe, 115-125 mm moderate); bilateral pitting oedema; head circumference; clinical signs; simple labs (Hb)", "marks": 2.5}, {"point": "Dietary assessment factors: breastfeeding frequency/ duration (hard to measure), complementary foods - age started, frequency, consistency, energy density, diversity, portion; feeding practices (responsive feeding, who feeds), appetite, illness/ diarrhoea, hygiene, caregiver recall bias, food security, mother''s health, culture/ beliefs", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2013-case2', 1, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 2: Failure to thrive and malnutrition risk in an older woman
Part A: An eight-month-old girl is referred to you with a diagnosis of failure to thrive (FTT). After a thorough medical examination she was not found to have any other medical condition.
Part B: Mrs Tenzin, a 70-year-old retired schoolteacher, is admitted to hospital with pneumonia. She has a history of chronic heart failure. She routinely takes several medications and the physician has also ordered antibiotics for the pneumonia. At the initial nutrition screening she says she has been eating very poorly for the past two weeks. She usually weighs about 55 kg. She feels she has been losing weight but does not know how much or since when. She now weighs 51 kg and is 155 cm tall. Physical examination shows oedema, and tests confirm that she is retaining fluid. After screening she is referred to you for a complete nutrition assessment.

Part A (b) What would you recommend if you find that her intake is less than 80% of her needs? Give the recommendations based on the guidelines for her age. (5 marks)', '1. Continue breastfeeding often, on demand, day and night. 2. Complementary feeding according to WHO guidance for 6-8 months: 2-3 meals a day plus 1-2 nutritious snacks, starting with 2-3 spoonfuls and increasing gradually to about half a cup (125 mL) per meal; thick, mashed or pureed food (porridge that stays on the spoon), made energy-dense by adding a teaspoon of oil or ghee, milk or ground nuts; increase to 3-4 meals at 9-11 months. 3. Make meals diverse: an animal-source food every day (egg, minced meat, fish, milk or cheese), mashed pulses, and vitamin A-rich fruits and vegetables (pumpkin, carrot, green leaves, papaya); use iron-fortified foods or micronutrient powders if available; avoid tea, sweet drinks and juices that replace food. 4. Responsive feeding - feed patiently, encourage her, use her own bowl, minimise distractions. 5. Good hygiene in preparing food; extra fluids and food during and after illness. 6. Monitor weight every 1-2 weeks and aim for catch-up growth (energy above the normal 80 kcal/kg/day); refer if there is no improvement.', null, '[{"point": "Continue frequent on-demand breastfeeding (day and night)", "marks": 1}, {"point": "Complementary feeding for 6-8 months (WHO): 2-3 meals a day plus 1-2 snacks, starting 2-3 spoonfuls increasing gradually to about half a cup (125 mL), thick mashed/ pureed consistency, energy-dense (add oil/ ghee, milk), increase to 3-4 meals at 9-11 months", "marks": 2}, {"point": "Quality: diverse foods - animal-source food (egg, meat, fish, milk) daily, pulses, vitamin A-rich fruits and vegetables; fortified foods/ micronutrient powders; avoid tea, sugary drinks, juice", "marks": 1}, {"point": "Responsive feeding, hygiene, feeding during and after illness, monitor weight every 1-2 weeks, catch-up energy", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2013-case2', 2, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 2: Failure to thrive and malnutrition risk in an older woman
Part A: An eight-month-old girl is referred to you with a diagnosis of failure to thrive (FTT). After a thorough medical examination she was not found to have any other medical condition.
Part B: Mrs Tenzin, a 70-year-old retired schoolteacher, is admitted to hospital with pneumonia. She has a history of chronic heart failure. She routinely takes several medications and the physician has also ordered antibiotics for the pneumonia. At the initial nutrition screening she says she has been eating very poorly for the past two weeks. She usually weighs about 55 kg. She feels she has been losing weight but does not know how much or since when. She now weighs 51 kg and is 155 cm tall. Physical examination shows oedema, and tests confirm that she is retaining fluid. After screening she is referred to you for a complete nutrition assessment.

Part B (a) From the brief description provided, what factors in Mrs Tenzin''s health, medication, personal and diet histories might put her at risk of malnutrition? (2.5 marks)', 'Health: she is 70 years old; chronic heart failure causes fatigue, breathlessness when eating, early satiety from gut and liver congestion and muscle wasting (cardiac cachexia); acute pneumonia increases energy and protein needs and reduces appetite. Medication: she takes several medicines - diuretics (loss of potassium and magnesium, dry mouth), possibly digoxin (anorexia, nausea) - and now antibiotics, which can cause nausea, diarrhoea and changes in taste. Personal and diet: very poor eating for two weeks, unintentional weight loss she cannot quantify, a low-salt (and perhaps fluid-restricted) diet that may taste bland, and as a retired older woman she may live alone or have difficulty shopping and cooking.', null, '[{"point": "Health: age 70, chronic heart failure (cardiac cachexia, fatigue, breathlessness, gut oedema/ early satiety), acute pneumonia (raised needs, poor appetite, fever)", "marks": 1}, {"point": "Medications: several drugs (polypharmacy) - diuretics (electrolyte loss, taste), digoxin (anorexia, nausea), antibiotics (GI upset, taste change)", "marks": 0.5}, {"point": "Personal and diet: poor intake for 2 weeks, unintentional weight loss (55 -> 51 kg), possibly living alone/ retired, restrictive salt/ fluid diet unpalatable", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2013-case2', 3, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 2: Failure to thrive and malnutrition risk in an older woman
Part A: An eight-month-old girl is referred to you with a diagnosis of failure to thrive (FTT). After a thorough medical examination she was not found to have any other medical condition.
Part B: Mrs Tenzin, a 70-year-old retired schoolteacher, is admitted to hospital with pneumonia. She has a history of chronic heart failure. She routinely takes several medications and the physician has also ordered antibiotics for the pneumonia. At the initial nutrition screening she says she has been eating very poorly for the past two weeks. She usually weighs about 55 kg. She feels she has been losing weight but does not know how much or since when. She now weighs 51 kg and is 155 cm tall. Physical examination shows oedema, and tests confirm that she is retaining fluid. After screening she is referred to you for a complete nutrition assessment.

Part B (b) Identify a desirable body weight for Mrs Tenzin. What do the results reveal? What effect does fluid retention have on Mrs Tenzin''s weight? (2.5 marks)', 'Desirable body weight: using a BMI of 22, 22 x 1.55² = 22 x 2.40 = about 53 kg (healthy BMI range 18.5-24.9 = about 44-60 kg); the Hamwi formula (45.5 kg for 5 feet plus 2.3 kg per inch; 155 cm is about 61 inches) gives about 48 kg. Results: her present weight of 51 kg gives a BMI of 21.2 kg/m² (normal) and is about 96% of 53 kg, but compared with her usual weight of 55 kg she has lost 4 kg = 7.3% - a significant unintentional loss (more than 5% in about a month suggests malnutrition). Fluid retention: the oedema fluid adds weight, so her true (dry) weight is lower than 51 kg; her actual loss of body tissue and her malnutrition are therefore worse than the scale suggests, and weight changes from day to day mostly reflect fluid.', null, '[{"point": "Desirable weight: BMI 22 x 1.55² ≈ 53 kg (healthy range 44-60 kg for BMI 18.5-24.9); or Hamwi 45.5 + 2.3 kg per inch over 5 ft ≈ 48 kg", "marks": 1}, {"point": "Results: current 51 kg, BMI 21.2 (normal); usual 55 kg - loss of 4 kg = 7.3% (significant if over weeks/ 1-3 months)", "marks": 0.75}, {"point": "Fluid retention: oedema adds water weight, so true (dry) weight is lower, weight loss and malnutrition are underestimated", "marks": 0.75}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2013-case2', 4, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 2: Failure to thrive and malnutrition risk in an older woman
Part A: An eight-month-old girl is referred to you with a diagnosis of failure to thrive (FTT). After a thorough medical examination she was not found to have any other medical condition.
Part B: Mrs Tenzin, a 70-year-old retired schoolteacher, is admitted to hospital with pneumonia. She has a history of chronic heart failure. She routinely takes several medications and the physician has also ordered antibiotics for the pneumonia. At the initial nutrition screening she says she has been eating very poorly for the past two weeks. She usually weighs about 55 kg. She feels she has been losing weight but does not know how much or since when. She now weighs 51 kg and is 155 cm tall. Physical examination shows oedema, and tests confirm that she is retaining fluid. After screening she is referred to you for a complete nutrition assessment.

Part B (c) What tools would you use to estimate what and how much Mrs Tenzin has been eating, and why? (2.5 marks)', '1. A diet history and 24-hour recall (repeated on different days) - quick, suitable for an older person who may not write, and they show what she usually ate and how intake has dropped over the past two weeks; her family can help if her memory is poor. 2. A short food frequency questionnaire - shows the usual pattern of foods (protein foods, fruit and vegetables, salty foods) over the past weeks. 3. In hospital, a food intake record or calorie count (plate waste chart) for 3 days - measures what she actually eats now, so intake can be compared with her needs and support (supplements) started early. Recall depends on memory and portions are hard to estimate, so methods are combined.', null, '[{"point": "Diet history / 24-hour recall (repeated) - quick, does not need literacy, shows recent intake pattern; ask family/ carer if memory poor", "marks": 1}, {"point": "Food frequency questionnaire / usual intake history - pattern over past weeks", "marks": 0.5}, {"point": "In hospital: food record/ calorie count, plate waste chart for 3 days - accurate current intake; compare with needs", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2013-case2', 5, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 2: Failure to thrive and malnutrition risk in an older woman
Part A: An eight-month-old girl is referred to you with a diagnosis of failure to thrive (FTT). After a thorough medical examination she was not found to have any other medical condition.
Part B: Mrs Tenzin, a 70-year-old retired schoolteacher, is admitted to hospital with pneumonia. She has a history of chronic heart failure. She routinely takes several medications and the physician has also ordered antibiotics for the pneumonia. At the initial nutrition screening she says she has been eating very poorly for the past two weeks. She usually weighs about 55 kg. She feels she has been losing weight but does not know how much or since when. She now weighs 51 kg and is 155 cm tall. Physical examination shows oedema, and tests confirm that she is retaining fluid. After screening she is referred to you for a complete nutrition assessment.

Part B (d) Estimate Mrs Tenzin''s nutrient needs and plan her diet. (7.5 marks)', 'Needs (using about 50 kg, her weight allowing for fluid): energy 25-30 kcal/kg = about 1300-1500 kcal, increased to about 1500-1600 kcal for the pneumonia and to reverse weight loss; protein 1.2 g/kg = about 60-65 g (older age and infection; 1.0-1.5 g/kg); fat about 30% of energy, mostly unsaturated; sodium below 2 g a day (about 5 g salt); fluid about 1.5 L a day if the doctor restricts it; potassium and magnesium checked because of diuretics; a multivitamin with vitamin D and calcium if intake stays poor.
Diet plan (soft, low-salt, energy- and protein-dense, six small meals because large meals worsen breathlessness):
- 7 am: rice or wheat porridge made with milk (1 cup) + 1 boiled egg.
- 10 am: oral nutritional supplement or a glass of milk with 2 biscuits; 1 banana.
- 1 pm: soft rice (3/4 cup) + dal (1 bowl) + fish or chicken stew (60 g) cooked with little salt + cooked green vegetables + curd (1/2 cup).
- 4 pm: milk tea without salt or butter + roasted flour (tsampa) porridge or a small sandwich with cheese/egg.
- 7 pm: soft rice or noodles + egg curry or minced meat + vegetable soup (no added salt) + stewed fruit.
- 9 pm: warm milk (1/2 cup).
This gives about 1500-1600 kcal and 60-65 g protein. Avoid added salt, ezay, pickles, instant noodles and processed foods; use herbs, ginger, garlic and lemon for flavour; count all drinks in the fluid allowance. Monitor daily weight (fluid), food intake chart and blood results, and add supplements if she eats less than 75% of the plan.', null, '[{"point": "Energy: 25-30 kcal/kg (current/ estimated dry weight about 50 kg) ≈ 1400-1600 kcal (e.g. 1500 kcal); protein 1.0-1.5 g/kg ≈ 55-75 g (illness, older age)", "marks": 2.5}, {"point": "Sodium < 2 g/day (no added salt, avoid ezay, pickles, processed food); fluid about 1.5 L/day if ordered; potassium/ magnesium monitored with diuretics; micronutrients (multivitamin, vitamin D/ calcium)", "marks": 2}, {"point": "Plan: 5-6 small, soft, energy- and protein-dense meals (porridge with milk, egg, dal, fish/ chicken, curd, vegetables, fruit), oral supplements if intake < 75%, sample day menu with portions", "marks": 2.5}, {"point": "Monitoring: weight daily (fluid) and intake chart, adjust", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 7.5,
    810, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nutrition and Dietetics", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nutri2013-case2', 6, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'C2Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C2Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 4.5, 1 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the WHO Child Growth Standards, severe stunting in a child under five is a height-for-age Z-score of:', null, 'Stunting is height-for-age below -2 SD of the WHO median; severe stunting is below -3 SD.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Below -3 SD', true, 1), ('B', 'Above +2 SD', false, 2), ('C', 'Below -2 SD', false, 3), ('D', 'Below -1 SD', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient receives 1500 non-protein kcal a day with a non-protein calorie to nitrogen ratio (NPC:N) of 150:1. How much protein does the patient get?', null, 'Nitrogen = 1500 / 150 = 10 g; protein = 10 x 6.25 = 62.5 g.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '62.5 g', true, 1), ('B', '40 g', false, 2), ('C', '100 g', false, 3), ('D', '150 g', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'WHO recommends that industrially produced and other trans fats provide less than what share of total energy intake?', null, 'WHO advises trans fat below 1% of total energy (and saturated fat below 10%).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '15%', false, 1), ('B', '10%', false, 2), ('C', '1%', true, 3), ('D', '5%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'According to the KDOQI 2020 nutrition guideline, the recommended protein intake for a metabolically stable adult on maintenance haemodialysis is about:', null, 'Dialysis removes amino acids, so KDOQI 2020 recommends 1.0-1.2 g protein/kg/day on haemodialysis (0.55-0.8 g/kg before dialysis).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0.6-0.8 g/kg/day', false, 1), ('B', '2.0-2.5 g/kg/day', false, 2), ('C', '1.0-1.2 g/kg/day', true, 3), ('D', '0.3-0.4 g/kg/day', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which dietary advice is recommended for a patient with cirrhosis who has had an episode of hepatic encephalopathy?', null, 'Protein restriction worsens muscle loss; ESPEN advises normal protein intake, frequent meals and a late-evening snack, treating encephalopathy with drugs (lactulose).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nutrition-and-dietetics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nutrition and Dietetics): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nutrition-dietetics'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Strict protein restriction below 0.5 g/kg/day', false, 1), ('B', 'Avoid all fat', false, 2), ('C', 'Avoid all vegetable protein', false, 3), ('D', 'Normal protein intake (about 1.2-1.5 g/kg/day) in small frequent meals with a late-evening carbohydrate snack', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
commit;

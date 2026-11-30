-- ME Paper III (Technical, Statistics): BCSE 2022, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'statistics', 'Statistics' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'statistics') is null then raise exception 'unknown specialisation statistics'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The dotplot below displays the total number of students with different completed ages in years. Which of the following is the 50th percentile?', null, '15 students; the 8th value in order is 65 (3 at 50, 2 at 55, 1 at 60, then 65s).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Statistics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), '/papers/me/tech3-stat-2022-dotplot.png')
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '55 years', false, 1), ('B', '75 years', false, 2), ('C', '65 years', true, 3), ('D', '50 years', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'NSB surveyed a large random sample of people aged 19 to 30 years living in the Thimphu to determine the cost of living expenses and to derive some associated socio-economic indicators. To which of the following populations can the results of this survey be safely generalized?', null, 'A random sample of 19-30-year-olds in Thimphu represents only that population.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Statistics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'All people living in Thimphu', false, 1), ('B', 'Only people aged 19 to 30 years living in Thimphu who were involved in the survey', false, 2), ('C', 'Only people aged 19 to 30 years living in Bhutan', false, 3), ('D', 'Only people aged 19 to 30 years living in Thimphu', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'NSB wants to estimate the proportion of defective umbrellas supplied in boxes by one of the suppliers in Thimphu for distribution to census enumerators for data collection. A total of 5,000 umbrellas were supplied in 200 boxes. The store receiver numbers the boxes from 1 to 200 and then randomly selects 6 boxes. She then opens the 6 boxes with the corresponding numbers and examines all 25 umbrellas in each of these boxes, and determines the proportion of the 150 umbrellas that are defective. What type of sampling approach is used?', null, 'Boxes (clusters) are chosen at random and every unit in each chosen box is examined.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Statistics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Cluster random sampling', true, 1), ('B', 'Non-random sampling', false, 2), ('C', 'Simple random sampling', false, 3), ('D', 'Stratified random sampling', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Random samples of 15 students were surveyed. In this survey, data were collected on the completed age of the students. The histogram below displays the data collected in the survey (class frequencies: 50-60: 6, 61-70: 6, 71-80: 2, 81-90: 1). In which of the following intervals is the median of these data located?', null, 'n = 15, median is the 8th value; 6 values lie in 50-60, so the 8th is in 61-70.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Statistics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), '/papers/me/tech3-stat-2022-histogram.png')
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '71-80 years’ old', false, 1), ('B', '61-70 years’ old', true, 2), ('C', '81-90 years’ old', false, 3), ('D', '50-60 years’ old', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Test scores of students are being transformed by applying the following rule to each of the raw scores. Transformed score=3.5(raw score) +6.2 Which of the following statements is NOT TRUE?', null, 'The range is multiplied by 3.5 only (adding 6.2 does not change it); it is not 3.5 x median + 6.2.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Statistics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The median transformed score equals 3.5 (the median raw score) +6.2', false, 1), ('B', 'The range of the transformed score equals 3.5 (the median raw score) +6.2', true, 2), ('C', 'The standard deviation of the transformed score equals 3.5 (the standard deviation of the raw scores)', false, 3), ('D', 'The mean transformed score equals 3.5(the mean raw score) +6.2', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following is NOT the summary of statistical measures?', null, 'Hypothesis testing is inferential, not a summary (descriptive) measure.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Statistics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Measures of central tendency', false, 1), ('B', 'Measures of association', false, 2), ('C', 'Measures of dispersion', false, 3), ('D', 'Measures of hypothesis testing', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The following scatterplots (A), (B), (C) and (D) show the association between the number of students and the time spent preparing for a maths exam. Which one of the scatterplots represents a data set with a correlation coefficient of r = -1?', null, 'Scatterplot B is a perfect straight line sloping downwards: r = -1.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Statistics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), '/papers/me/tech3-stat-2022-scatterplots.png')
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Scatterplot D', false, 1), ('B', 'Scatterplot B', true, 2), ('C', 'Scatterplot A', false, 3), ('D', 'Scatterplot C', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Based on a random sample of 50 Royal Thimphu College (RTC) students, the 90 percent confidence interval for the mean amount of money students spent per meal on lunch in the canteen is found to be (100, 150). Which of the following statements is TRUE?', null, 'Confidence level refers to the method: about 90% of samples of 50 give intervals that contain the true mean.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Statistics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '90% of the random sample of 50 students surveyed at RTC would result in a 90% confidence interval that contains the true mean amount of money students spend on lunch.', true, 1), ('B', '90% of the time, the mean amount of money that all students spend on lunch at the canteen will be between Nu 100 and Nu 150.', false, 2), ('C', '90% of the random sample of 50 students surveyed at RTC would result in a sample mean amount of money students spend on lunch between Nu 100 and Nu 150.', false, 3), ('D', '90% of all students spend between Nu 100 and Nu 150 on lunch at this high school.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An outlier may be defined as a data point that is more than 1.5 times the interquartile range below the lower quartile or more than 1.5 times the interquartile range above the upper quartile. The following are the weights (kg) of 15 students in a school:
50 60 65 55 70 75 80 85 50 65 65 65 50 55 65
According to this definition, how many students can we treat as outliers with respect to weight?', null, 'Sorted: Q1 = 55, Q3 = 70, IQR = 15; fences 32.5 and 92.5; no value lies outside, so no outliers.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Statistics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'There are 5 students that we can treat as outlier', false, 1), ('B', 'There are 6 students that we can treat as outlier', false, 2), ('C', 'There are 0 student that we can treat as outlier', true, 3), ('D', 'There are 10 students that we can treat as outlier', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is the best way to decrease the margin of error?', null, 'Margin of error falls as sample size rises (it is proportional to 1/√n).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Statistics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Increase the confidence level to 99%', false, 1), ('B', 'Increase the sample size', true, 2), ('C', 'Use the population standard deviation', false, 3), ('D', 'Decrease the sample size', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Use the following data pairs (x, y): (1, 1.24), (2, 5.23), (3, 7.24), (4, 7.60), (5, 9.97), (6, 14.31), (7, 13.99), (8, 14.88), (9, 18.04), (10, 20.70). What is the least-squares regression equation of y on x?', null, 'b = Sxy/Sxx = 163.26/82.5 = 1.979, a = 11.32 - 1.979 x 5.5 = 0.436: y = 1.98x + 0.436.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Statistics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'y=0.49x', false, 1), ('B', 'y=2.04x', false, 2), ('C', 'y=1.98x+0.436', true, 3), ('D', 'y=0.490x-0.053', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Use the following data pairs (x, y): (1, 1.24), (2, 5.23), (3, 7.24), (4, 7.60), (5, 9.97), (6, 14.31), (7, 13.99), (8, 14.88), (9, 18.04), (10, 20.70). What is the value of the correlation coefficient?', null, 'r = Sxy/√(Sxx Syy) = 163.26/√(82.5 x 332.89) = 0.985.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Statistics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'r=0.985', true, 1), ('B', 'r=0.971', false, 2), ('C', 'r=0.240', false, 3), ('D', 'r=0.490', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'For some statistical representation, the median is used instead of the mean. Which of the following statements is TRUE?', null, 'The mean is pulled by skewness and outliers; the median is resistant.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Statistics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The median is always the preferred statistics.', false, 1), ('B', 'The mean will be less than the median when the data are strongly skewed to the right.', false, 2), ('C', 'The mean is affected by the skewness, whereas the median is not.', true, 3), ('D', 'The mean should be used only when data are strongly skewed to the left.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Researchers want to compare the mean time taken to complete maths test by students. 20 randomly selected students who sat for maths test took a mean of 2.5 minutes and a standard deviation of 0.8 minute. Another 20 different randomly selected students who sat for maths test took a mean of 2.1 minutes and a standard deviation of 1.1 minutes. Assuming that the conditions for inference are met, which of the following statements about the p-value obtained from the data and the conclusion of the significance test is TRUE?', null, 'SE = √(0.8²/20 + 1.1²/20) = 0.304, t = 0.4/0.304 = 1.32; two-sided p ≈ 0.2 > 0.10: no significant difference.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Statistics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The p-value is greater than 0.10; therefore, there is no significant difference in mean time taken to complete the maths test.', true, 1), ('B', 'The p-value is greater than 0.01 but less than 0.05; therefore, there is a significant difference in mean time taken to complete the maths test.', false, 2), ('C', 'The p-value is greater than 0.05 but less than 0.10; therefore, there is a significant difference in mean time taken to complete the maths test.', false, 3), ('D', 'The p-value is less than 0.01; therefore, there is a significant difference in mean time taken to complete the maths test.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Population and Housing Census of Bhutan (PHCB) was last conducted in 2017 to gather key information for the purposes of policy formulation, socio-economic planning, service delivery, and other indicators for measuring progress towards the achievement of key government targets. Which government agency in Bhutan is responsible for conducting nationwide population and housing census?', null, 'The National Statistics Bureau conducted the PHCB 2017.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Statistics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'HM’s Secretariat', false, 1), ('B', 'National Statistics Bureau', true, 2), ('C', 'Ministry of Labour and Human Resources', false, 3), ('D', 'Department of Civil Registration and Census, Ministry of Home and Cultural Affairs', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the median if the mean and mode of the data set are respectively 4 and 10?', null, 'Mode = 3 median - 2 mean: 10 = 3M - 8, so M = 6.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Statistics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '5.3', false, 1), ('B', '6', true, 2), ('C', '1.5', false, 3), ('D', '16', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If the standard deviation of data 0,1,2,3,4,5,6,7,8,9 is ‘k’, what would be the standard deviation of data 10,11,12,13,14,15,16,17,18,19?', null, 'Adding 10 to every value does not change the spread: SD stays k.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Statistics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'k+4', false, 1), ('B', 'k+8', false, 2), ('C', 'k', true, 3), ('D', 'k+1', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The mean of four numbers is 37. The mean of the smallest three of them is 34. If the range of the data is 15, what is the mean of the largest three?', null, 'Sum = 148, largest = 148 - 102 = 46, smallest = 46 - 15 = 31; largest three = (148 - 31)/3 = 39.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Statistics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '40', false, 1), ('B', '41', false, 2), ('C', '39', true, 3), ('D', '38', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the value of variance given the mean of the data is 100 and the coefficient of variation is 45%?', null, 'SD = 0.45 x 100 = 45; variance = 45² = 2025.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Statistics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2025', true, 1), ('B', '4.5', false, 2), ('C', '45', false, 3), ('D', '450', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the value of k given that the mode of the following data is 7?
3, 8, 6, 7, 1, 6, 10, 6, 7, 2k+5, 9, 7, 13', null, '6 and 7 each appear three times; for the mode to be 7, 2k + 5 = 7, so k = 1.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Statistics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '4', false, 1), ('B', '3', false, 2), ('C', '7', false, 3), ('D', '1', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The mean and the variance of 10 observations are 4 and 2 respectively. What will be the new mean and variance, if every observation is multiplied by 2?', null, 'Mean x 2 = 8; variance x 2² = 8.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Statistics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '(80, 40)', false, 1), ('B', '(8, 4)', false, 2), ('C', '(8, 20)', false, 3), ('D', '(8, 8)', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the regression equation y = a + bx, what is the variable y called?', null, 'y is the dependent (response) variable; x is independent.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Statistics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Dependent variable', true, 1), ('B', 'Intercept', false, 2), ('C', 'Constant', false, 3), ('D', 'Independent variable', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A statistician obtained the mean and the standard deviation of 100 observations as 40 and 5.1. Later, it was observed that one observation was wrongly entered as 50 instead of the correct figure 40. What are the corrected mean and the standard deviation?', null, 'Corrected mean = (4000 - 50 + 40)/100 = 39.9; Σx² = 100(5.1² + 40²) - 2500 + 1600 = 161 701; variance = 1617.01 - 39.9² = 25; SD = 5.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Statistics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '(39.9, 6)', false, 1), ('B', '(39.9, 5)', true, 2), ('C', '(39.9, 4)', false, 3), ('D', '(39.9, 3)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The table below gives the probability distribution of the random variable x.
x: 8, 12, 16, 20, 24
p(x): 1/8, 1/6, 3/8, 1/4, 1/12
What is the variance of the random variable x?', null, 'E(x) = 16, E(x²) = 276; variance = 276 - 16² = 20.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Statistics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '21', false, 1), ('B', '22', false, 2), ('C', '23', false, 3), ('D', '20', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the relationship among the mode, median and mean for a symmetric distribution?', null, 'Empirical relation Mode = 3 Median - 2 Mean (in a symmetric distribution all three are equal, which satisfies it).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Statistics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mode=3 median-4 mean', false, 1), ('B', 'Mode=2 median- 4 mean', false, 2), ('C', 'Mode=2 median-3 mean', false, 3), ('D', 'Mode=3 median-2 mean', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Based on the best sampling practices, what would be the order of the sampling schemes from best to worst?', null, 'Stratified (most precise), then simple random, then convenience (non-probability, biased).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Statistics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Simple random, stratified, convenience', false, 1), ('B', 'Stratified, simple random, convenience', true, 2), ('C', 'Simple random, convenience, stratified', false, 3), ('D', 'Stratified, convenience, simple random', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The table below gives the number of children per family in a survey of families.
Number of children (number of families): 0 (8), 1 (16), 2 (22), 3 (14), 4 (6), 5 (4), 6 (2)
Using this information, what is the mean number of children per family?', null, 'Σfx = 158, Σf = 72: mean = 158/72 = 2.19.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Statistics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2.19', true, 1), ('B', '3.14', false, 2), ('C', '2.47', false, 3), ('D', '1.91', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'For a right skewed distribution, what is the relationship between the mean and median?', null, 'Right (positive) skew: the long right tail pulls the mean above the median.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Statistics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'mean > median', true, 1), ('B', 'mean ≈ median', false, 2), ('C', 'mean < median', false, 3), ('D', 'mean = median', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The table below shows the correlations between the variables read, write, math and science (scores students received on these tests). The variable female is a 0/1 variable coded 1 if the student was female and 0 otherwise. The STATA syntax and output of the correlation between these variables are provided.
corr read write math science female
(obs = 200)
         | read     write    math     science  female
read     | 1.0000
write    | 0.5968   1.0000
math     | 0.6623   0.6174   1.0000
science  | 0.6302   0.5704   0.6307   1.0000
female   | -0.0531  0.2565   -0.0293  -0.1277  1.0000
Using the information provided above, answer the following:
What is the total number of observations that were used in the correlations? Is there any missing observation?', 'The output shows (obs = 200), so 200 observations (students) were used in every correlation. STATA''s corr command uses listwise (casewise) deletion: a student is included only if he or she has non-missing values on all five variables (read, write, math, science, female). Because all 200 students in the data are used, no observation is missing on any of these variables. (If the data set had more than 200 records, the difference would be the number of students with at least one missing value; this can be checked with count, misstable summarize, or pwcorr ..., obs, which shows the number of observations for each pair.)', null, '[{"point": "200 observations used (obs = 200 in the output)", "marks": 2}, {"point": "corr uses listwise (casewise) deletion: only students with non-missing values on all five variables are included", "marks": 2}, {"point": "No missing observations among the 200 students in the data (to confirm, compare with the number of records, e.g. count/ misstable or pwcorr, obs)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Statistics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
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
  values ('ME', 'short_answer', 'The table below shows the correlations between the variables read, write, math and science (scores students received on these tests). The variable female is a 0/1 variable coded 1 if the student was female and 0 otherwise. The STATA syntax and output of the correlation between these variables are provided.
corr read write math science female
(obs = 200)
         | read     write    math     science  female
read     | 1.0000
write    | 0.5968   1.0000
math     | 0.6623   0.6174   1.0000
science  | 0.6302   0.5704   0.6307   1.0000
female   | -0.0531  0.2565   -0.0293  -0.1277  1.0000
Using the information provided above, answer the following:
The correlation between read and read is 1.0000. What does that mean?', 'A correlation of 1.0000 is a perfect positive linear relationship. Any variable is perfectly correlated with itself, because every value of read is plotted against the same value of read - all points lie exactly on the line y = x. These 1s form the diagonal of the correlation matrix; they are always 1 and give no information about the data. The correlation coefficient always lies between -1 and +1, so 1 is the largest possible value (only the lower triangle is shown because the matrix is symmetric).', null, '[{"point": "A variable correlates perfectly with itself: r = 1 is a perfect positive linear relationship", "marks": 2}, {"point": "These are the diagonal elements of the correlation matrix; always 1, so they carry no information", "marks": 2}, {"point": "Correlation ranges from -1 to +1; 1 is the maximum", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Statistics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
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
  values ('ME', 'short_answer', 'The table below shows the correlations between the variables read, write, math and science (scores students received on these tests). The variable female is a 0/1 variable coded 1 if the student was female and 0 otherwise. The STATA syntax and output of the correlation between these variables are provided.
corr read write math science female
(obs = 200)
         | read     write    math     science  female
read     | 1.0000
write    | 0.5968   1.0000
math     | 0.6623   0.6174   1.0000
science  | 0.6302   0.5704   0.6307   1.0000
female   | -0.0531  0.2565   -0.0293  -0.1277  1.0000
Using the information provided above, answer the following:
What is the correlation between read and write? What does the value indicate?', 'The correlation between read and write is 0.5968 (about 0.60). It indicates a moderate to fairly strong positive linear relationship: students with higher reading scores tend to have higher writing scores, and those with low reading scores tend to have low writing scores. r² = 0.5968² ≈ 0.36, so about 36% of the variation in one score is shared with (explained by a linear relationship with) the other. With n = 200, t = 0.5968 x √198 / √(1 - 0.356) ≈ 10.5, so the correlation is highly significant. It shows association, not that reading causes better writing.', null, '[{"point": "r = 0.5968 (about 0.60)", "marks": 1}, {"point": "Moderate (fairly strong) positive linear relationship: students who score high in reading tend to score high in writing", "marks": 2}, {"point": "r² ≈ 0.36: about 36% of the variation shared; with n = 200, t = r√(n - 2)/√(1 - r²) ≈ 10.5, significant; correlation is not causation", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Statistics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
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
  values ('ME', 'short_answer', 'The table below shows the correlations between the variables read, write, math and science (scores students received on these tests). The variable female is a 0/1 variable coded 1 if the student was female and 0 otherwise. The STATA syntax and output of the correlation between these variables are provided.
corr read write math science female
(obs = 200)
         | read     write    math     science  female
read     | 1.0000
write    | 0.5968   1.0000
math     | 0.6623   0.6174   1.0000
science  | 0.6302   0.5704   0.6307   1.0000
female   | -0.0531  0.2565   -0.0293  -0.1277  1.0000
Using the information provided above, answer the following:
What is the correlation between read and female?', 'The correlation between read and female is -0.0531. Because female is coded 1 for females and 0 for males, this is a point-biserial correlation, which compares the average reading scores of the two groups. The value is very close to zero and slightly negative: females scored very slightly lower in reading than males on average, but the relationship is negligible. With n = 200, t = -0.0531 x √198 / √(1 - 0.0028) ≈ -0.75, well below the critical value of about 1.97, so it is not statistically significant - reading scores do not differ meaningfully between female and male students (in contrast, write and female, r = 0.2565, shows females writing somewhat better).', null, '[{"point": "r = -0.0531", "marks": 1}, {"point": "Female is a 0/1 (dummy) variable, so this is a point-biserial correlation: compares mean reading scores of females and males", "marks": 1}, {"point": "Very weak/ negligible negative relationship: females scored very slightly lower in reading on average", "marks": 2}, {"point": "Not significant (t ≈ -0.75 with n = 200): no real difference in reading by sex", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Statistics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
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
  values ('ME', 'passage', 'Case I
Below is the descriptive information on the score students received on a writing test, including the STATA command and the annotated output.
summarize write, detail
writing score
Percentiles: 1% 31; 5% 35.5; 10% 39; 25% 45.5; 50% 54; 75% 60; 90% 65; 95% 65; 99% 67
Smallest: 31, 31, 31, 31. Largest: 67, 67, 67, 67
Obs 200; Sum of Wgt. 200; Mean 52.775; Std. Dev. 9.478586; Variance 89.84359; Skewness -.4784158; Kurtosis 2.238527
Using the information provided above, answer all the questions.

1. What is the value of the first quartile and what does that value indicate? (10 marks)', 'The first quartile (Q1) is the 25th percentile, 45.5. It indicates that 25% of the students (about 50 of the 200) scored 45.5 or less on the writing test, and 75% scored more than 45.5. Together with the third quartile (Q3 = 60) it gives the interquartile range, 60 - 45.5 = 14.5 points, which is the spread of the middle half of the scores and is not affected by extreme values; Q1 is the lower edge of the box in a boxplot and is used to identify low outliers (below Q1 - 1.5 IQR = 23.75; none here, since the minimum is 31).', null, '[{"point": "First quartile Q1 = 45.5 (the 25th percentile)", "marks": 3}, {"point": "Meaning: 25% of the 200 students (about 50) scored 45.5 or below and 75% scored above it", "marks": 4}, {"point": "Use: with Q3 = 60 the interquartile range = 14.5, the spread of the middle 50%; Q1 is the lower edge of the box in a boxplot", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Statistics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2022-case1', 1, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
Below is the descriptive information on the score students received on a writing test, including the STATA command and the annotated output.
summarize write, detail
writing score
Percentiles: 1% 31; 5% 35.5; 10% 39; 25% 45.5; 50% 54; 75% 60; 90% 65; 95% 65; 99% 67
Smallest: 31, 31, 31, 31. Largest: 67, 67, 67, 67
Obs 200; Sum of Wgt. 200; Mean 52.775; Std. Dev. 9.478586; Variance 89.84359; Skewness -.4784158; Kurtosis 2.238527
Using the information provided above, answer all the questions.

2. What is the value of the median? What does that value indicate? Is median a good measure of central tendency? If yes, when and why? (15 marks)', 'The median is the 50th percentile, 54. It indicates that half of the 200 students scored 54 or below and half scored above 54 - it is the middle score when the scores are put in order.
Yes, the median is a good measure of central tendency, especially when: (1) the distribution is skewed - it is not pulled towards the long tail as the mean is (for example household income, house prices, waiting times); (2) there are outliers or extreme values; (3) the data are ordinal (ranks, ratings) where a mean is not meaningful; (4) a frequency table has open-ended classes (e.g. ''60 and above''). It is easy to understand and is resistant to extreme values because it depends only on the position of the middle value.
Here the writing scores are negatively skewed (skewness -0.48; mean 52.775 is below the median 54), so the median describes the typical student''s score slightly better than the mean. For symmetric data without outliers the mean is preferred, because it uses every value and is the basis of most further statistical analysis.', null, '[{"point": "Median = 54 (50th percentile)", "marks": 3}, {"point": "Meaning: half of the students scored 54 or below and half scored above 54; the middle score", "marks": 4}, {"point": "Yes, a good measure: not affected by extreme values/ outliers; best for skewed data (e.g. income), ordinal data and open-ended classes", "marks": 5}, {"point": "Here the distribution is negatively skewed (mean 52.8 < median 54), so the median represents the typical score well; the mean is better for symmetric data and further analysis", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Statistics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2022-case1', 2, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
Below is the descriptive information on the score students received on a writing test, including the STATA command and the annotated output.
summarize write, detail
writing score
Percentiles: 1% 31; 5% 35.5; 10% 39; 25% 45.5; 50% 54; 75% 60; 90% 65; 95% 65; 99% 67
Smallest: 31, 31, 31, 31. Largest: 67, 67, 67, 67
Obs 200; Sum of Wgt. 200; Mean 52.775; Std. Dev. 9.478586; Variance 89.84359; Skewness -.4784158; Kurtosis 2.238527
Using the information provided above, answer all the questions.

3. What is the range of the writing test score? What is the mean writing test score? What can you say about the data distribution? (10 marks)', 'Range = largest - smallest = 67 - 31 = 36 points. Mean = 52.775. The mean (52.8) is a little below the median (54), and the skewness is negative (-0.48), so the distribution is slightly to moderately negatively (left) skewed: most students scored in the upper part of the range, with a longer tail of lower scores. The standard deviation is 9.48 points, so most scores lie roughly between 43 and 62. The scores are bunched at the top - the 95th percentile is 65 and the four largest values are all 67 - suggesting a ceiling (maximum possible score near 67), and several students share the lowest score of 31.', null, '[{"point": "Range = 67 - 31 = 36", "marks": 3}, {"point": "Mean = 52.775", "marks": 2}, {"point": "Distribution: mean < median (54) and skewness -0.48, so slightly to moderately negatively (left) skewed; most scores in upper part with a tail of low scores; SD 9.48; several students at the minimum (31) and the maximum 67 (ceiling - 95th and 99th percentiles 65-67)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Statistics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2022-case1', 3, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
Below is the descriptive information on the score students received on a writing test, including the STATA command and the annotated output.
summarize write, detail
writing score
Percentiles: 1% 31; 5% 35.5; 10% 39; 25% 45.5; 50% 54; 75% 60; 90% 65; 95% 65; 99% 67
Smallest: 31, 31, 31, 31. Largest: 67, 67, 67, 67
Obs 200; Sum of Wgt. 200; Mean 52.775; Std. Dev. 9.478586; Variance 89.84359; Skewness -.4784158; Kurtosis 2.238527
Using the information provided above, answer all the questions.

4. What do you understand by skewness and kurtosis? What can you say about the data distribution by referring to the values of skewness and kurtosis? (15 marks)', 'Skewness measures the asymmetry of a distribution. A symmetric distribution (such as the normal) has skewness 0 and mean = median. Positive skewness means a long tail to the right (a few very high values; mean > median); negative skewness means a long tail to the left (a few very low values; mean < median). As a rough guide, values between -0.5 and 0.5 indicate approximate symmetry, between 0.5 and 1 (in absolute value) moderate skew, and above 1 strong skew.
Kurtosis measures the heaviness of the tails (and the peakedness) of a distribution compared with the normal distribution. STATA reports kurtosis on a scale where the normal distribution has kurtosis 3 (excess kurtosis = kurtosis - 3). Kurtosis above 3 (leptokurtic) means heavy tails and a sharp peak - more extreme values than a normal; below 3 (platykurtic) means light tails and a flatter shape.
For the writing scores: skewness = -0.478, so the distribution is negatively (left) skewed, close to moderate - there is a longer tail of low scores, and most students scored towards the upper end, which agrees with the mean (52.8) being below the median (54). Kurtosis = 2.24, less than 3 (excess kurtosis about -0.76), so the distribution is platykurtic - flatter, with lighter tails than a normal distribution and fewer extreme scores (consistent with the scores being bounded between 31 and 67). The writing scores are therefore not exactly normally distributed, though the departure is moderate.', null, '[{"point": "Skewness: measure of asymmetry of a distribution; 0 symmetric, positive = long right tail (mean > median), negative = long left tail (mean < median)", "marks": 4}, {"point": "Kurtosis: measure of the heaviness of the tails/ peakedness compared with the normal; normal = 3 (STATA reports raw kurtosis; excess kurtosis = kurtosis - 3); > 3 leptokurtic, < 3 platykurtic", "marks": 4}, {"point": "Skewness -0.478: moderately negatively (left) skewed - tail of low scores; consistent with mean < median", "marks": 3.5}, {"point": "Kurtosis 2.24 < 3: platykurtic - flatter with lighter tails than a normal distribution (excess -0.76); so the scores are not exactly normal", "marks": 3.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Statistics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2022-case1', 4, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
For survey data analysis, most people do not conduct their own surveys. Rather, they use survey data that some agency has already collected and made available to the public. It is very important to know what kind of sampling design was used to collect the data.
Answer all the questions with regard to the sampling designs.

1. What do you understand by the probability weight? Give an example to elaborate on the probability weight. Should the probability weights be equal to the population total? (15 marks)', 'A probability weight (sampling or design weight) is the inverse of a unit''s probability of being selected into the sample: w = 1/π. It tells us how many units in the population each sampled unit represents. Units with a small chance of selection get large weights and units with a large chance get small weights, so that weighted estimates are unbiased for the whole population even when the design gives unequal chances of selection. In STATA it is declared with pweight (svyset psu [pweight = wt], strata(stratum)).
Example: a survey selects households in two strata. In the urban stratum, 200 of 10 000 households are selected (π = 0.02), so each sampled urban household has weight 50 - it represents 50 urban households. In the rural stratum, 200 of 40 000 households are selected (π = 0.005), weight 200. An unweighted mean would over-represent urban households; the weighted estimate (Σ w y / Σ w) corrects this, and the weighted total Σ w y estimates the population total.
Should the weights equal the population total? The sum of the probability weights estimates the population size (the total number of units): here 200 x 50 + 200 x 200 = 10 000 + 40 000 = 50 000 households. For designs with fixed stratum sample sizes the design weights add up exactly to N; in other designs they add up to N on average. In practice, after adjustments for non-response and calibration (post-stratification) to census or projection totals, the final weights are made to add up to the known population total - which is a useful check on the weights. They need not add up exactly for every design, but a large difference signals a problem with the weights.', null, '[{"point": "Definition: probability (sampling/ design) weight = inverse of the probability of selection, w = 1/π; the number of population units each sampled unit represents", "marks": 5}, {"point": "Example worked out, e.g. 1 in 50 households selected (π = 0.02) gives w = 50; or stratum with N = 2000 and n = 100 gives w = 20; weights used in estimation (weighted totals, means, proportions)", "marks": 5}, {"point": "Sum of weights estimates the population size (total number of units); after non-response and calibration/ post-stratification adjustment the final weights are made to add up to the known population total; design weights sum to N in expectation", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Statistics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2022-case2', 1, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
For survey data analysis, most people do not conduct their own surveys. Rather, they use survey data that some agency has already collected and made available to the public. It is very important to know what kind of sampling design was used to collect the data.
Answer all the questions with regard to the sampling designs.

2. What do you understand by primary sampling unit (PSU)? Give an example. (10 marks)', 'A primary sampling unit (PSU) is the unit selected at the first stage of a multistage (cluster) sample. The population is first divided into large groups (PSUs); a sample of PSUs is selected, and then smaller units (secondary sampling units such as households or persons) are selected within the chosen PSUs. In a single-stage sample, the PSU is the element itself.
Example: in a national household survey, census enumeration areas (blocks) are selected first in each dzongkhag (urban and rural), often with probability proportional to size - these are the PSUs; then a fixed number of households (for example 12) is selected from the listing of each selected enumeration area. Similarly, in a school survey, schools may be the PSUs and students the second-stage units.
PSUs matter in analysis: units within the same PSU tend to be alike, so the PSU must be identified (e.g. svyset psu) to estimate standard errors correctly (the design effect); ignoring it usually underestimates the standard errors.', null, '[{"point": "PSU: the unit selected at the first stage of a multistage (cluster) sample; each PSU contains secondary units selected at later stages", "marks": 5}, {"point": "Example: enumeration areas/ census blocks (or villages/ chiwogs) selected first, then households within them (as in national household surveys such as the Bhutan Living Standards Survey or Labour Force Survey); schools then students", "marks": 3}, {"point": "Importance: PSUs are needed for variance estimation (clustering, design effect); declared in svyset", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Statistics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2022-case2', 2, null, null, (select id from public.specialisations where code = 'statistics'), null)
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
  values ('ME', 'passage', 'Case II
For survey data analysis, most people do not conduct their own surveys. Rather, they use survey data that some agency has already collected and made available to the public. It is very important to know what kind of sampling design was used to collect the data.
Answer all the questions with regard to the sampling designs.

3. In the sampling design, there is also a concept on stratification. What is stratification in the sampling? Give an example. What is the purpose of stratification? (10 marks)', 'Stratification means dividing the population, before sampling, into non-overlapping groups called strata that together cover the whole population, using information known for every unit (e.g. region, urban/rural, sex), and then selecting a separate, independent sample from each stratum.
Example: a national household survey stratifies by dzongkhag and by urban/rural area (20 dzongkhags x 2 = up to 40 strata) and selects a sample of enumeration areas and households in each stratum; a staff survey might stratify civil servants by position category.
Purpose: (1) precision - when units within a stratum are similar, the sampling error is smaller than for a simple random sample of the same size; (2) representation - every important subgroup is sure to be in the sample (no ''bad'' sample that misses a region); (3) separate estimates for each stratum (domain estimates, e.g. urban and rural poverty rates); (4) small groups can be over-sampled to give them enough cases; (5) administrative convenience - fieldwork can be organised by region, and different methods can be used in different strata.', null, '[{"point": "Stratification: dividing the population into mutually exclusive and exhaustive groups (strata) on a known characteristic before sampling, and selecting a sample independently in each stratum", "marks": 4}, {"point": "Example: dzongkhag x urban/ rural strata in a national survey; or employees by grade/ sex", "marks": 2}, {"point": "Purpose: more precise estimates (smaller SE when strata are homogeneous), ensures representation of all subgroups, separate estimates for each stratum (domains), administrative convenience/ different methods per stratum, oversampling small groups", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Statistics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2022-case2', 3, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
For survey data analysis, most people do not conduct their own surveys. Rather, they use survey data that some agency has already collected and made available to the public. It is very important to know what kind of sampling design was used to collect the data.
Answer all the questions with regard to the sampling designs.

4. What is non-response weight? What can be done to improve non-response in survey? (10 marks)', 'Non-response weight: some sampled units (households or persons) do not respond, so the respondents alone would represent too small a population and may be biased. A non-response adjustment factor is applied to the design weights of respondents so that they also represent the non-respondents. It is usually the inverse of the (weighted) response rate within a weighting class - groups with similar characteristics such as region, urban/rural or age-sex. Example: if 80 of 100 sampled households in a class respond, each respondent''s weight is multiplied by 100/80 = 1.25. Final weight = design weight x non-response adjustment (then often calibrated to population totals). It assumes that, within each class, respondents are similar to non-respondents.
Ways to improve response: send advance letters and publicise the survey (media, local leaders such as gups and tshogpas); use well-trained, polite interviewers who speak the local language; make repeated call-backs at different times and days, including evenings and weekends; keep the questionnaire short and clear and test it first; assure confidentiality (Statistics Act) and explain the purpose and benefits; offer small incentives where allowed; use mixed modes (phone, web, face to face); have supervisors follow up refusals; and avoid busy farming or festival seasons.', null, '[{"point": "Non-response weight: adjustment factor applied to respondents'' design weights to compensate for units that did not respond, usually the inverse of the response rate within a weighting class (e.g. 80% response, factor 1/0.8 = 1.25); final weight = design weight x non-response adjustment; assumes respondents similar to non-respondents within classes", "marks": 5}, {"point": "Improving response: advance letters/ publicity, informing local leaders, well-trained interviewers in the local language, repeated call-backs at different times, short clear questionnaire, assurance of confidentiality, incentives, mixed modes (phone/ web), follow-up of refusals, timing outside busy seasons", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Statistics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2022-case2', 4, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
For survey data analysis, most people do not conduct their own surveys. Rather, they use survey data that some agency has already collected and made available to the public. It is very important to know what kind of sampling design was used to collect the data.
Answer all the questions with regard to the sampling designs.

5. Explain what do you know about the sampling with and without replacement? (5 marks)', 'Sampling with replacement (SRSWR): after a unit is selected it is put back into the population before the next draw, so the same unit can be selected more than once. Each draw is independent and every unit has the same chance (1/N) at every draw; the variance of the sample mean is σ²/n. It is simple in theory (e.g. bootstrap, PPS with replacement for variance estimation) but wastes effort when a unit is repeated.
Sampling without replacement (SRSWOR): a selected unit is not put back, so each unit can appear at most once; draws are not independent. It gives more information for the same sample size: the variance of the mean is (σ²/n) x (N - n)/(N - 1), the finite population correction, so it is more precise. Most real surveys sample without replacement. When the sampling fraction n/N is small (below about 5%), the two give almost the same results, so with-replacement formulas are often used as an approximation.', null, '[{"point": "With replacement: a selected unit is returned to the population before the next draw, so it can be selected more than once; draws independent, selection probability constant; variance formula without FPC (e.g. σ²/n); N^n possible ordered samples", "marks": 2.5}, {"point": "Without replacement: a unit can be selected only once; draws dependent; more efficient - variance multiplied by FPC (N - n)/(N - 1); used in practice; difference negligible when n/N small (< 5%)", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Statistics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2022-case2', 5, null, null, (select id from public.specialisations where code = 'statistics'), null)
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
  values ('ME', 'mcq', 'A quality inspector tests the null hypothesis that a machine part is not defective. Under which of the following conditions is a Type I error committed?', null, 'A Type I error is rejecting a true null hypothesis: calling a good part defective. (b) is a Type II error; (c) and (d) are correct decisions.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The inspector concludes that the part is not defective when it is actually not defective.', false, 1), ('B', 'The inspector concludes that the part is defective when it is actually defective.', false, 2), ('C', 'The inspector concludes that the part is defective when it is actually not defective.', true, 3), ('D', 'The inspector concludes that the part is not defective when it is actually defective.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A survey is planned to estimate a population mean with a given margin of error and confidence level. If the population is very large, the required sample size', null, 'n = (zσ/E)²; the finite population correction matters only when the sample is a large fraction of the population.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'is always 30', false, 1), ('B', 'increases in proportion to the population size', false, 2), ('C', 'must be at least 10% of the population', false, 3), ('D', 'depends mainly on the variability of the data, the margin of error and the confidence level, and hardly on the population size', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
commit;

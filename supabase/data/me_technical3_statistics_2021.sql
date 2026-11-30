-- ME Paper III (Technical, Statistics): BCSE 2021, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'statistics', 'Statistics' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'statistics') is null then raise exception 'unknown specialisation statistics'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What measures the strength and direction of the linear relationship between two quantitative variables?', null, 'The correlation coefficient measures the strength and direction of a linear relationship between two quantitative variables.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Statistics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Correlation', true, 1), ('B', 'Median', false, 2), ('C', 'Mean', false, 3), ('D', 'Mode', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Big data concept has recently evolved in Statistical data science. Which of the following statements is NOT TRUE about the Big data?', null, 'Big data CAN be processed, analysed and used for forecasting with distributed computing and modern tools; the other statements are true (volume, velocity, variety).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Statistics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Big data refers to sets of data that are far too massive to handle with traditional hardware.', false, 1), ('B', 'Big data is so big in size that statisticians or analysts can’t even process, analyse and cannot apply any forecasting techniques.', true, 2), ('C', 'Big data is gathered on a massive scale by search engines such as Google and social media sites like Facebook and Twitter.', false, 3), ('D', 'The three characteristics of big data that distinguish it from other types of data are volume, velocity and variety.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All of the following are factors associated with the margin of error in statistics, EXCEPT', null, 'Margin of error = z x σ/√n depends on the standard deviation, sample size and confidence level; the population size matters only through the finite population correction, which is ignored for large populations.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Statistics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The population size, N', true, 1), ('B', 'The sample size, n', false, 2), ('C', 'The level of confidence', false, 3), ('D', 'The standard deviation of the population', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Before we apply statistical techniques to a dataset, it’s important to examine the data to understand its basic properties. We use a series of techniques that are collectively called as Exploratory Data Analysis (EDA). Which of the following is NOT the graphical EDA techniques?', null, 'Hypothesis testing is an inferential method, not a graphical EDA technique; box plots, histograms and scatter plots are.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Statistics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Histograms', false, 1), ('B', 'Hypothesis testing', true, 2), ('C', 'Scatter plots', false, 3), ('D', 'Box plots', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A set of observations of a single variable collected over time and its analysis is called', null, 'Observations of one variable recorded over time, and their analysis, are a time series (time series analysis).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Statistics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Data analysis Use the following scatter plot to answer Question 8. It shows the number of poultry (‘000) and egg production (‘000) by 20 dzongkhags in Bhutan from 2018 to 2020.', false, 1), ('B', 'Regression analysis', false, 2), ('C', 'Forecasting techniques', false, 3), ('D', 'Time series analysis', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is a negatively skewed distribution?', null, 'In a negatively (left) skewed distribution mean < median < mode: 5 < 6 < 7.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Statistics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mean=6, median=5, mode=7', false, 1), ('B', 'Mean=5, median=5, mode=5', false, 2), ('C', 'Mean=5, median=5, mode=7', false, 3), ('D', 'Mean=5, median=6, mode=7', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following statistical measures is the robust statistics?', null, 'The median is a robust (resistant) statistic - it is hardly affected by outliers; the mean and standard deviation are not robust.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Statistics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mean', false, 1), ('B', 'Median', true, 2), ('C', 'Mode', false, 3), ('D', 'Standard deviation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is NOT TRUE about the basic properties of all probability measures?', null, 'All probabilities lie between 0 and 1, so the statement that they are NOT between 0 and 1 is false; b, c and d are true axioms/ properties.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Statistics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The probability of the entire event space is 1', false, 1), ('B', 'If two events do not overlap, then the probability of the one or the other happening is the sum of their individual probabilities. Use the following table to answer Questions 12 and 13. It shows the observed and expected returns of a company. Returns -15% to -5% -5% to +5% +5% to +15% +15% to +25% Observed frequency 22 29 37 12 Expected frequency 13.59 34.13 34.13 13.59', false, 2), ('C', 'The probability of nothing happening is 0', false, 3), ('D', 'All probabilities are not between 0 and 1', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The table shows the observed and expected returns of a company.
Returns: -15% to -5% | -5% to +5% | +5% to +15% | +15% to +25%
Observed frequency: 22 | 29 | 37 | 12
Expected frequency: 13.59 | 34.13 | 34.13 | 13.59
What is the test statistic if the returns of the company above follow the χ² (chi-square) distribution?', null, 'χ² = Σ(O - E)²/E = 70.73/13.59 + 26.32/34.13 + 8.24/34.13 + 2.53/13.59 = 5.20 + 0.77 + 0.24 + 0.19 = 6.40.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Statistics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '6.60', false, 1), ('B', '6.40', true, 2), ('C', '6.20', false, 3), ('D', '6.10', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following show how the geometric mean, harmonic mean and arithmetic mean are related?', null, 'For positive values that are not all equal, AM > GM > HM (AM ≥ GM ≥ HM in general).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Statistics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'AM > GM > HM', true, 1), ('B', 'AM > GM < HM', false, 2), ('C', 'AM < GM > HM', false, 3), ('D', 'AM = GM = HM', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the order of mean, median and mode in a negatively skewed distribution?', null, 'Negative (left) skew: the long left tail pulls the mean below the median, and the median lies below the mode: mean < median < mode.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Statistics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mean > Median > Mode', false, 1), ('B', 'Mean = Median = Mode', false, 2), ('C', 'Mean < Median > Mode', false, 3), ('D', 'Mean < Median < Mode', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The bar graph shows three datasets of four values each: Dataset 1 = 3, 4, 5, 12; Dataset 2 = 2, 2, 10, 10; Dataset 3 = 1, 1, 2, 20. Based on the information provided in the bar graph, which of the following is TRUE?', null, 'Each dataset has mean 6, but the sums of squared deviations are 50 (dataset 1), 64 (dataset 2) and 262 (dataset 3); dataset 3 also has the largest range (19), so it is the most variable.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Statistics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), '/papers/me/tech3-stat-2021-bar-datasets.png')
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Dataset 1, Dataset 2 and Dataset 3 have equal variation.', false, 1), ('B', 'Dataset 2 has more variation compared to Dataset 1 and Dataset 3.', false, 2), ('C', 'Dataset 3 is more variable compared to Dataset 1 and Dataset 2.', true, 3), ('D', 'Dataset 1 has more variation compared to Dataset 2 and Dataset 3.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Regardless of difference in the distribution of sample and population, the mean of sampling distribution must be equal to', null, 'The mean of the sampling distribution of the sample mean always equals the population mean (the sample mean is unbiased), whatever the shape of the population.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Statistics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Standard error', false, 1), ('B', 'Statistics error', false, 2), ('C', 'Degrees of freedom', false, 3), ('D', 'Population mean', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All of the following are non-random sampling, EXCEPT', null, 'Stratified sampling is a random (probability) method; quota, judgement and convenience sampling are non-random.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Statistics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Judgement sampling', false, 1), ('B', 'Quota sampling', false, 2), ('C', 'Convenience sampling', false, 3), ('D', 'Stratified sampling', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the confidence interval if the point estimate is 8 and the margin of error is 5?', null, 'Confidence interval = point estimate ± margin of error = 8 ± 5, i.e. 3 to 13.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Statistics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '5 to 15', false, 1), ('B', '4 to 14', false, 2), ('C', '3 to 13', true, 3), ('D', '6 to 16', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the formula for calculating confidence interval in confidence interval estimation?', null, 'Confidence interval = point estimate ± margin of error.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Statistics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Point estimate ± margin of error', true, 1), ('B', 'Point estimate + margin of error', false, 2), ('C', 'Point estimate x margin of error', false, 3), ('D', 'Point estimate - margin of error', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In stem and leaf display diagram used in exploratory analysis, what is the stem considered as?', null, 'In a stem-and-leaf display the stem is the leading digit(s) and the leaf the trailing digit.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Statistics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Leading digits', true, 1), ('B', 'Dispersed digits', false, 2), ('C', 'Trailing digits', false, 3), ('D', 'Central digits', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the name for cumulative frequency curve?', null, 'A cumulative frequency curve is called an ogive.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Statistics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A-give', false, 1), ('B', 'C-give', false, 2), ('C', 'Ogive', true, 3), ('D', 'B-give', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In probability theories, the events which can never occur together is classified as', null, 'Events that cannot occur together are mutually exclusive: P(A and B) = 0.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Statistics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mutually exclusive event', true, 1), ('B', 'Collectively exclusive event', false, 2), ('C', 'Collectively exhaustive event', false, 3), ('D', 'Mutually exhaustive event', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A person buys a lottery. His chance of winning a Toyota car is 60% while his chances of winning Hyundai car is 70% and the chance of winning both is 40%. What is his chances of winning Toyota or Hyundai?', null, 'P(T or H) = P(T) + P(H) - P(T and H) = 0.6 + 0.7 - 0.4 = 0.9.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Statistics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0.50', false, 1), ('B', '0.60', false, 2), ('C', '0.90', true, 3), ('D', '0.80', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the branch of statistics called in which the data is collected according to ordinal scale or nominal scale?', null, 'Data on nominal or ordinal scales are analysed with non-parametric (distribution-free) methods.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Statistics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Sampling statistics', false, 1), ('B', 'Non-parametric statistics', true, 2), ('C', 'Parametric statistics', false, 3), ('D', 'Distribution statistics', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the sum of all values if the number of observations is 30 and the value of arithmetic mean is 15?', null, 'Sum = n x mean = 30 x 15 = 450.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Statistics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '15', false, 1), ('B', '45', false, 2), ('C', '450', true, 3), ('D', '200', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'For Binomial distribution, what is the formula for calculating mean?', null, 'The mean of a binomial distribution is µ = np (variance npq).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Statistics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'µ = np', true, 1), ('B', 'µ = pq', false, 2), ('C', 'µ = nq', false, 3), ('D', 'µ = p + q', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The following data are the semester tuition charges (''000 Nu) for a sample of private colleges in the country, by region:
West (''000 Nu): 10, 11, 12, 10, 12
Central (''000 Nu): 8, 9, 10, 8
East (''000 Nu): 7, 8, 6, 7, 6
Can we conclude, at the 0.05 significance level, that there is a difference in the mean tuition charges by region? (One-way ANOVA; use the F table printed with the paper.)
Using the information provided above, answer the following:

a) State the null and alternative hypotheses. (3 marks)', 'a) Null hypothesis H0: µ1 = µ2 = µ3 - the mean semester tuition charges of private colleges are the same in the West, Central and East regions.
Alternative hypothesis H1: not all the population means are equal - at least one region''s mean tuition charge differs from the others. (H1 is NOT ''all three are different''.)', null, '[{"point": "H0: µWest = µCentral = µEast (mean tuition charges are equal in all three regions); H1: not all three means are equal (at least one differs)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Statistics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2021-s1', 1, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The following data are the semester tuition charges (''000 Nu) for a sample of private colleges in the country, by region:
West (''000 Nu): 10, 11, 12, 10, 12
Central (''000 Nu): 8, 9, 10, 8
East (''000 Nu): 7, 8, 6, 7, 6
Can we conclude, at the 0.05 significance level, that there is a difference in the mean tuition charges by region? (One-way ANOVA; use the F table printed with the paper.)
Using the information provided above, answer the following:

b) What is the decision rule? (2 marks)', 'b) There are k = 3 regions and n = 14 colleges, so the F statistic has k - 1 = 2 numerator and n - k = 11 denominator degrees of freedom. From the F table at α = 0.05, F(2, 11) = 3.98. Decision rule: reject H0 if the calculated F is greater than 3.98; otherwise do not reject H0.', null, '[{"point": "df = (k - 1, n - k) = (2, 11); critical F(0.05; 2, 11) = 3.98; reject H0 if calculated F > 3.98, otherwise do not reject", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Statistics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2021-s1', 2, null, null, (select id from public.specialisations where code = 'statistics'), null)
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
  values ('ME', 'short_answer', 'The following data are the semester tuition charges (''000 Nu) for a sample of private colleges in the country, by region:
West (''000 Nu): 10, 11, 12, 10, 12
Central (''000 Nu): 8, 9, 10, 8
East (''000 Nu): 7, 8, 6, 7, 6
Can we conclude, at the 0.05 significance level, that there is a difference in the mean tuition charges by region? (One-way ANOVA; use the F table printed with the paper.)
Using the information provided above, calculate the group means and the between-group (treatment), within-group (error) and total sums of squares needed for the ANOVA table.', 'Group totals and means: West: total 55, n = 5, mean 11.0; Central: total 35, n = 4, mean 8.75; East: total 34, n = 5, mean 6.8. Grand total = 124, n = 14, grand mean = 124/14 = 8.857.
Correction factor CF = (Σx)²/n = 124²/14 = 15376/14 = 1098.29.
Σx² = (100 + 121 + 144 + 100 + 144) + (64 + 81 + 100 + 64) + (49 + 64 + 36 + 49 + 36) = 609 + 309 + 234 = 1152.
Total SS = Σx² - CF = 1152 - 1098.29 = 53.71.
Between-group (treatment) SS = Σ(Ti²/ni) - CF = 55²/5 + 35²/4 + 34²/5 - 1098.29 = 605 + 306.25 + 231.20 - 1098.29 = 44.16.
Within-group (error) SS = Total SS - Between SS = 53.71 - 44.16 = 9.55.
Check directly: West deviations from 11 give 1 + 0 + 1 + 1 + 1 = 4; Central deviations from 8.75 give 0.5625 + 0.0625 + 1.5625 + 0.5625 = 2.75; East deviations from 6.8 give 0.04 + 1.44 + 0.64 + 0.04 + 0.64 = 2.8; total 4 + 2.75 + 2.8 = 9.55.', null, '[{"point": "Group totals and means: West 55, mean 11 (n = 5); Central 35, mean 8.75 (n = 4); East 34, mean 6.8 (n = 5); grand total 124, n = 14, grand mean 8.857", "marks": 1}, {"point": "Total SS = Σx² - (Σx)²/n = 1152 - 15376/14 = 1152 - 1098.29 = 53.71", "marks": 1.5}, {"point": "Between SS = Σ(Ti²/ni) - CF = 605 + 306.25 + 231.2 - 1098.29 = 44.16", "marks": 1.5}, {"point": "Within SS = Total - Between = 53.71 - 44.16 = 9.55 (check: 4 + 2.75 + 2.8)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Statistics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The following data are the semester tuition charges (''000 Nu) for a sample of private colleges in the country, by region:
West (''000 Nu): 10, 11, 12, 10, 12
Central (''000 Nu): 8, 9, 10, 8
East (''000 Nu): 7, 8, 6, 7, 6
Can we conclude, at the 0.05 significance level, that there is a difference in the mean tuition charges by region? (One-way ANOVA; use the F table printed with the paper.)
Using the information provided above, develop the ANOVA table (source of variation, sum of squares, degrees of freedom and mean square). The sums of squares are: between groups 44.16, within groups 9.55, total 53.71.', 'ANOVA table:
Source of variation | Sum of squares | df | Mean square | F
Between groups (regions) | 44.16 | 3 - 1 = 2 | 44.16/2 = 22.08 | 22.08/0.868 = 25.43
Within groups (error) | 9.55 | 14 - 3 = 11 | 9.55/11 = 0.868 |
Total | 53.71 | 14 - 1 = 13 | |
The degrees of freedom add up (2 + 11 = 13) and so do the sums of squares (44.16 + 9.55 = 53.71).', null, '[{"point": "Degrees of freedom: between k - 1 = 2, within n - k = 11, total n - 1 = 13", "marks": 2}, {"point": "Mean squares: MSB = 44.16/2 = 22.08; MSW = 9.55/11 = 0.868", "marks": 2}, {"point": "Table laid out correctly (source, SS, df, MS, F column) with total row", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Statistics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The following data are the semester tuition charges (''000 Nu) for a sample of private colleges in the country, by region:
West (''000 Nu): 10, 11, 12, 10, 12
Central (''000 Nu): 8, 9, 10, 8
East (''000 Nu): 7, 8, 6, 7, 6
Can we conclude, at the 0.05 significance level, that there is a difference in the mean tuition charges by region? (One-way ANOVA; use the F table printed with the paper.)
The ANOVA gives: between-groups SS = 44.16 (df 2), within-groups SS = 9.55 (df 11).

a) What is the value of the test statistic? (2 marks)', 'a) MSB = 44.16/2 = 22.08 and MSW = 9.55/11 = 0.868, so the test statistic F = MSB/MSW = 22.08/0.868 ≈ 25.4, with 2 and 11 degrees of freedom.', null, '[{"point": "F = MSB/MSW = 22.08/0.868 ≈ 25.4 with (2, 11) df", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Statistics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2021-s4', 1, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The following data are the semester tuition charges (''000 Nu) for a sample of private colleges in the country, by region:
West (''000 Nu): 10, 11, 12, 10, 12
Central (''000 Nu): 8, 9, 10, 8
East (''000 Nu): 7, 8, 6, 7, 6
Can we conclude, at the 0.05 significance level, that there is a difference in the mean tuition charges by region? (One-way ANOVA; use the F table printed with the paper.)
The ANOVA gives: between-groups SS = 44.16 (df 2), within-groups SS = 9.55 (df 11).

b) What is the decision regarding the null hypothesis, and what do you conclude? (3 marks)', 'b) The calculated F (25.4) is far greater than the critical value F(0.05; 2, 11) = 3.98 (p-value < 0.001), so we reject the null hypothesis. At the 0.05 significance level there is enough evidence to conclude that the mean semester tuition charges of private colleges differ by region: the sample means are about Nu 11,000 in the West, Nu 8,750 in Central and Nu 6,800 in the East. ANOVA only shows that at least one mean differs; a post-hoc test such as Tukey''s HSD would identify which pairs of regions differ.', null, '[{"point": "25.4 > critical F 3.98 (p < 0.001), so reject H0; conclude that mean tuition charges differ by region (West highest, about Nu 11,000; East lowest, about Nu 6,800); a post-hoc test (e.g. Tukey) would show which pairs differ", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Statistics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2021-s4', 2, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
A business owner wants to review the relationship between the advertising expenses and sales revenue. The table below shows the information on sales and advertising expense for the last four months.
Month | Advertising expenses (million Nu) | Sales revenue (million Nu)
July | 2 | 7
August | 1 | 3
September | 3 | 8
October | 4 | 10
Using the information provided in the above table, answer the following questions:

1. Which variable is dependent and independent variables? (5 marks)', 'The dependent (response) variable Y is sales revenue (million Nu), and the independent (explanatory) variable X is advertising expenses (million Nu). The business owner controls how much is spent on advertising and wants to know how sales revenue responds to it, so sales depend on advertising and not the other way round.', null, '[{"point": "Dependent (response, Y): sales revenue", "marks": 2}, {"point": "Independent (explanatory, X): advertising expenses", "marks": 2}, {"point": "Reason: the owner wants to know how sales respond to advertising - advertising is controlled and is expected to influence sales", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Statistics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2021-case1', 1, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
A business owner wants to review the relationship between the advertising expenses and sales revenue. The table below shows the information on sales and advertising expense for the last four months.
Month | Advertising expenses (million Nu) | Sales revenue (million Nu)
July | 2 | 7
August | 1 | 3
September | 3 | 8
October | 4 | 10
Using the information provided in the above table, answer the following questions:

2. Determine the coefficient of correlation. (20 marks)', 'Working table:
Month | X (advertising) | Y (sales) | XY | X² | Y²
July | 2 | 7 | 14 | 4 | 49
August | 1 | 3 | 3 | 1 | 9
September | 3 | 8 | 24 | 9 | 64
October | 4 | 10 | 40 | 16 | 100
Total | ΣX = 10 | ΣY = 28 | ΣXY = 81 | ΣX² = 30 | ΣY² = 222
Pearson''s coefficient of correlation:
r = [nΣXY - ΣXΣY] / √{[nΣX² - (ΣX)²][nΣY² - (ΣY)²]}
Numerator = 4 x 81 - 10 x 28 = 324 - 280 = 44.
Denominator = √[(4 x 30 - 10²)(4 x 222 - 28²)] = √[(120 - 100)(888 - 784)] = √(20 x 104) = √2080 = 45.61.
r = 44/45.61 = 0.965 (to 3 decimal places).
(Check with deviations: Sxy = 81 - 10 x 28/4 = 11, Sxx = 30 - 100/4 = 5, Syy = 222 - 784/4 = 26; r = 11/√(5 x 26) = 11/11.40 = 0.965.)', null, '[{"point": "Working table: X = 2, 1, 3, 4; Y = 7, 3, 8, 10; XY = 14, 3, 24, 40; X² = 4, 1, 9, 16; Y² = 49, 9, 64, 100", "marks": 6}, {"point": "Sums: n = 4, ΣX = 10, ΣY = 28, ΣXY = 81, ΣX² = 30, ΣY² = 222", "marks": 4}, {"point": "Formula: r = [nΣXY - ΣXΣY] / √{[nΣX² - (ΣX)²][nΣY² - (ΣY)²]}", "marks": 3}, {"point": "Substitution: numerator 4(81) - 10(28) = 44; denominator √[(120 - 100)(888 - 784)] = √(20 x 104) = √2080 = 45.61", "marks": 5}, {"point": "r = 44/45.61 ≈ 0.965", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Statistics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2021-case1', 2, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
A business owner wants to review the relationship between the advertising expenses and sales revenue. The table below shows the information on sales and advertising expense for the last four months.
Month | Advertising expenses (million Nu) | Sales revenue (million Nu)
July | 2 | 7
August | 1 | 3
September | 3 | 8
October | 4 | 10
Using the information provided in the above table, answer the following questions:

3. Interpret the strength of the correlation coefficient. (10 marks)', 'r = 0.965 is very close to +1, so there is a very strong positive linear relationship between advertising expenses and sales revenue (usual guide: 0.0-0.3 weak, 0.3-0.7 moderate, above 0.7 strong). In months when the business spent more on advertising, sales revenue was higher, and the four points lie close to an upward-sloping straight line (fitted line: sales = 1.5 + 2.2 x advertising).
Is it significant? t = r√(n - 2)/√(1 - r²) = 0.965 x √2/√(1 - 0.931) = 1.364/0.263 = 5.19, which is greater than the critical t(0.025, 2 df) = 4.303, so the correlation is significant at the 5% level.
Cautions: (1) the result rests on only four months, so it is not very reliable - one unusual month could change it a lot; (2) correlation does not prove that advertising causes the higher sales - seasons, festivals, prices or competitors may also matter; (3) r measures only a linear relationship.', null, '[{"point": "r = 0.965 is close to +1: very strong positive linear relationship", "marks": 3}, {"point": "Meaning: months with higher advertising expenses had higher sales revenue; points lie close to an upward line", "marks": 3}, {"point": "Significance: t = r√(n - 2)/√(1 - r²) = 5.19 > t(0.025, 2) = 4.303, significant at 5% (but only 4 observations)", "marks": 2}, {"point": "Caution: correlation is not causation; only 4 months, other factors (season, price, festivals), outliers can change r", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Statistics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2021-case1', 3, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
A business owner wants to review the relationship between the advertising expenses and sales revenue. The table below shows the information on sales and advertising expense for the last four months.
Month | Advertising expenses (million Nu) | Sales revenue (million Nu)
July | 2 | 7
August | 1 | 3
September | 3 | 8
October | 4 | 10
Using the information provided in the above table, answer the following questions:

4. Determine the coefficient of determination and interpret. (15 marks)', 'Coefficient of determination r² = (0.965)² = 0.931. (Exactly: r² = Sxy²/(Sxx Syy) = 11²/(5 x 26) = 121/130 = 0.931.)
Interpretation: about 93% of the variation (variability) in monthly sales revenue is explained by the linear relationship with advertising expenses - for example by the regression line sales = 1.5 + 2.2 x advertising (each additional Nu 1 million of advertising is associated with about Nu 2.2 million more sales). Only about 7% of the variation is left to other factors (price, season, competition) and random variation.
So advertising expense is a very good predictor of sales in these data. However, with only four months the estimate is not very reliable, and a high r² shows a strong association, not that advertising alone causes the sales; the owner should collect more months of data before making big decisions.', null, '[{"point": "Coefficient of determination = r² = 0.965² = 121/130 ≈ 0.931 (93.1%)", "marks": 6}, {"point": "Interpretation: about 93% of the variation in sales revenue is explained by (linearly associated with) variation in advertising expenses", "marks": 5}, {"point": "Remaining about 7% due to other factors/ random variation; high explanatory power but small sample; r² does not prove causation", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Statistics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2021-case1', 4, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Using the Bhutan Living Standard Survey 2017 data, a researcher wants to study household expenses for energy using the factors like mean household size (hsize) and per capita expense on rent (rent_p). The output of the analysis (STATA) is as follows:
Source | SS | df | MS
Model | 1.0291e+09 | 2 | 514531116
Residual | 9.8897e+09 | 11,657 | 848387.41
Total | 1.0919e+10 | 11,659 | 936505.213
Number of obs = 11,660; F(2, 11657) = 606.48; Prob > F = 0.0000; R-squared = 0.0942; Adj R-squared = 0.0941; Root MSE = 921.08
energy_exp | Coef. | Std. Err. | t | P>|t| | [95% Conf. Interval]
hsize | 82.53735 | 4.636933 | 17.80 | 0.000 | 73.44819 to 91.62652
rent_p | .1873001 | .0055635 | 33.67 | 0.000 | .1763948 to .1982054
_cons | 177.2497 | 23.28338 | 7.61 | 0.000 | 131.6104 to 222.889
Using the information provided in the table above, answer all the questions:

1. Which variable is dependent and independent variables? Determine the regression equation and discuss the regression coefficients. What does it indicate if some coefficients are positive and some coefficients are negative? (20 marks)', 'Variables: the dependent (response) variable is household expense on energy (energy_exp). The independent (explanatory) variables are household size (hsize) and per capita expense on rent (rent_p).
Regression equation: predicted energy_exp = 177.2497 + 82.53735 x hsize + 0.1873001 x rent_p, i.e. about energy_exp = 177.25 + 82.54 hsize + 0.187 rent_p.
Regression coefficients:
- hsize (82.54): holding rent constant, each additional household member is associated with an increase of about Nu 82.5 in energy expense (95% CI 73.4 to 91.6). t = 17.80, p < 0.001, so it is highly significant - larger households use more cooking fuel, lighting and heating.
- rent_p (0.1873): holding household size constant, each additional Nu 1 of per capita rent is associated with about Nu 0.19 more energy expense (about Nu 187 for every Nu 1,000 of rent; 95% CI 0.176 to 0.198). t = 33.67, p < 0.001, highly significant - rent is a proxy for income, urban living and dwelling quality, so households paying more rent spend more on electricity and fuel.
- The whole model is significant (F(2, 11657) = 606.48, p < 0.001).
Signs of coefficients: a positive coefficient means the dependent variable rises when that explanatory variable rises (a direct relationship), other variables held constant; a negative coefficient means the dependent variable falls when that variable rises (an inverse relationship). A model with some positive and some negative coefficients shows that some factors push energy expense up while others pull it down. In this model both slope coefficients are positive, so both larger households and higher per capita rent go with higher energy expenses.', null, '[{"point": "Dependent: household energy expense (energy_exp); independent: household size (hsize) and per capita rent expense (rent_p)", "marks": 4}, {"point": "Regression equation: energy_exp = 177.25 + 82.54 hsize + 0.1873 rent_p", "marks": 5}, {"point": "hsize: holding rent constant, each additional household member is associated with about Nu 82.5 more energy expense (95% CI 73.4-91.6), t = 17.8, p < 0.001", "marks": 4}, {"point": "rent_p: holding household size constant, each Nu 1 more per capita rent is associated with about Nu 0.19 more energy expense (Nu 187 per Nu 1,000), t = 33.7, p < 0.001; both significant; model F = 606.5, p < 0.001", "marks": 4}, {"point": "Signs: positive coefficient - Y rises as X rises (direct relationship); negative - Y falls as X rises (inverse), holding other variables constant; here both positive", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Statistics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2021-case2', 1, null, null, (select id from public.specialisations where code = 'statistics'), '/papers/me/tech3-stat-2021-stata-regression.png')
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Using the Bhutan Living Standard Survey 2017 data, a researcher wants to study household expenses for energy using the factors like mean household size (hsize) and per capita expense on rent (rent_p). The output of the analysis (STATA) is as follows:
Source | SS | df | MS
Model | 1.0291e+09 | 2 | 514531116
Residual | 9.8897e+09 | 11,657 | 848387.41
Total | 1.0919e+10 | 11,659 | 936505.213
Number of obs = 11,660; F(2, 11657) = 606.48; Prob > F = 0.0000; R-squared = 0.0942; Adj R-squared = 0.0941; Root MSE = 921.08
energy_exp | Coef. | Std. Err. | t | P>|t| | [95% Conf. Interval]
hsize | 82.53735 | 4.636933 | 17.80 | 0.000 | 73.44819 to 91.62652
rent_p | .1873001 | .0055635 | 33.67 | 0.000 | .1763948 to .1982054
_cons | 177.2497 | 23.28338 | 7.61 | 0.000 | 131.6104 to 222.889
Using the information provided in the table above, answer all the questions:

2. What is the intercept value and what does it say in the model above? (10 marks)', 'The intercept (_cons) is 177.2497 (standard error 23.28, t = 7.61, p < 0.001; 95% CI 131.6 to 222.9).
It is the predicted household energy expense when both explanatory variables are zero - household size 0 and per capita rent 0 - i.e. about Nu 177 (in the same units as energy_exp). It can be read as a baseline or fixed part of energy spending that does not depend on household size or rent (for example a minimum electricity or fuel bill).
However, a household with zero members does not exist, so the intercept is an extrapolation outside the data and has little practical meaning on its own; its main role is to position the regression plane correctly. (Zero rent is realistic - many households, especially rural ones, own their house - but household size can never be zero.)', null, '[{"point": "Intercept (_cons) = 177.25 (SE 23.28, t = 7.61, p < 0.001, 95% CI 131.6-222.9)", "marks": 4}, {"point": "Meaning: predicted energy expense when hsize = 0 and rent_p = 0, about Nu 177 - a baseline/ fixed level of energy spending", "marks": 4}, {"point": "Caution: a household of size 0 is impossible, so the intercept is an extrapolation and mainly anchors the regression plane (meaningful only as baseline for zero-rent households)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Statistics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2021-case2', 2, null, null, (select id from public.specialisations where code = 'statistics'), '/papers/me/tech3-stat-2021-stata-regression.png')
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Using the Bhutan Living Standard Survey 2017 data, a researcher wants to study household expenses for energy using the factors like mean household size (hsize) and per capita expense on rent (rent_p). The output of the analysis (STATA) is as follows:
Source | SS | df | MS
Model | 1.0291e+09 | 2 | 514531116
Residual | 9.8897e+09 | 11,657 | 848387.41
Total | 1.0919e+10 | 11,659 | 936505.213
Number of obs = 11,660; F(2, 11657) = 606.48; Prob > F = 0.0000; R-squared = 0.0942; Adj R-squared = 0.0941; Root MSE = 921.08
energy_exp | Coef. | Std. Err. | t | P>|t| | [95% Conf. Interval]
hsize | 82.53735 | 4.636933 | 17.80 | 0.000 | 73.44819 to 91.62652
rent_p | .1873001 | .0055635 | 33.67 | 0.000 | .1763948 to .1982054
_cons | 177.2497 | 23.28338 | 7.61 | 0.000 | 131.6104 to 222.889
Using the information provided in the table above, answer all the questions:

3. What is the estimated expense for energy at home if the mean household size is four persons and the per capita expense on rent is Nu 10,000 per month? (10 marks)', 'Using the fitted equation with hsize = 4 and rent_p = 10,000:
energy_exp = 177.2497 + 82.53735 x 4 + 0.1873001 x 10,000
= 177.2497 + 330.1494 + 1873.0010
= 2380.40.
The estimated household expense on energy is about Nu 2,380 (in the same time unit as energy_exp in the survey data). Note that Nu 10,000 per capita per month is a high rent, probably near the upper end of the data, so the prediction should be used with caution (possible extrapolation), especially given the low R² of the model.', null, '[{"point": "Substitution: energy_exp = 177.2497 + 82.53735 x 4 + 0.1873001 x 10,000", "marks": 4}, {"point": "= 177.25 + 330.15 + 1873.00", "marks": 3}, {"point": "≈ Nu 2,380 (in the units of energy_exp)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Statistics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2021-case2', 3, null, null, (select id from public.specialisations where code = 'statistics'), '/papers/me/tech3-stat-2021-stata-regression.png')
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Using the Bhutan Living Standard Survey 2017 data, a researcher wants to study household expenses for energy using the factors like mean household size (hsize) and per capita expense on rent (rent_p). The output of the analysis (STATA) is as follows:
Source | SS | df | MS
Model | 1.0291e+09 | 2 | 514531116
Residual | 9.8897e+09 | 11,657 | 848387.41
Total | 1.0919e+10 | 11,659 | 936505.213
Number of obs = 11,660; F(2, 11657) = 606.48; Prob > F = 0.0000; R-squared = 0.0942; Adj R-squared = 0.0941; Root MSE = 921.08
energy_exp | Coef. | Std. Err. | t | P>|t| | [95% Conf. Interval]
hsize | 82.53735 | 4.636933 | 17.80 | 0.000 | 73.44819 to 91.62652
rent_p | .1873001 | .0055635 | 33.67 | 0.000 | .1763948 to .1982054
_cons | 177.2497 | 23.28338 | 7.61 | 0.000 | 131.6104 to 222.889
Using the information provided in the table above, answer all the questions:

4. Do you think that the model is rightly specified? What could be some other potential factors for explaining household energy consumption? Explain about three other factors in real life that determine the household energy expenses. (10 marks)', 'The model is probably NOT well specified. Although both coefficients are highly significant (which is easy with 11,660 observations), R-squared is only 0.0942: household size and per capita rent explain only about 9% of the variation in energy expenses, and the typical prediction error (Root MSE about Nu 921) is large. Important explanatory variables are missing, which can bias the included coefficients (omitted variable bias); the relationship may also be non-linear (e.g. rent or income in logs) and the error variance may differ across households (heteroscedasticity).
Other factors that determine household energy expenses:
1. Household income or total consumption expenditure - richer households own more appliances (refrigerators, heaters, rice cookers, televisions) and use more electricity and LPG.
2. Location (urban/ rural, dzongkhag) and access to grid electricity - urban households pay for electricity and LPG, while many rural households use collected firewood that costs little money, so their cash energy expenses are low.
3. Climate and altitude - households in cold, high-altitude areas need much more energy for space heating in winter (bukhari, electric heaters).
Other factors: type of fuel used for cooking and heating, dwelling size and type, number of rooms, the electricity tariff structure (e.g. subsidised low-consumption blocks), and the education and occupation of the household head. Adding such variables (and dummy variables for region) would improve the model.', null, '[{"point": "Not well specified: R² = 0.094 - only about 9% of variation explained; important variables omitted (omitted variable bias); possible non-linearity/ heteroscedasticity (Root MSE 921 large); significant coefficients due to large n", "marks": 4}, {"point": "Three other factors explained (2 each), e.g. household income/ consumption, urban/ rural location and access to grid electricity, climate/ altitude (heating needs), type of fuel (electricity, LPG, firewood, kerosene), number and type of appliances, dwelling size/ type, electricity tariff (free lifeline units), education/ occupation of head", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Statistics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2021-case2', 4, null, null, (select id from public.specialisations where code = 'statistics'), '/papers/me/tech3-stat-2021-stata-regression.png')
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is a NON-SAMPLING error rather than a sampling error?', null, 'Non-response, poor questionnaires, interviewer and processing errors are non-sampling errors (they bias results even in a census); the other options describe random sampling error, which falls as n increases.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Different estimates from two random samples of the same population', false, 1), ('B', 'A larger standard error because the sample is small', false, 2), ('C', 'Selected households refusing to answer the survey (non-response)', true, 3), ('D', 'Chance differences between the sample and the population', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A scatter plot of fertiliser use (kg) against maize yield for 40 farms shows the points rising from lower left to upper right and lying close to a straight line; the correlation coefficient is r = 0.92. How do you interpret the relationship?', null, 'r = 0.92 is close to +1: a strong positive linear relationship (higher fertiliser use goes with higher yield), though correlation alone does not prove causation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'No relationship', false, 1), ('B', 'Weak negative linear relationship', false, 2), ('C', 'Moderate positive linear relationship', false, 3), ('D', 'Strong positive linear relationship', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a chi-square goodness-of-fit test with 6 categories, the expected frequencies come from a Poisson distribution whose mean was estimated from the sample. How many degrees of freedom does the test have?', null, 'df = k - 1 - m = 6 - 1 - 1 = 4, where m = 1 parameter (the Poisson mean) was estimated from the data.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '3', false, 1), ('B', '4', true, 2), ('C', '6', false, 3), ('D', '5', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Monthly sales of product X have a mean of Nu 50,000 and a standard deviation of Nu 4,650 (CV = 9.3%); sales of product Y have a mean of Nu 80,000 and a standard deviation of Nu 7,120 (CV = 8.9%). Which statement is correct?', null, 'CV = SD/mean x 100 compares relative variability: 9.3% > 8.9%, so X''s sales are slightly less consistent; the CV says nothing about which product sells more.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The CV shows that X has higher average sales than Y', false, 1), ('B', 'Both products are equally consistent', false, 2), ('C', 'Sales of X are relatively more variable (less consistent) than sales of Y', true, 3), ('D', 'Sales of Y are relatively more variable than sales of X', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Independent random samples are drawn: 8 observations from population A (σ = 3) and 7 observations from population B (σ = 5). What is the standard error of the difference between the sample means, x̄A - x̄B?', null, 'SE = √(σA²/nA + σB²/nB) = √(9/8 + 25/7) = √(1.125 + 3.571) = √4.696 ≈ 2.17 (4.70 is the variance, not the standard error).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'About 4.70', false, 1), ('B', 'About 2.17', true, 2), ('C', 'About 2.95', false, 3), ('D', 'About 1.51', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'For two positive numbers, the arithmetic mean is 25 and the harmonic mean is 16. What is their geometric mean?', null, 'For two positive numbers GM² = AM x HM = 25 x 16 = 400, so GM = 20 (the numbers are 40 and 10); note AM ≥ GM ≥ HM.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '20', true, 1), ('B', '41', false, 2), ('C', '20.5', false, 3), ('D', '9', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
commit;

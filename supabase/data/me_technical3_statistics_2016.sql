-- ME Paper III (Technical, Statistics): BCSE 2016, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'statistics', 'Statistics' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'statistics') is null then raise exception 'unknown specialisation statistics'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is not a method applied in collecting primary data?', null, 'Published sources give secondary data; interviews, correspondents and mailed questionnaires collect primary data.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Statistics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Information from correspondents', false, 1), ('B', 'Mailed questionnaire method', false, 2), ('C', 'Information from published sources', true, 3), ('D', 'Direct personal interviews', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The mean of a distribution is 23, the median is 24 and the mode is 25. It is most likely that the distribution is', null, 'Mean (23) < median (24) < mode (25): the long tail is to the left, so the distribution is negatively skewed.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Statistics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Symmetric', false, 1), ('B', 'Negatively skewed', true, 2), ('C', 'Positively skewed', false, 3), ('D', 'Asymptotic', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A chance variation in an observation process is', null, 'Chance (unpredictable) variation in observations is random error; measurement and instrument errors can be systematic.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Statistics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Dispersion', false, 1), ('B', 'Random error', true, 2), ('C', 'Measurement error', false, 3), ('D', 'Instrument error', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following would be most likely to produce selection bias in a survey?', null, 'Sampling only college students leaves out most of the population of interest (undercoverage), a selection bias; a is response (wording) bias and b is non-response.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Statistics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Only receiving responses from half of the people in the sample.', false, 1), ('B', 'Conducting interviews by telephone instead of in person.', false, 2), ('C', 'Using a random sample of students at a college to estimate the proportion of people who think the legal drinking age should be lowered.', true, 3), ('D', 'Using questions with biased wording.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A chi-square test involves a set of counts called "expected counts". What are the expected counts?', null, 'Expected counts are the counts we would expect if the null hypothesis were true.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Statistics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The actual counts that did occur in the observed data.', false, 1), ('B', 'The long-run counts that would be expected if the observed counts are representative.', false, 2), ('C', 'Hypothetical counts that would occur if the alternative hypothesis were true.', false, 3), ('D', 'Hypothetical counts that would occur if the null hypothesis were true.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is not a component of a time series?', null, 'The components are secular trend, seasonal, cyclical and irregular (random) variations; ''regular variations'' is not one.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Statistics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Secular trend', false, 1), ('B', 'Cyclical variations', false, 2), ('C', 'Regular variations', true, 3), ('D', 'Seasonal variations', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is not a property of a good estimator?', null, 'A good estimator is unbiased, consistent, efficient and sufficient; biasedness is not a desirable property.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Statistics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Sufficiency', false, 1), ('B', 'Efficiency', false, 2), ('C', 'Biasedness', true, 3), ('D', 'Consistency', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following statement(s) is or are true?
I. All variables can be classified as quantitative or categorical variables.
II. Categorical variables can be continuous variables.
III. Quantitative variables can be discrete variables.', null, 'Every variable is quantitative or categorical (I true); categorical variables are not continuous (II false); quantitative variables can be discrete, e.g. counts (III true).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Statistics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'I and III', true, 1), ('B', 'III only', false, 2), ('C', 'I only', false, 3), ('D', 'II only', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following statement(s) is or are true?
I. The mean of a population is denoted by x.
II. Sample size is never bigger than population size.
III. The population mean is a statistic.', null, 'The population mean is μ, not x (I false); a sample is part of the population so it cannot be larger (II true); the population mean is a parameter (III false).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Statistics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'I only', false, 1), ('B', 'None of the above', false, 2), ('C', 'III only', false, 3), ('D', 'II only', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In hypothesis testing, which of the following statements is always true?', null, 'The p-value is the probability, under H0, of a result at least as extreme as the one observed; it may be above or below alpha.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Statistics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The p-value is greater than the significance level.', false, 1), ('B', 'The p-value is a probability.', true, 2), ('C', 'The p-value is computed from the significance level.', false, 3), ('D', 'The p-value is a test statistic.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is not true about probability?', null, 'P(A and B both occur) is the probability of the intersection, not the union.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Statistics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Two events are mutually exclusive or disjoint if they cannot occur at the same time.', false, 1), ('B', 'If the occurrence of event A changes the probability of event B, then events A and B are dependent.', false, 2), ('C', 'The probability that event A occurs, given that event B has occurred, is called a conditional probability.', false, 3), ('D', 'The probability that events A and B both occur is the probability of the union of A and B.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is not true about the standard error?', null, 'The standard error is the standard deviation of a sampling distribution and is estimated from sample statistics; d reverses this, so it is not true.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Statistics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'It is identical to the standard deviation, except that it uses parameters while the standard deviation uses statistics.', true, 1), ('B', 'It is used to test the null hypothesis about the population parameter(s).', false, 2), ('C', 'It is used to construct confidence intervals.', false, 3), ('D', 'It is used to measure the spread of values of a statistic about the expected value of that statistic.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If the mean is 25 and the standard deviation is 5, then the C.V. (coefficient of variation) is', null, 'CV = SD / mean x 100 = 5/25 x 100 = 20%.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Statistics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '25%', false, 1), ('B', '500%', false, 2), ('C', '5%', false, 3), ('D', '20%', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The second moment about the mean is the', null, 'The second central moment E(X - μ)² is the variance.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Statistics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mean', false, 1), ('B', 'Standard deviation', false, 2), ('C', 'Coefficient of variation', false, 3), ('D', 'Variance', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Whenever using the t distribution in estimation, we must assume that', null, 'The t distribution for a mean assumes the population is (approximately) normal, with σ unknown.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Statistics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the population is approximately normal.', true, 1), ('B', 'the sampling distribution is approximately normal.', false, 2), ('C', 'the finite population correction factor is necessary.', false, 3), ('D', 'the sample size is at least 30.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The ANOVA procedure is a statistical approach for determining whether or not', null, 'ANOVA tests whether the means of two or more populations (treatments) are equal, using sample data.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Statistics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the means of more than two samples are equal.', false, 1), ('B', 'the means of two or more populations are equal.', true, 2), ('C', 'the means of two or more samples are equal.', false, 3), ('D', 'the means of two samples are equal.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is not a property of a binomial experiment?', null, 'In a binomial experiment the probability of success stays the same on every trial.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Statistics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Each outcome can be referred to as a success or a failure.', false, 1), ('B', 'The experiment consists of a sequence of n identical trials.', false, 2), ('C', 'The probabilities of the two outcomes can change from one trial to the next.', true, 3), ('D', 'The trials are independent.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Convenience sampling is an example of', null, 'Convenience sampling does not give every unit a known chance of selection: it is non-probability sampling.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Statistics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Non-probabilistic sampling', true, 1), ('B', 'Stratified sampling', false, 2), ('C', 'Cluster sampling', false, 3), ('D', 'Probabilistic sampling', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The level of significance is the', null, 'The significance level α is the maximum probability of a Type I error the researcher accepts.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Statistics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'same as the confidence coefficient.', false, 1), ('B', 'maximum allowable probability of Type I error.', true, 2), ('C', 'maximum allowable probability of Type II error.', false, 3), ('D', 'same as the p-value.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the distinction between a population parameter and a sample statistic?', null, 'A statistic varies from sample to sample; the parameter is a fixed (usually unknown) value.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Statistics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A sample statistic changes each time you try to measure it, but a population parameter remains fixed.', true, 1), ('B', 'The true value of a sample statistic can never be known but the true value of a population parameter can be known.', false, 2), ('C', 'A population parameter changes each time you try to measure it, but a sample statistic remains fixed across samples.', false, 3), ('D', 'A population parameter is only based on conceptual measurements, but a sample statistic is based on a combination of real and conceptual measurements.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Two types of errors associated with hypothesis testing are Type I and Type II. A Type II error is committed when', null, 'A Type II error is failing to reject H0 when H0 is false.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Statistics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'we reject a null hypothesis when it is true.', false, 1), ('B', 'we reject the null hypothesis whilst the alternative hypothesis is true.', false, 2), ('C', 'None of the above.', false, 3), ('D', 'we fail to reject a null hypothesis when it is not true.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Parametric tests, unlike non-parametric tests, make certain assumptions about', null, 'Parametric tests assume a form for the population distribution (e.g. normality); non-parametric tests do not.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Statistics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'All of the above', false, 1), ('B', 'The underlying distribution', true, 2), ('C', 'The population size', false, 3), ('D', 'The sample size', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Consumer Price Index (CPI) falls in the category of', null, 'The CPI is a weighted aggregate index of the prices of a basket of many goods and services, not a simple (single-item) index.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Statistics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'An aggregate index', true, 1), ('B', 'None of the above', false, 2), ('C', 'An inflationary index', false, 3), ('D', 'A simple index', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In forecasting, another name for the regression method is the', null, 'Regression forecasting explains the variable by other (causal/ associative) variables, so it is called the causal method.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Statistics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Causal method', true, 1), ('B', 'Linear method', false, 2), ('C', 'Time series method', false, 3), ('D', 'Univariate method', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Two events are mutually exclusive if', null, 'Mutually exclusive events cannot occur together: P(A and B) = 0.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Statistics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'they are exclusively connected.', false, 1), ('B', 'they exclusively include mutuality.', false, 2), ('C', 'they cannot occur together.', true, 3), ('D', 'they occur simultaneously.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The mean of the sample means is', null, 'E(X̄) = μ: the mean of the sampling distribution of the mean equals the population mean (unbiased).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Statistics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'a biased estimator of the population.', false, 1), ('B', 'an unbiased estimator of the population variance.', false, 2), ('C', 'an unbiased estimator of the population mean.', true, 3), ('D', 'All of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The most commonly used formula to describe a linear relationship is', null, 'A straight line ŷ = b0 + b1x; the others contain squared or cubed terms (curvilinear).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Statistics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ŷ = b0 + b1x + b2x³', false, 1), ('B', 'ŷ = b0 + b1x²', false, 2), ('C', 'ŷ = b0 + b1x + b2x²', false, 3), ('D', 'ŷ = b0 + b1x', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'For the chi-square test to be effective, the expected value for each cell in the contingency table has to be at least', null, 'The usual rule is an expected count of at least 5 in each cell.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Statistics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '3', false, 1), ('B', '5', true, 2), ('C', '10', false, 3), ('D', '30', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Ten pairs of piglets were selected to test the effect of a vitamin supplement on early growth. The piglets in each pair were siblings of high birth weight. One piglet in each pair was given the supplement and the other was not. After two months, the weight of each piglet was recorded. The researcher would like to test the research hypothesis that the supplement increases the growth rate of piglets against the null hypothesis that it has no effect. The most appropriate test would be', null, 'The piglets are matched sibling pairs, so the differences within pairs are analysed with a paired t-test (one-sided here).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Statistics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The Student t-test for two independent samples', false, 1), ('B', 'The paired-sample Student t-test', true, 2), ('C', 'The chi-squared test of homogeneity', false, 3), ('D', 'The normal test', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Consider the data set {52, 55, 58, 59, 63, 66, 68, 70, 74, 83, 87, 88, 89, 90, 91, 92, 93, 95, 99}. Draw a stem-and-leaf plot of this data set.', 'Stem (tens) | Leaf (units)
5 | 2 5 8 9
6 | 3 6 8
7 | 0 4
8 | 3 7 8 9
9 | 0 1 2 3 5 9
Key: 5 | 2 means 52. All 19 values appear (4 + 3 + 2 + 4 + 6 = 19), leaves in increasing order and evenly spaced so the plot works like a histogram on its side. Shape: the 90s row is the longest; the data bunch in the 80s and 90s with a tail towards the lower values (left-skewed); median = 10th value = 83.', null, '[{"point": "Stems 5 to 9 (tens) with leaves (units) in order: 5 | 2 5 8 9; 6 | 3 6 8; 7 | 0 4; 8 | 3 7 8 9; 9 | 0 1 2 3 5 9", "marks": 3}, {"point": "Key/legend (e.g. 5 | 2 = 52) and all 19 values shown, leaves aligned", "marks": 1}, {"point": "Brief comment on shape (most values in the 80s and 90s, left-skewed)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Statistics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Consider the data set {5, 6, 7, 10, 12}. Compute the sum of squares of this data set. [Hint: SS = Σx² = Σ(X - X̄)², where x = X - X̄]', 'Mean X̄ = (5 + 6 + 7 + 10 + 12)/5 = 40/5 = 8.
Deviations x = X - X̄: -3, -2, -1, 2, 4 (they sum to 0).
Squared deviations: 9, 4, 1, 4, 16.
SS = Σ(X - X̄)² = 9 + 4 + 1 + 4 + 16 = 34.
Check with the computational formula: ΣX² = 25 + 36 + 49 + 100 + 144 = 354; SS = ΣX² - (ΣX)²/n = 354 - 1600/5 = 354 - 320 = 34.', null, '[{"point": "Mean X̄ = 40/5 = 8", "marks": 1}, {"point": "Deviations -3, -2, -1, 2, 4 (sum 0)", "marks": 1.5}, {"point": "Squares 9, 4, 1, 4, 16", "marks": 1.5}, {"point": "SS = 34 (check: ΣX² - (ΣX)²/n = 354 - 320 = 34)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Statistics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What is a Completely Randomized Design? Explain with an example.', 'A Completely Randomized Design (CRD) is the simplest experimental design: the treatments are allocated to the experimental units completely at random, so that every unit has an equal chance of receiving any treatment. There is no blocking or grouping of units, so it is used when the experimental units are homogeneous (e.g. in a laboratory or greenhouse). It allows any number of treatments and equal or unequal replications, and the data are analysed by one-way ANOVA (total variation = between treatments + error; error df = N - t). It is simple and flexible but less precise when units vary.
Example: to compare four rice fertilisers A, B, C and D, a researcher takes 20 similar pots, numbers them 1-20 and uses random numbers (or a lottery) to assign each fertiliser to 5 pots. Yields are recorded and a one-way ANOVA F-test (with 3 and 16 df) checks whether the mean yields of the four fertilisers differ.', null, '[{"point": "Definition: treatments allocated to experimental units entirely at random (each unit equally likely to get any treatment); no blocking", "marks": 2}, {"point": "Features/conditions: homogeneous units, any number of treatments and replications (equal or unequal), analysed by one-way ANOVA; error df = N - t", "marks": 1}, {"point": "A suitable worked example (e.g. 4 fertilisers on 20 similar plots, 5 plots each by lottery, compare mean yields by one-way ANOVA)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Statistics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Explain Type I and Type II errors in testing of a hypothesis.', 'In a test we decide either to reject H0 or not to reject it, and H0 is either true or false, so two kinds of wrong decision are possible.
Type I error: rejecting the null hypothesis when it is actually true (a ''false alarm''). Its probability is α, the level of significance, fixed by the researcher (e.g. 0.05).
Type II error: failing to reject (accepting) the null hypothesis when it is actually false (a ''missed effect''). Its probability is β; 1 - β is the power of the test.
Example: H0 ''the new drug is no better than the old one''. A Type I error is concluding the drug works when it does not; a Type II error is concluding it does not work when it does.
For a fixed sample size, reducing α increases β; both can be reduced only by increasing the sample size (or a more efficient design).', null, '[{"point": "Type I error: rejecting H0 when it is true; probability α (level of significance)", "marks": 2}, {"point": "Type II error: failing to reject (accepting) H0 when it is false; probability β; power = 1 - β", "marks": 2}, {"point": "Example or table of decisions, and trade-off (lowering α raises β for fixed n; larger n reduces both)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Statistics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Research proposal on alcohol abuse
Assume that there is a fund available to conduct a study on alcohol abuse. Your task is to come up with a good proposal. You may use the following structure when writing your proposal: Title [3 marks]; Background information/ brief summary of existing literature [10 marks]; The hypothesis and the objectives [8 marks]; Methodology (e.g. techniques, sample size, target population and data analysis) [20 marks]; Ethical considerations [4 marks]; Dissemination plan [5 marks].

a) Write a suitable title for your proposal. (3 marks)', 'Example: "Prevalence and determinants of harmful alcohol use among adults aged 18-69 years in Bhutan, 2017: a nationwide cross-sectional household survey". A good title is short and specific: it names the outcome (harmful alcohol use), the population (adults 18-69), the place (Bhutan, or a named dzongkhag) and the design/ time.', null, '[{"point": "Clear, specific title naming the topic (alcohol use/ abuse), population, place and time (and design)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Statistics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2016-case1', 1, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Research proposal on alcohol abuse
Assume that there is a fund available to conduct a study on alcohol abuse. Your task is to come up with a good proposal. You may use the following structure when writing your proposal: Title [3 marks]; Background information/ brief summary of existing literature [10 marks]; The hypothesis and the objectives [8 marks]; Methodology (e.g. techniques, sample size, target population and data analysis) [20 marks]; Ethical considerations [4 marks]; Dissemination plan [5 marks].

b) Write the background information and a brief summary of existing literature. (10 marks)', 'Alcohol is one of the leading public health and social problems. Harmful drinking causes liver disease (alcohol-related liver disease is regularly reported among the leading causes of death in Ministry of Health reports), injuries and road accidents, domestic violence, family breakdown, school drop-out, poverty and lost productivity. In Bhutan alcohol is socially and culturally accepted: home-brewed ara and bangchang are offered at rituals and festivals, and drinking often starts young.
Existing evidence: national surveys such as the WHO STEPS survey of non-communicable disease risk factors and the Ministry of Health''s Annual Health Bulletin report the share of current and heavy drinkers and the alcohol-related disease burden (quote the latest figures); the government has responded with alcohol control measures (taxes, licensing and sale hours, drink-driving rules). International literature (WHO Global status report on alcohol and health) links harmful use to age, sex, income, occupation, peer influence and availability, and shows that price, availability and marketing controls work.
Gap and rationale: up-to-date, representative data on patterns of harmful drinking by age, sex, region and occupation, and on its determinants, are limited. This study will provide them so that the Ministry of Health and other agencies can target prevention and treatment services.', null, '[{"point": "Problem statement: alcohol as a public health and social problem (liver disease, injuries, road accidents, violence, poverty, productivity); cultural acceptance of home-brewed alcohol (ara, bangchang)", "marks": 4}, {"point": "What is already known: national surveys/ health reports (e.g. Annual Health Bulletin, WHO STEPS survey), policies (e.g. alcohol control policy, taxes, licensing) and international evidence (WHO)", "marks": 3}, {"point": "Gap and rationale: what is not known (e.g. drinking patterns by age/ region, determinants, effect of policy), why this study is needed and how results will be used", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Statistics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2016-case1', 2, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Research proposal on alcohol abuse
Assume that there is a fund available to conduct a study on alcohol abuse. Your task is to come up with a good proposal. You may use the following structure when writing your proposal: Title [3 marks]; Background information/ brief summary of existing literature [10 marks]; The hypothesis and the objectives [8 marks]; Methodology (e.g. techniques, sample size, target population and data analysis) [20 marks]; Ethical considerations [4 marks]; Dissemination plan [5 marks].

c) State the hypotheses and the objectives of the study. (8 marks)', 'General objective: to estimate the prevalence of harmful alcohol use among adults (18-69 years) in Bhutan and identify the factors associated with it.
Specific objectives: 1. To estimate the prevalence of current drinking, heavy episodic (binge) drinking and alcohol use disorders (e.g. by AUDIT score) by sex, age group, urban/ rural residence and dzongkhag. 2. To identify socio-demographic and economic factors (age, sex, education, income, occupation, marital status) associated with harmful drinking. 3. To describe the health and social consequences reported by drinkers and their use of treatment services. 4. To assess awareness of and attitudes towards alcohol control measures.
Hypotheses: H0: there is no association between sex and harmful alcohol use; H1: harmful alcohol use differs between men and women. H0: the prevalence of harmful use is the same in urban and rural areas; H1: it differs. H0: income is not associated with harmful use; H1: it is.', null, '[{"point": "General objective: e.g. to estimate the prevalence and identify determinants of harmful alcohol use", "marks": 2}, {"point": "Specific objectives (at least 3, SMART): prevalence by age/ sex/ region; associated factors; consequences/ health-seeking; awareness of policy", "marks": 3}, {"point": "Testable hypotheses written as H0/ H1 (e.g. H0: no association between sex/ income/ place of residence and harmful drinking; H1: there is an association)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Statistics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2016-case1', 3, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Research proposal on alcohol abuse
Assume that there is a fund available to conduct a study on alcohol abuse. Your task is to come up with a good proposal. You may use the following structure when writing your proposal: Title [3 marks]; Background information/ brief summary of existing literature [10 marks]; The hypothesis and the objectives [8 marks]; Methodology (e.g. techniques, sample size, target population and data analysis) [20 marks]; Ethical considerations [4 marks]; Dissemination plan [5 marks].

d) Describe the methodology: techniques, sample size, target population and data analysis. (20 marks)', 'Design: a nationwide cross-sectional household survey (quantitative), with a small qualitative part (in-depth interviews/ focus groups with drinkers, families and health workers) to explain the numbers.
Target population: Bhutanese adults aged 18-69 years living in private households; excluded: people in institutions and those too ill to answer. Sampling frame: the latest census enumeration areas (EAs) and household listings from the National Statistics Bureau.
Sampling: multi-stage stratified cluster sampling - strata = dzongkhag x urban/ rural; stage 1: EAs selected with probability proportional to size; stage 2: a fixed number of households (e.g. 15) selected by systematic random sampling from a fresh listing; stage 3: one eligible adult per household chosen at random (Kish grid). This gives a representative, roughly self-weighting sample at manageable cost.
Sample size: n0 = z²p(1 - p)/e² = 1.96² x 0.5 x 0.5 / 0.05² = 384 (p = 0.5 gives the largest n when prevalence is unknown; e = 5 percentage points). Allowing a design effect of 2 for clustering gives 768, and 10% non-response gives 768/0.9 ≈ 854, about 860 adults (more if separate estimates by sex or region are needed: n per domain).
Data collection: a structured, pre-tested questionnaire in Dzongkha/ English using standard tools (WHO AUDIT for alcohol use disorders, STEPS alcohol module, background questions); trained enumerators using tablets (CAPI), with supervision, back-checks and range/ consistency checks.
Analysis: data cleaned and weighted (design weights adjusted for non-response); descriptive statistics and prevalence with 95% confidence intervals allowing for the survey design; chi-square tests for associations; multiple logistic regression for the determinants of harmful use (adjusted odds ratios, 95% CI, p < 0.05); qualitative data analysed thematically; software SPSS, Stata or R.', null, '[{"point": "Study design: cross-sectional household survey (quantitative), possibly with qualitative interviews/ FGDs", "marks": 3}, {"point": "Target population, sampling frame (e.g. NSB census enumeration areas/ households), inclusion/ exclusion criteria", "marks": 3}, {"point": "Sampling technique: multi-stage stratified cluster sampling (strata dzongkhag x urban/rural; PPS selection of EAs; systematic selection of households; one adult per household by Kish grid)", "marks": 4}, {"point": "Sample size with formula and working: n = z²p(1-p)/e² = 384 (p = 0.5, e = 0.05), x design effect (e.g. 2) and non-response (e.g. 10%) ≈ 850", "marks": 4}, {"point": "Data collection: structured questionnaire (e.g. WHO AUDIT/ STEPS items), pre-test, trained enumerators, tablets/ CAPI, quality control", "marks": 3}, {"point": "Data analysis: weighting, descriptive statistics and prevalence with 95% CI, chi-square tests, logistic regression (odds ratios), software (SPSS/ Stata/ R)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Statistics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2016-case1', 4, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Research proposal on alcohol abuse
Assume that there is a fund available to conduct a study on alcohol abuse. Your task is to come up with a good proposal. You may use the following structure when writing your proposal: Title [3 marks]; Background information/ brief summary of existing literature [10 marks]; The hypothesis and the objectives [8 marks]; Methodology (e.g. techniques, sample size, target population and data analysis) [20 marks]; Ethical considerations [4 marks]; Dissemination plan [5 marks].

e) Explain the ethical considerations. (4 marks)', '1. Obtain ethical approval from the national health research ethics board (Research Ethics Board of Health) and permission from local authorities before fieldwork. 2. Informed consent: explain the purpose, risks and benefits; participation is voluntary and people may stop at any time. 3. Privacy and confidentiality: interview in private, use ID codes instead of names, store data securely and report only grouped results. 4. Do no harm: alcohol use is sensitive and stigmatised, so ask questions respectfully and give information on, or refer to, counselling and treatment services for respondents with drinking problems.', null, '[{"point": "Ethical approval (e.g. Research Ethics Board of Health) and administrative permission", "marks": 1}, {"point": "Informed, voluntary consent; right to withdraw; assent/ parental consent for minors if included", "marks": 1}, {"point": "Privacy and confidentiality: private interview, anonymised data, secure storage", "marks": 1}, {"point": "Do no harm: sensitive topic, referral of people with alcohol problems to counselling/ treatment, no stigma", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Statistics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2016-case1', 5, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Research proposal on alcohol abuse
Assume that there is a fund available to conduct a study on alcohol abuse. Your task is to come up with a good proposal. You may use the following structure when writing your proposal: Title [3 marks]; Background information/ brief summary of existing literature [10 marks]; The hypothesis and the objectives [8 marks]; Methodology (e.g. techniques, sample size, target population and data analysis) [20 marks]; Ethical considerations [4 marks]; Dissemination plan [5 marks].

f) Describe the dissemination plan. (5 marks)', '1. Submit the full report and a short policy brief with key findings and recommendations to the funder, the Ministry of Health and other agencies working on alcohol (e.g. police, local governments). 2. Hold a national dissemination/ validation workshop with stakeholders. 3. Reach the public through plain-language summaries, infographics, newspapers, radio/ TV and social media, and share results with participating communities. 4. Publish in a peer-reviewed journal and present at conferences; archive the anonymised data set for further research.', null, '[{"point": "Report and policy brief to the funder, Ministry of Health and policy makers", "marks": 2}, {"point": "Validation/ dissemination workshop with stakeholders", "marks": 1}, {"point": "Public and community dissemination: media, plain-language summaries, website", "marks": 1}, {"point": "Scientific dissemination: journal article, conferences; anonymised data archived", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Statistics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2016-case1', 6, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C1Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Comparing two groups of IQ scores
From appropriately selected samples, two sets of IQ scores are obtained. For group 1, X̄ = 104, S = 10 and n = 16; for group 2, X̄ = 112, S = 8 and n = 14. At the 5% significance level, is there a significant difference between the two groups? Show all the steps to support your answer. (A t table is given with the case.)

a) Answer this step of the test. State the null and alternative hypotheses, the test to be used and its assumptions. (8 marks)', 'H0: μ1 = μ2 (no difference between the mean IQ of the two groups); H1: μ1 ≠ μ2 (the means differ). Two-tailed test at α = 0.05, since the question asks only whether there is a difference.
Test: the two-independent-samples (pooled-variance) Student t-test, because the population standard deviations are unknown and the samples are small (16 and 14).
Assumptions: the two samples are independent random samples; IQ scores are approximately normally distributed in each population; the two population variances are equal (sample variances 100 and 64, ratio 1.56 - well below the critical F(15, 13) ≈ 3.05 at the 5% level, so the assumption is reasonable).', null, '[{"point": "H0: μ1 = μ2; H1: μ1 ≠ μ2 (two-tailed, α = 0.05)", "marks": 3}, {"point": "Test: two independent samples t-test (σ unknown, small samples)", "marks": 2}, {"point": "Assumptions: independent random samples, populations approximately normal, equal population variances (S² 100 and 64, ratio 1.56 - reasonable; F-test not significant)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Statistics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2016-case2', 1, null, null, (select id from public.specialisations where code = 'statistics'), '/papers/me/tech3-statistics-2016-t-table.png')
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Comparing two groups of IQ scores
From appropriately selected samples, two sets of IQ scores are obtained. For group 1, X̄ = 104, S = 10 and n = 16; for group 2, X̄ = 112, S = 8 and n = 14. At the 5% significance level, is there a significant difference between the two groups? Show all the steps to support your answer. (A t table is given with the case.)

b) Answer this step of the test. Calculate the pooled variance and the standard error of the difference between the means. (12 marks)', 'Pooled variance: sp² = [(n1 - 1)S1² + (n2 - 1)S2²] / (n1 + n2 - 2) = (15 x 10² + 13 x 8²) / (16 + 14 - 2) = (1500 + 832)/28 = 2332/28 = 83.29, so sp = √83.29 = 9.13.
Standard error of (X̄1 - X̄2): SE = sp √(1/n1 + 1/n2) = 9.13 x √(1/16 + 1/14) = 9.13 x √(0.0625 + 0.0714) = 9.13 x √0.1339 = 9.13 x 0.366 = 3.34.', null, '[{"point": "Pooled variance formula sp² = [(n1-1)S1² + (n2-1)S2²]/(n1+n2-2)", "marks": 3}, {"point": "sp² = (15 x 100 + 13 x 64)/28 = 2332/28 = 83.29; sp = 9.13", "marks": 4}, {"point": "SE = sp √(1/n1 + 1/n2) = 9.13 x √(1/16 + 1/14) = 9.13 x 0.366 = 3.34", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Statistics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2016-case2', 2, null, null, (select id from public.specialisations where code = 'statistics'), '/papers/me/tech3-statistics-2016-t-table.png')
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Comparing two groups of IQ scores
From appropriately selected samples, two sets of IQ scores are obtained. For group 1, X̄ = 104, S = 10 and n = 16; for group 2, X̄ = 112, S = 8 and n = 14. At the 5% significance level, is there a significant difference between the two groups? Show all the steps to support your answer. (A t table is given with the case.)

c) Answer this step of the test. Calculate the test statistic. (10 marks)', 't = [(X̄1 - X̄2) - (μ1 - μ2)] / SE, with μ1 - μ2 = 0 under H0. X̄1 - X̄2 = 104 - 112 = -8. t = -8 / 3.34 = -2.40 (|t| ≈ 2.40).', null, '[{"point": "Formula t = (X̄1 - X̄2) / SE (difference under H0 = 0)", "marks": 3}, {"point": "Difference X̄1 - X̄2 = 104 - 112 = -8", "marks": 2}, {"point": "t = -8/3.34 = -2.40 (|t| = 2.40)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Statistics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2016-case2', 3, null, null, (select id from public.specialisations where code = 'statistics'), '/papers/me/tech3-statistics-2016-t-table.png')
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Comparing two groups of IQ scores
From appropriately selected samples, two sets of IQ scores are obtained. For group 1, X̄ = 104, S = 10 and n = 16; for group 2, X̄ = 112, S = 8 and n = 14. At the 5% significance level, is there a significant difference between the two groups? Show all the steps to support your answer. (A t table is given with the case.)

d) Answer this step of the test. State the degrees of freedom and find the critical value from the t table. (8 marks)', 'Degrees of freedom = n1 + n2 - 2 = 16 + 14 - 2 = 28. For a two-tailed test at α = 0.05 (0.025 in each tail, column t.975), the t table gives t(0.025, 28) = 2.048. Rejection region: reject H0 if t < -2.048 or t > 2.048.', null, '[{"point": "df = n1 + n2 - 2 = 16 + 14 - 2 = 28", "marks": 3}, {"point": "Two-tailed α = 0.05 (t.975 column): critical value 2.048", "marks": 3}, {"point": "Rejection region: |t| > 2.048 (t < -2.048 or t > 2.048)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Statistics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2016-case2', 4, null, null, (select id from public.specialisations where code = 'statistics'), '/papers/me/tech3-statistics-2016-t-table.png')
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Comparing two groups of IQ scores
From appropriately selected samples, two sets of IQ scores are obtained. For group 1, X̄ = 104, S = 10 and n = 16; for group 2, X̄ = 112, S = 8 and n = 14. At the 5% significance level, is there a significant difference between the two groups? Show all the steps to support your answer. (A t table is given with the case.)

e) Answer this step of the test. Make the decision and state the conclusion in plain words. Comment on the p-value and on what would change if the variances were not assumed equal. (12 marks)', 'Decision: the calculated |t| = 2.40 is greater than the critical value 2.048 (t = -2.40 lies in the lower rejection region), so we reject H0 at the 5% level.
p-value: for df = 28, 2.40 lies between 2.048 (two-tailed 0.05) and 2.467 (two-tailed 0.02), so 0.02 < p < 0.05 (exact p ≈ 0.024), less than 0.05.
Conclusion: there is a statistically significant difference between the mean IQ scores of the two groups; group 2 (mean 112) scores on average about 8 points higher than group 1 (mean 104). A 95% confidence interval for μ1 - μ2 is -8 ± 2.048 x 3.34 = -8 ± 6.84 = (-14.8, -1.2), which does not contain 0 - consistent with rejecting H0.
Unequal variances (Welch test): SE = √(100/16 + 64/14) = √(6.25 + 4.57) = 3.29, t = -8/3.29 = -2.43 with about 28 df, so the decision is the same; the conclusion does not depend on the equal-variance assumption.', null, '[{"point": "Decision: |t| = 2.40 > 2.048, t falls in the rejection region: reject H0", "marks": 3}, {"point": "p-value: between 0.02 and 0.05 (≈ 0.024; table: 2.40 lies between 2.048 and 2.467 for df 28) < 0.05", "marks": 3}, {"point": "Conclusion in plain words: significant difference; group 2''s mean IQ (112) is higher than group 1''s (104) by about 8 points", "marks": 3}, {"point": "Welch (unequal variances) check: SE = √(100/16 + 64/14) = 3.29, t = -2.43, df ≈ 28 - same decision; 95% CI for difference -8 ± 2.048 x 3.34 = (-14.8, -1.2) excludes 0", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Statistics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2016-case2', 5, null, null, (select id from public.specialisations where code = 'statistics'), '/papers/me/tech3-statistics-2016-t-table.png')
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a sign test for a single median, the null hypothesis is that', null, 'The sign test uses only the signs (+ or -) of the differences from the hypothesised median: under H0, P(+) = P(-) = 0.5. The signed-rank sums belong to the Wilcoxon test.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the population median equals the hypothesised value, so each observation is equally likely to fall above or below it', true, 1), ('B', 'the population variance equals the hypothesised value', false, 2), ('C', 'the ranks of the positive and negative differences have equal sums', false, 3), ('D', 'the population mean equals the hypothesised value', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
commit;

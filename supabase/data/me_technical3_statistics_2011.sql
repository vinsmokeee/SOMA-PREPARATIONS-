-- ME Paper III (Technical, Statistics): BCSE 2011, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'statistics', 'Statistics' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'statistics') is null then raise exception 'unknown specialisation statistics'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A variable that can be ordered or ranked (e.g., excellent, good, fair) is called', null, 'Categories with a natural order (excellent, good, fair) are measured on an ordinal scale.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Statistics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ordinal', true, 1), ('B', 'Continuous', false, 2), ('C', 'Discrete', false, 3), ('D', 'Nominal', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following measures of central tendency is affected by extreme values?', null, 'The mean uses every value, so an extreme value pulls it; the median and mode are resistant to outliers.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Statistics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mode', false, 1), ('B', 'Median', false, 2), ('C', 'All of the above', false, 3), ('D', 'Mean', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A distribution is left skewed when', null, 'In a left (negatively) skewed distribution the long left tail pulls the mean below the median.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Statistics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mean is equal to median', false, 1), ('B', 'Mean is greater than median', false, 2), ('C', 'Mean is less than median', true, 3), ('D', 'None of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Z score can be used to determine if a particular value is an outlier. If the mean is 5 and standard deviation is 3, what is the Z score for the value 20?', null, 'z = (x - mean)/SD = (20 - 5)/3 = 5; a value 5 SDs from the mean is an outlier.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Statistics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1.3', false, 1), ('B', '3.4', false, 2), ('C', '5', true, 3), ('D', '1', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'From a sample of 10 children, Σx/n = 5 and Σx² = 500. The standard deviation of their age in years (using the maximum likelihood estimator) is', null, 'MLE variance = Σx²/n - x̄² = 500/10 - 5² = 50 - 25 = 25, so SD = 5.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Statistics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '5', true, 1), ('B', '25', false, 2), ('C', '2.2', false, 3), ('D', '10.5', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If P(X = 0) = 1/2 and P(X = 1) = 1/2, what is the expected value of X?', null, 'E(X) = 0 x 1/2 + 1 x 1/2 = 1/2.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Statistics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1/2', true, 1), ('B', '2/3', false, 2), ('C', '1', false, 3), ('D', '0', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is useful for visually identifying the outlier?', null, 'Q-Q plots, box plots and histograms all show values lying far from the rest.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Statistics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Normal (Q-Q) plot', false, 1), ('B', 'Box plot', false, 2), ('C', 'Histogram', false, 3), ('D', 'All of the above', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Shop A and shop B sell the same good at different prices but their standard deviations are exactly equal. You used a statistic, the coefficient of variation (C.V.), and found that shop A''s C.V. = 10 and shop B''s C.V. = 5. Which of the following statements is true?', null, 'C.V. = SD/mean x 100; with equal SDs, shop A''s larger C.V. means more variation relative to its mean (its mean is lower).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Statistics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Shop A and shop B have same variation', false, 1), ('B', 'None of the above', false, 2), ('C', 'Shop A is less variable than shop B', false, 3), ('D', 'Shop A is more variable than shop B', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is an example of a continuous distribution?', null, 'The exponential distribution is continuous; binomial, geometric and Poisson are discrete.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Statistics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Poisson', false, 1), ('B', 'Exponential', true, 2), ('C', 'Geometric', false, 3), ('D', 'Binomial', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An absent-minded person has 10 keys. One of the keys is for the main door. One night when he arrives at his apartment, he selects a key at random. If it doesn''t work, he replaces the key and selects at random from the 10 keys until he finally finds the right key. If X = the number of attempts the person makes, what is the probability distribution of X?', null, 'Independent trials with replacement, each with success probability 1/10, counting trials until the first success: geometric distribution.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Statistics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Binomial distribution', false, 1), ('B', 'Geometric distribution', true, 2), ('C', 'Multinomial distribution', false, 3), ('D', 'Poisson distribution', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a binomial experiment, there are only two outcomes, either "success" or "failure". If the probability of "success" is 0.6, what is the probability of "failure"?', null, 'P(failure) = 1 - P(success) = 1 - 0.6 = 0.4.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Statistics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0.4', true, 1), ('B', '0.6', false, 2), ('C', '1', false, 3), ('D', '0', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is an unbiased estimator?', null, 'An estimator is unbiased when its expected value equals the parameter it estimates, E(θ̂) = θ.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Statistics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mean squared error is small', false, 1), ('B', 'Variance of the estimator is big', false, 2), ('C', 'Variance of the estimator is small', false, 3), ('D', 'Expected value of the estimator is equal to the parameter value', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Suppose that newspaper A reports the mean working hours of its employees is 10 hours with standard error of 1 hour, while newspaper B reports the mean working hours of its employees is 10 hours with standard error of 2 hours. Which of the following is true?', null, 'A smaller standard error means a more precise estimate.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Statistics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Both newspapers are equally precise', false, 1), ('B', 'Newspaper A''s reporting is more precise', true, 2), ('C', 'Newspaper B''s reporting is more precise', false, 3), ('D', 'None of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is true about sampling error?', null, 'Sampling error is the difference between a sample estimate and the true population value caused by studying only a sample; bias and measurement errors are non-sampling errors.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Statistics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The deviation between the sample estimate and the true parameter value is the sampling error', true, 1), ('B', 'Measurement error is an example of a sampling error', false, 2), ('C', 'Sampling error is usually not reported in probabilistic terms', false, 3), ('D', 'Selection bias is an example of a sampling error', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A probability sample in which population units are partitioned, and then a probability sample of units is taken from each partition. This type of probability sampling is', null, 'Dividing the population into strata (partitions) and sampling from each is stratified random sampling.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Statistics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Systematic sampling', false, 1), ('B', 'Simple random sampling', false, 2), ('C', 'Stratified random sampling', true, 3), ('D', 'Quota sampling', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is false about the correlation coefficient?', null, 'Correlation measures the strength of a linear association, not a causal effect; a value near 0 means a weak linear relationship.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Statistics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Closer to 0, the weaker the causal effect', true, 1), ('B', 'Closer to 1, the stronger the positive linear relationship', false, 2), ('C', 'Ranges between -1 and 1', false, 3), ('D', 'Closer to -1, the stronger the negative linear relationship', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is false about hypothesis tests?', null, 'It is the alternative (research) hypothesis that the researcher seeks evidence for; the null hypothesis is assumed true unless the data reject it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Statistics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Failing to reject null hypothesis does not mean that we accept it as true', false, 1), ('B', 'Null hypothesis is the claim that needs to be proved', true, 2), ('C', 'Alternative hypothesis is the research hypothesis', false, 3), ('D', 'Alternative hypothesis is accepted when null hypothesis is rejected', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A laboratory test shows that a person has a disease when in fact he does not have it. In this case, the test', null, 'Rejecting a true null hypothesis (declaring disease in a healthy person - a false positive) is a Type I error.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Statistics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Decreases the power', false, 1), ('B', 'Increases the power', false, 2), ('C', 'Makes Type II error', false, 3), ('D', 'Makes Type I error', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If the significance level (α) of the test is fixed at 0.05 and the P-value obtained is 0.03, what decision will you make?', null, 'P-value 0.03 < α = 0.05, so reject the null hypothesis.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Statistics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Not reject the null hypothesis', false, 1), ('B', 'Decrease the significance level', false, 2), ('C', 'Reject the null hypothesis', true, 3), ('D', 'Increase the significance level', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Misuses of hypothesis tests are common in practice and should be avoided. All of the following are common misuses, except', null, 'The common misuses include ignoring NON-significant results, hunting for significance, equating statistical with practical significance and using nonrandom data; ignoring significant results is not one of them.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Statistics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ignoring significant results', true, 1), ('B', 'Equating statistical significance with practical significance', false, 2), ('C', 'Hunting for significance', false, 3), ('D', 'Drawing conclusions from nonrandom and observational data', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is false about a confidence interval?', null, 'A confidence interval gives a range of values, not a single point estimate.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Statistics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Stated in terms of level of confidence', false, 1), ('B', 'Never 100% sure', false, 2), ('C', 'Provides a point estimate', true, 3), ('D', 'Provides information about closeness of point estimate to unknown population parameter', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An investigator wants to test two samples, one of boys and one of girls. He wants to know whether the results for girls are significantly more variable than for boys. If the sample size for both boys and girls with their variances are given, which test statistic will be appropriate?', null, 'Comparing two variances uses the F (Fisher''s variance-ratio) test: F = s1²/s2².', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Statistics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Chi-square test', false, 1), ('B', 'Fisher''s test', true, 2), ('C', 'Student''s t-test', false, 3), ('D', 'Sign test', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a simple linear regression Yi = β0 + β1xi + εi, εi is called a random error. Usually all of the following are assumptions made about the random error, except', null, 'The errors are assumed independent, normal, with mean zero and constant (but unknown) variance σ², which is estimated from the residuals.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Statistics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Expected value is zero', false, 1), ('B', 'Known variance', true, 2), ('C', 'Normally distributed', false, 3), ('D', 'Independent and identically distributed', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Design of Experiment is an important field in statistics. An experiment was conducted to evaluate 3 treatments (A, B, C). A total of 10 experimental units with nA = 4, nB = 2, nC = 4 are assigned to the 3 treatments. How many different arrangements are possible in assigning the 3 treatments to the 10 experimental units? (Hint: use the combination formula)', null, 'Number of arrangements = 10!/(4! 2! 4!) = 3,628,800/1,152 = 3,150.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Statistics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '12,600', false, 1), ('B', '1,450', false, 2), ('C', '225', false, 3), ('D', '3,150', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Discuss the measures of central tendency. Give examples.', 'A measure of central tendency is a single value that represents the centre or typical value of a set of data. The three main measures are:
Mean (arithmetic mean): the sum of the values divided by their number, x̄ = Σx/n. Example: the marks 4, 6, 7, 8, 10 have mean 35/5 = 7. It uses every value and is the basis of further analysis, but it is pulled by extreme values (if 10 became 40, the mean would be 13).
Median: the middle value when the data are arranged in order (the average of the two middle values when n is even). Example: for 4, 6, 7, 8, 40 the median is 7. It is not affected by extreme values, so it suits skewed data such as incomes or house rents.
Mode: the value that occurs most often. Example: for shoe sizes 6, 7, 7, 7, 8, 9 the mode is 7. It can be used for nominal data (e.g. the most common blood group) but a data set may have no mode or more than one.
Choice: use the mean for symmetric numeric data, the median for skewed data or data with outliers, and the mode for categorical data. Other means include the weighted, geometric and harmonic means. In a symmetric distribution mean = median = mode; in a right-skewed one mean > median > mode.', null, '[{"point": "Meaning: a single value that represents the centre/ typical value of a data set", "marks": 1}, {"point": "Mean (sum/ n) with example; uses all values, affected by extreme values", "marks": 1.5}, {"point": "Median (middle value of ordered data) with example; resistant to outliers, suits skewed data", "marks": 1.5}, {"point": "Mode (most frequent value) with example; works for nominal data; may be none or several; mention of when to use each (or other means: weighted, geometric, harmonic)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Statistics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Suppose the expenditures of a person, denoted by X, are given by the following probability function.
X: 750, 800, 950, 1000
P(X = x): 0.3, 0.2, 0.3, 0.2

a) Find the person''s expected expenditure. (3 marks)', 'a) E(X) = Σ x P(X = x) = 750 x 0.3 + 800 x 0.2 + 950 x 0.3 + 1000 x 0.2 = 225 + 160 + 285 + 200 = 870 units.', null, '[{"point": "E(X) = Σx P(x) = 750(0.3) + 800(0.2) + 950(0.3) + 1000(0.2) = 225 + 160 + 285 + 200 = 870 units", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Statistics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2011-s2', 1, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Suppose the expenditures of a person, denoted by X, are given by the following probability function.
X: 750, 800, 950, 1000
P(X = x): 0.3, 0.2, 0.3, 0.2

b) If the expenditures were all 1000 units, each with equal probability 0.25, what would the person''s expected expenditure have been? (2 marks)', 'b) If every possible expenditure is 1000 units, E(X) = 1000 x 0.25 + 1000 x 0.25 + 1000 x 0.25 + 1000 x 0.25 = 1000 units: the expected value of a constant is the constant itself. (If the question is read as the four original values each having probability 0.25, E(X) = (750 + 800 + 950 + 1000)/4 = 875 units - accept with working.)', null, '[{"point": "E(X) = 4 x 1000 x 0.25 = 1000 units (the expected value of a constant is the constant)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Statistics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2011-s2', 2, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Describe the Central Limit Theorem and its importance.', 'Central Limit Theorem: if random samples of size n are drawn from any population (whatever its shape) with mean µ and finite standard deviation σ, then as n becomes large the sampling distribution of the sample mean x̄ approaches a normal distribution with mean µ and standard deviation (standard error) σ/√n. In practice n ≥ 30 is usually large enough; if the population itself is normal, x̄ is normal for any n. The same applies to sums and to sample proportions (p̂ is approximately normal when np and n(1 - p) are both at least 5-10).
Importance: (1) it lets us use the normal distribution to make inferences about population means and proportions even when the population is not normal (e.g. skewed incomes); (2) it is the basis of confidence intervals (x̄ ± z σ/√n) and of z and t tests; (3) it shows that larger samples give more precise estimates, because the standard error falls as √n grows, which guides sample size decisions in surveys; (4) it underlies control charts in quality control and many survey estimation methods.', null, '[{"point": "Statement: for random samples of size n from any population with mean µ and finite SD σ, the distribution of the sample mean approaches normal as n grows", "marks": 1.5}, {"point": "Mean of x̄ = µ, standard error = σ/√n; n ≥ 30 usually enough (smaller if population near normal)", "marks": 1.5}, {"point": "Importance: justifies normal-based confidence intervals and z/ t tests for means and proportions even when the population is not normal; basis of sampling theory, quality control, survey estimation", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Statistics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Describe simple random sampling and cluster sampling.', 'Simple random sampling (SRS): each unit of the population - and each possible sample of size n - has an equal chance of being selected. A complete list (sampling frame) of the population is needed, and units are chosen by lottery or random numbers (with or without replacement). Advantages: it is unbiased, simple to understand and the estimates and standard errors are easy to compute. Disadvantages: a complete frame is often not available, the selected units may be widely scattered (costly travel in a country like Bhutan), and small groups may be missed by chance.
Cluster sampling: the population is divided into natural groups or clusters (e.g. villages, census enumeration areas, schools); a random sample of clusters is selected and all units in the selected clusters are surveyed (one-stage), or a sample of units within them (two-stage). Advantages: a frame is needed only for clusters, and fieldwork is concentrated, so cost and time are lower. Disadvantage: units within a cluster tend to be similar, so for the same sample size it is less precise than SRS (design effect > 1) and a larger sample is needed. Example: to survey students'' health, select 20 schools at random and examine every student in them.', null, '[{"point": "Simple random sampling: every unit (and every sample of size n) has an equal chance; needs a complete frame; selection by lottery/ random numbers", "marks": 1.5}, {"point": "SRS pros and cons: unbiased, simple estimation; but needs full frame, sample may be scattered and costly, may miss small groups", "marks": 1}, {"point": "Cluster sampling: population divided into natural groups (villages, EAs, schools); a random sample of clusters selected; all (or a sample of) units in chosen clusters surveyed", "marks": 1.5}, {"point": "Cluster pros and cons: cheaper, frame only of clusters, compact fieldwork; less precise (units in a cluster are alike - design effect), needs larger sample; example", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Statistics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Average annual income of 30-year-old men
A researcher desires to study the average annual income of 30-year-old men in Bhutan. He draws a sample from the 30-year-old men in Thimphu to make his study.

a) Describe the sampled and target population. (6 marks)', 'The target population is all 30-year-old men in Bhutan - the group about whose average annual income the researcher wants to draw conclusions. The sampled population is the group from which the sample was actually drawn: 30-year-old men living in Thimphu. The two differ, because men in the other 19 dzongkhags had no chance of selection.', null, '[{"point": "Target population: all 30-year-old men in Bhutan (the population about which conclusions are wanted)", "marks": 3}, {"point": "Sampled population: 30-year-old men in Thimphu only (the population from which the sample was actually drawn)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Statistics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2011-case1', 1, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Average annual income of 30-year-old men
A researcher desires to study the average annual income of 30-year-old men in Bhutan. He draws a sample from the 30-year-old men in Thimphu to make his study.

b) What kind of sampling does the researcher use? (4 marks)', 'He uses a non-probability sample: a convenience (or judgement) sample taken from one easily reached area, Thimphu. Even if the men within Thimphu were picked at random, the sample is not a probability sample of the target population, because men outside Thimphu had zero chance of being selected.', null, '[{"point": "Non-probability sampling of one area - convenience (judgement) sampling; the sample comes from a single dzongkhag chosen for ease, not a random sample of the whole country", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Statistics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2011-case1', 2, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Average annual income of 30-year-old men
A researcher desires to study the average annual income of 30-year-old men in Bhutan. He draws a sample from the 30-year-old men in Thimphu to make his study.

c) Is the sampling biased? Explain. (6 marks)', 'Yes, the sampling is biased (selection or coverage bias). Thimphu is the capital and the largest urban area: 30-year-old men there are more likely to hold salaried jobs in government, corporations and business and to have higher cash incomes than men in rural dzongkhags, many of whom are farmers with lower cash incomes. Because the sampled population differs systematically from the target population, the sample mean will tend to overestimate the national average income. Taking a larger sample from Thimphu would not remove this bias.', null, '[{"point": "Yes - selection (coverage) bias", "marks": 2}, {"point": "Thimphu men differ systematically from men elsewhere: capital city, more salaried civil service/ corporate/ business jobs, higher cost of living, higher cash incomes than rural farming households", "marks": 3}, {"point": "So the sample mean will tend to overestimate the national average; bias does not shrink with a larger sample", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Statistics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2011-case1', 3, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Average annual income of 30-year-old men
A researcher desires to study the average annual income of 30-year-old men in Bhutan. He draws a sample from the 30-year-old men in Thimphu to make his study.

d) What problems arise in drawing conclusions from the data he collects? (6 marks)', '1. The conclusions apply only to 30-year-old men in Thimphu; they cannot be generalised to all of Bhutan. 2. The national average will be wrongly estimated (probably overestimated), and the standard error and confidence interval calculated from the sample measure only random sampling error, not this bias, so they give a false impression of precision. 3. Differences between urban and rural areas or between dzongkhags cannot be studied. 4. Policies or plans based on the result (e.g. wage or poverty policies) would be misleading. 5. In addition, income data suffer from non-response and under-reporting, and many men in Thimphu are migrants from other dzongkhags, which further confuses the picture.', null, '[{"point": "Results cannot be generalised to all of Bhutan - only to Thimphu (external validity)", "marks": 2}, {"point": "Estimate biased (likely too high); standard error and CI computed from the sample do not reflect the bias, so they give false precision", "marks": 2}, {"point": "Rural/ other dzongkhag differences, urban-rural gaps cannot be studied; policy decisions based on it would be misleading; also income data problems (non-response, under-reporting, migrants in Thimphu)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Statistics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2011-case1', 4, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Average annual income of 30-year-old men
A researcher desires to study the average annual income of 30-year-old men in Bhutan. He draws a sample from the 30-year-old men in Thimphu to make his study.

e) If you were an adviser to the researcher, how would you design the survey? (12 marks)', '1. Objective and definitions: estimate the average annual income of men aged 30 usually living in Bhutan; define income clearly (cash wages, business and farm income, and the value of own produce, for a stated 12-month reference period).
2. Sampling frame: use the latest Population and Housing Census enumeration areas (EAs) with an updated household listing, or a list of men born in the relevant year from the civil registration (CID) database with their addresses.
3. Sample design: a stratified probability sample covering the whole country. Strata = dzongkhag x urban/rural. In each stratum select EAs with probability proportional to size, list households in the selected EAs and select the households with a 30-year-old man (or all eligible men) at random. With a register, a stratified simple random sample of eligible men can be drawn directly.
4. Sample size: from the precision required, n = z²σ²/e² (e.g. σ about Nu 40,000 from a pilot, e = Nu 4,000 at 95%: n ≈ 384), increased for the design effect and expected non-response, and allocated to strata (proportional, or more in small strata if separate estimates are needed).
5. Data collection: a pre-tested questionnaire with clear income questions, trained enumerators, face-to-face interviews, call-backs for non-response and assurance of confidentiality.
6. Estimation: weight each respondent by the inverse of his selection probability, adjust for non-response, and report the weighted mean with its standard error and confidence interval, nationally and for urban/rural areas.', null, '[{"point": "Clear objective and definitions: target population (all men aged 30 usually resident in Bhutan), income definition (cash and in-kind, annual, reference year)", "marks": 2}, {"point": "Sampling frame: latest Population and Housing Census enumeration areas/ household listing or civil registration (CID) records to identify men aged 30", "marks": 2}, {"point": "Design: stratified (dzongkhag x urban/ rural) multi-stage probability sample - PPS selection of EAs, then random selection of households/ eligible men; or stratified random sample from a register", "marks": 3}, {"point": "Sample size from required precision (n = z²σ²/e²), allowing for design effect and non-response; allocation to strata", "marks": 2}, {"point": "Data collection: pre-tested questionnaire, trained enumerators, face-to-face interviews, confidentiality; weights = inverse selection probability, non-response adjustment; report estimates with SE/ CI", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Statistics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2011-case1', 5, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Average annual income of 30-year-old men
A researcher desires to study the average annual income of 30-year-old men in Bhutan. He draws a sample from the 30-year-old men in Thimphu to make his study.

f) Assuming that the new design is representative of Bhutan, can he claim that the average annual income from the sample is exactly equal to the true average annual income of the target population? Explain. (5 marks)', 'No. Even a well-designed, representative probability sample measures only part of the population, so the sample mean is an estimate of the true mean: a different sample would give a slightly different value (sampling error), and there are also non-sampling errors such as misreporting of income. He can only say that the true average income is likely to lie within a range around the estimate - a confidence interval, e.g. estimate ± 1.96 standard errors at 95% confidence. Only a complete and error-free census would give the exact value.', null, '[{"point": "No", "marks": 1}, {"point": "A sample gives an estimate; different samples give different means - sampling error (and non-sampling errors such as reporting errors)", "marks": 2}, {"point": "He can only say the true mean lies within a range with stated confidence (estimate ± margin of error, CI); only a complete census (without errors) gives the exact value", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Statistics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2011-case1', 6, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C1Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Average annual income of 30-year-old men
A researcher desires to study the average annual income of 30-year-old men in Bhutan. He draws a sample from the 30-year-old men in Thimphu to make his study.

g) If the average income obtained is Nu 80,000 and the standard error is Nu 2,000, construct a 95% confidence interval (assume the annual income has a Gaussian/ normal distribution). (6 marks)', '95% CI = x̄ ± z(0.025) x SE = 80,000 ± 1.96 x 2,000 = 80,000 ± 3,920, i.e. from Nu 76,080 to Nu 83,920.', null, '[{"point": "95% CI = x̄ ± 1.96 x SE", "marks": 2}, {"point": "= 80,000 ± 1.96 x 2,000 = 80,000 ± 3,920", "marks": 2}, {"point": "= Nu 76,080 to Nu 83,920", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Statistics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2011-case1', 7, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C1Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C1Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C1Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Average annual income of 30-year-old men
A researcher desires to study the average annual income of 30-year-old men in Bhutan. He draws a sample from the 30-year-old men in Thimphu to make his study.

h) Interpret the 95% confidence interval from part g) so that non-statistical persons can also understand. (If you could not work on part g), simply interpret the 95% CI without using the values.) (5 marks)', 'In simple words: based on the survey, we are 95% confident that the true average annual income of all 30-year-old men in Bhutan lies somewhere between about Nu 76,000 and Nu 84,000. ''Ninety-five per cent confident'' means that if the same survey were done again and again with new samples, about 95 out of every 100 ranges worked out this way would contain the true average income, and about 5 would miss it. Our best single guess is Nu 80,000, and the range shows how far off that guess could reasonably be.', null, '[{"point": "Plain meaning: we are 95% confident that the true average annual income of all 30-year-old men in Bhutan is between about Nu 76,000 and Nu 84,000", "marks": 3}, {"point": "Meaning of 95%: if the survey were repeated many times, about 95 out of 100 such ranges would contain the true average; the method, not this one range, has the 95% success rate; 5% chance of missing", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Statistics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2011-case1', 8, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C1Q8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1Q8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Are vegetarians younger?
You believe that those who are vegetarians tend to be younger people. To test this theory, you have obtained the following distribution of the number of vegetarians. An appropriate null hypothesis for a statistical test would be that equal numbers in all age groups are vegetarians. Use this theory to answer the questions.
Age group (years): 15-19, 20-24, 25-29, 30-34, 35-39, 40-44, 45-49
No. of vegetarians: 40, 35, 32, 10, 13, 13, 4
Chi-square critical values (upper tail areas 0.10, 0.05, 0.025, 0.01, 0.005, 0.001):
df 1: 2.71, 3.84, 5.02, 6.63, 7.88, 10.8
df 2: 4.61, 5.99, 7.38, 9.21, 10.6, 13.8
df 3: 6.25, 7.81, 9.35, 11.3, 12.8, 16.3
df 4: 7.78, 9.49, 11.1, 13.3, 14.9, 18.5
df 5: 9.24, 11.1, 12.8, 15.1, 16.7, 20.5
df 6: 10.6, 12.6, 14.4, 16.8, 18.5, 22.5
df 7: 12.0, 14.1, 16.0, 18.5, 20.3, 24.3
df 8: 13.4, 15.5, 17.5, 20.1, 22.0, 26.1
df 9: 14.7, 16.9, 19.0, 21.7, 23.6, 27.9
df 10: 16.0, 18.3, 20.5, 23.2, 25.2, 29.6

a) Formulate the null and alternative hypotheses. (5 marks)', 'H0: vegetarians are equally distributed across the seven age groups (p1 = p2 = ... = p7 = 1/7), i.e. vegetarianism is not related to age.
H1: vegetarians are not equally distributed across the age groups (at least one proportion differs from 1/7).', null, '[{"point": "H0: the number of vegetarians is the same in all seven age groups (vegetarianism is not related to age; each group has 1/7 of the vegetarians)", "marks": 3}, {"point": "H1: the numbers of vegetarians are not the same in all age groups (at least one group differs)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Statistics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2011-case2', 1, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Are vegetarians younger?
You believe that those who are vegetarians tend to be younger people. To test this theory, you have obtained the following distribution of the number of vegetarians. An appropriate null hypothesis for a statistical test would be that equal numbers in all age groups are vegetarians. Use this theory to answer the questions.
Age group (years): 15-19, 20-24, 25-29, 30-34, 35-39, 40-44, 45-49
No. of vegetarians: 40, 35, 32, 10, 13, 13, 4
Chi-square critical values (upper tail areas 0.10, 0.05, 0.025, 0.01, 0.005, 0.001):
df 1: 2.71, 3.84, 5.02, 6.63, 7.88, 10.8
df 2: 4.61, 5.99, 7.38, 9.21, 10.6, 13.8
df 3: 6.25, 7.81, 9.35, 11.3, 12.8, 16.3
df 4: 7.78, 9.49, 11.1, 13.3, 14.9, 18.5
df 5: 9.24, 11.1, 12.8, 15.1, 16.7, 20.5
df 6: 10.6, 12.6, 14.4, 16.8, 18.5, 22.5
df 7: 12.0, 14.1, 16.0, 18.5, 20.3, 24.3
df 8: 13.4, 15.5, 17.5, 20.1, 22.0, 26.1
df 9: 14.7, 16.9, 19.0, 21.7, 23.6, 27.9
df 10: 16.0, 18.3, 20.5, 23.2, 25.2, 29.6

b) Set a level of significance. (3 marks)', 'Use a 5% level of significance, α = 0.05: we accept a 5% risk of rejecting the null hypothesis when it is actually true (a Type I error).', null, '[{"point": "α = 0.05 (5%) - the probability of rejecting a true H0 that we accept; any stated conventional level (0.01, 0.10) with reason accepted", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Statistics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2011-case2', 2, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Are vegetarians younger?
You believe that those who are vegetarians tend to be younger people. To test this theory, you have obtained the following distribution of the number of vegetarians. An appropriate null hypothesis for a statistical test would be that equal numbers in all age groups are vegetarians. Use this theory to answer the questions.
Age group (years): 15-19, 20-24, 25-29, 30-34, 35-39, 40-44, 45-49
No. of vegetarians: 40, 35, 32, 10, 13, 13, 4
Chi-square critical values (upper tail areas 0.10, 0.05, 0.025, 0.01, 0.005, 0.001):
df 1: 2.71, 3.84, 5.02, 6.63, 7.88, 10.8
df 2: 4.61, 5.99, 7.38, 9.21, 10.6, 13.8
df 3: 6.25, 7.81, 9.35, 11.3, 12.8, 16.3
df 4: 7.78, 9.49, 11.1, 13.3, 14.9, 18.5
df 5: 9.24, 11.1, 12.8, 15.1, 16.7, 20.5
df 6: 10.6, 12.6, 14.4, 16.8, 18.5, 22.5
df 7: 12.0, 14.1, 16.0, 18.5, 20.3, 24.3
df 8: 13.4, 15.5, 17.5, 20.1, 22.0, 26.1
df 9: 14.7, 16.9, 19.0, 21.7, 23.6, 27.9
df 10: 16.0, 18.3, 20.5, 23.2, 25.2, 29.6

c) If you decide to use the chi-square statistic as the test statistic, calculate the degrees of freedom. (4 marks)', 'This is a chi-square goodness-of-fit test with k = 7 age groups and no parameters estimated from the data, so the degrees of freedom are k - 1 = 7 - 1 = 6.', null, '[{"point": "Goodness-of-fit test with k = 7 categories, no parameters estimated", "marks": 2}, {"point": "df = k - 1 = 7 - 1 = 6", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Statistics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2011-case2', 3, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Are vegetarians younger?
You believe that those who are vegetarians tend to be younger people. To test this theory, you have obtained the following distribution of the number of vegetarians. An appropriate null hypothesis for a statistical test would be that equal numbers in all age groups are vegetarians. Use this theory to answer the questions.
Age group (years): 15-19, 20-24, 25-29, 30-34, 35-39, 40-44, 45-49
No. of vegetarians: 40, 35, 32, 10, 13, 13, 4
Chi-square critical values (upper tail areas 0.10, 0.05, 0.025, 0.01, 0.005, 0.001):
df 1: 2.71, 3.84, 5.02, 6.63, 7.88, 10.8
df 2: 4.61, 5.99, 7.38, 9.21, 10.6, 13.8
df 3: 6.25, 7.81, 9.35, 11.3, 12.8, 16.3
df 4: 7.78, 9.49, 11.1, 13.3, 14.9, 18.5
df 5: 9.24, 11.1, 12.8, 15.1, 16.7, 20.5
df 6: 10.6, 12.6, 14.4, 16.8, 18.5, 22.5
df 7: 12.0, 14.1, 16.0, 18.5, 20.3, 24.3
df 8: 13.4, 15.5, 17.5, 20.1, 22.0, 26.1
df 9: 14.7, 16.9, 19.0, 21.7, 23.6, 27.9
df 10: 16.0, 18.3, 20.5, 23.2, 25.2, 29.6

d) If the null hypothesis is true, what is the expected number of vegetarians in each group (given that the total number of vegetarians = 147)? (6 marks)', 'Under H0 the 147 vegetarians are spread equally over the 7 age groups, so the expected number in each group is E = 147/7 = 21.', null, '[{"point": "Under H0 each group has 1/7 of the total", "marks": 2}, {"point": "E = 147/7 = 21 in each of the 7 age groups", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Statistics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2011-case2', 4, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Are vegetarians younger?
You believe that those who are vegetarians tend to be younger people. To test this theory, you have obtained the following distribution of the number of vegetarians. An appropriate null hypothesis for a statistical test would be that equal numbers in all age groups are vegetarians. Use this theory to answer the questions.
Age group (years): 15-19, 20-24, 25-29, 30-34, 35-39, 40-44, 45-49
No. of vegetarians: 40, 35, 32, 10, 13, 13, 4
Chi-square critical values (upper tail areas 0.10, 0.05, 0.025, 0.01, 0.005, 0.001):
df 1: 2.71, 3.84, 5.02, 6.63, 7.88, 10.8
df 2: 4.61, 5.99, 7.38, 9.21, 10.6, 13.8
df 3: 6.25, 7.81, 9.35, 11.3, 12.8, 16.3
df 4: 7.78, 9.49, 11.1, 13.3, 14.9, 18.5
df 5: 9.24, 11.1, 12.8, 15.1, 16.7, 20.5
df 6: 10.6, 12.6, 14.4, 16.8, 18.5, 22.5
df 7: 12.0, 14.1, 16.0, 18.5, 20.3, 24.3
df 8: 13.4, 15.5, 17.5, 20.1, 22.0, 26.1
df 9: 14.7, 16.9, 19.0, 21.7, 23.6, 27.9
df 10: 16.0, 18.3, 20.5, 23.2, 25.2, 29.6

e) Compute the chi-square statistic. (14 marks)', 'χ² = Σ (O - E)²/E with E = 21 in each group:
15-19: (40 - 21)² / 21 = 361/21 = 17.19
20-24: (35 - 21)² / 21 = 196/21 = 9.33
25-29: (32 - 21)² / 21 = 121/21 = 5.76
30-34: (10 - 21)² / 21 = 121/21 = 5.76
35-39: (13 - 21)² / 21 = 64/21 = 3.05
40-44: (13 - 21)² / 21 = 64/21 = 3.05
45-49: (4 - 21)² / 21 = 289/21 = 13.76
χ² = 1216/21 ≈ 57.90 (check: Σ(O - E) = 0).', null, '[{"point": "Formula χ² = Σ (O - E)²/E", "marks": 2}, {"point": "(O - E)²: 361, 196, 121, 121, 64, 64, 289", "marks": 4}, {"point": "Contributions: 17.19, 9.33, 5.76, 5.76, 3.05, 3.05, 13.76", "marks": 4}, {"point": "χ² = 1216/21 ≈ 57.90", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 14,
    1512, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Statistics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2011-case2', 5, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 8.5, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.5, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Are vegetarians younger?
You believe that those who are vegetarians tend to be younger people. To test this theory, you have obtained the following distribution of the number of vegetarians. An appropriate null hypothesis for a statistical test would be that equal numbers in all age groups are vegetarians. Use this theory to answer the questions.
Age group (years): 15-19, 20-24, 25-29, 30-34, 35-39, 40-44, 45-49
No. of vegetarians: 40, 35, 32, 10, 13, 13, 4
Chi-square critical values (upper tail areas 0.10, 0.05, 0.025, 0.01, 0.005, 0.001):
df 1: 2.71, 3.84, 5.02, 6.63, 7.88, 10.8
df 2: 4.61, 5.99, 7.38, 9.21, 10.6, 13.8
df 3: 6.25, 7.81, 9.35, 11.3, 12.8, 16.3
df 4: 7.78, 9.49, 11.1, 13.3, 14.9, 18.5
df 5: 9.24, 11.1, 12.8, 15.1, 16.7, 20.5
df 6: 10.6, 12.6, 14.4, 16.8, 18.5, 22.5
df 7: 12.0, 14.1, 16.0, 18.5, 20.3, 24.3
df 8: 13.4, 15.5, 17.5, 20.1, 22.0, 26.1
df 9: 14.7, 16.9, 19.0, 21.7, 23.6, 27.9
df 10: 16.0, 18.3, 20.5, 23.2, 25.2, 29.6

f) Do you reject or fail to reject the null hypothesis based on the value obtained in part e)? (If you could not work on part e), assume that the chi-square statistic obtained is less than the critical value.) (6 marks)', 'The critical value for df = 6 at α = 0.05 is 12.6 (12.59). Since the calculated χ² = 57.90 is much greater than 12.59 (it is even above 22.5, the 0.001 value, so P < 0.001), we reject H0. (If χ² were less than the critical value, we would fail to reject H0.)', null, '[{"point": "Critical value χ²(0.05, 6) = 12.59 (12.6 in the table)", "marks": 2}, {"point": "57.90 > 12.59 (P-value far below 0.001)", "marks": 2}, {"point": "Reject H0 (with the assumed value below the critical value: fail to reject H0)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Statistics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2011-case2', 6, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C2Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Are vegetarians younger?
You believe that those who are vegetarians tend to be younger people. To test this theory, you have obtained the following distribution of the number of vegetarians. An appropriate null hypothesis for a statistical test would be that equal numbers in all age groups are vegetarians. Use this theory to answer the questions.
Age group (years): 15-19, 20-24, 25-29, 30-34, 35-39, 40-44, 45-49
No. of vegetarians: 40, 35, 32, 10, 13, 13, 4
Chi-square critical values (upper tail areas 0.10, 0.05, 0.025, 0.01, 0.005, 0.001):
df 1: 2.71, 3.84, 5.02, 6.63, 7.88, 10.8
df 2: 4.61, 5.99, 7.38, 9.21, 10.6, 13.8
df 3: 6.25, 7.81, 9.35, 11.3, 12.8, 16.3
df 4: 7.78, 9.49, 11.1, 13.3, 14.9, 18.5
df 5: 9.24, 11.1, 12.8, 15.1, 16.7, 20.5
df 6: 10.6, 12.6, 14.4, 16.8, 18.5, 22.5
df 7: 12.0, 14.1, 16.0, 18.5, 20.3, 24.3
df 8: 13.4, 15.5, 17.5, 20.1, 22.0, 26.1
df 9: 14.7, 16.9, 19.0, 21.7, 23.6, 27.9
df 10: 16.0, 18.3, 20.5, 23.2, 25.2, 29.6

g) What do you finally conclude? (6 marks)', 'There is strong statistical evidence (χ² = 57.9, df = 6, P < 0.001) that vegetarians are not equally distributed across age groups. The younger groups (15-29 years) have many more vegetarians than expected - 107 of the 147 (73%), against 63 expected - while the groups aged 30 and over have fewer than expected, especially 45-49 (4 against 21). This supports the belief that vegetarians tend to be younger people. Caution: the data give only the number of vegetarians, not the number of people in each age group; if there are more young people in the population (or in the sample), the result may partly reflect that, so a test of vegetarian proportions by age (a contingency table) would be stronger evidence. It also shows association, not cause.', null, '[{"point": "At the 5% level there is strong evidence that vegetarians are not equally spread across age groups", "marks": 2}, {"point": "Most vegetarians are in the younger groups (15-29: 107 of 147, 73%); older groups have far fewer than the 21 expected - supports the belief", "marks": 2}, {"point": "Caution: counts only vegetarians, not the number of people in each age group; association, not cause; sample representativeness", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Statistics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2011-case2', 7, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C2Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Are vegetarians younger?
You believe that those who are vegetarians tend to be younger people. To test this theory, you have obtained the following distribution of the number of vegetarians. An appropriate null hypothesis for a statistical test would be that equal numbers in all age groups are vegetarians. Use this theory to answer the questions.
Age group (years): 15-19, 20-24, 25-29, 30-34, 35-39, 40-44, 45-49
No. of vegetarians: 40, 35, 32, 10, 13, 13, 4
Chi-square critical values (upper tail areas 0.10, 0.05, 0.025, 0.01, 0.005, 0.001):
df 1: 2.71, 3.84, 5.02, 6.63, 7.88, 10.8
df 2: 4.61, 5.99, 7.38, 9.21, 10.6, 13.8
df 3: 6.25, 7.81, 9.35, 11.3, 12.8, 16.3
df 4: 7.78, 9.49, 11.1, 13.3, 14.9, 18.5
df 5: 9.24, 11.1, 12.8, 15.1, 16.7, 20.5
df 6: 10.6, 12.6, 14.4, 16.8, 18.5, 22.5
df 7: 12.0, 14.1, 16.0, 18.5, 20.3, 24.3
df 8: 13.4, 15.5, 17.5, 20.1, 22.0, 26.1
df 9: 14.7, 16.9, 19.0, 21.7, 23.6, 27.9
df 10: 16.0, 18.3, 20.5, 23.2, 25.2, 29.6

h) If you change (increase or decrease) the level of significance, will your conclusion differ? (6 marks)', 'No. The critical values for 6 degrees of freedom are 10.6 at α = 0.10, 12.6 at 0.05, 16.8 at 0.01 and 22.5 at 0.001. The calculated χ² = 57.90 is far larger than all of them, so H0 is rejected whether the significance level is raised or lowered within the usual range. In general a conclusion changes only when the P-value lies between the old and the new significance level; here the P-value is far below 0.001.', null, '[{"point": "Critical values for df 6: 10.6 (0.10), 12.6 (0.05), 16.8 (0.01), 22.5 (0.001)", "marks": 2}, {"point": "χ² = 57.90 exceeds all of them - H0 rejected at any usual level; conclusion does not change", "marks": 3}, {"point": "General point: conclusion changes only when the P-value lies between the old and new α", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Statistics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2011-case2', 8, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C2Q8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C2Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C2Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a box plot, the length of the box shows the', null, 'The box runs from the lower quartile Q1 to the upper quartile Q3, so its length is the interquartile range; the line inside is the median.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mean', false, 1), ('B', 'Standard deviation', false, 2), ('C', 'Interquartile range (Q3 - Q1)', true, 3), ('D', 'Range (maximum - minimum)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The component of a time series that shows its long-term upward or downward movement is the', null, 'Trend is the long-run movement; seasonal variation repeats within a year, cyclical variation lasts several years and irregular variation is random.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Irregular variation', false, 1), ('B', 'Trend', true, 2), ('C', 'Seasonal variation', false, 3), ('D', 'Cyclical variation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Wilcoxon signed-rank test is a non-parametric alternative to the', null, 'The Wilcoxon signed-rank test compares paired (or one-sample) data using ranks of the differences, without assuming normality - the non-parametric counterpart of the paired t-test.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'F-test for two variances', false, 1), ('B', 'Chi-square test of independence', false, 2), ('C', 'Paired t-test', true, 3), ('D', 'One-way analysis of variance', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
commit;

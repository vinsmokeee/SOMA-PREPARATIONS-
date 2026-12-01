-- ME Paper III (Technical, Statistics): BCSE 2020, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'statistics', 'Statistics' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'statistics') is null then raise exception 'unknown specialisation statistics'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a set of 15 observations, the mean is equal to 27. A value of 43 is added to the dataset. What is the new mean of these 16 observations?', null, 'New mean = (15 x 27 + 43) / 16 = (405 + 43) / 16 = 448 / 16 = 28.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Statistics", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '29', false, 1), ('B', '28', true, 2), ('C', '30', false, 3), ('D', '27', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The median of a dataset is 36. One value of the dataset was mistakenly listed as 42 when it should have been 82. What is the new median after the correction is made?', null, 'Both 42 and 82 lie above the median 36, so the middle value does not change: the median stays 36.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Statistics", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '26', false, 1), ('B', '16', false, 2), ('C', '36', true, 3), ('D', '46', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If all values in a dataset are exactly the same, what is the standard deviation?', null, 'If all values are equal, every deviation from the mean is 0, so the variance and the standard deviation are 0.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Statistics", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Greater than 1', false, 1), ('B', '0', true, 2), ('C', 'Less than 0', false, 3), ('D', '1', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The stem-and-leaf plot below shows the test scores of 30 students.
6 | 5 8
7 | 0 1 1
7 | 5 6 9 9
8 | 1 2 2 3 4 4
8 | 5 5 6 6 7 8 8
9 | 0 1 2 3
9 | 5 5 8 9
How do you interpret the percentile for the student who scored 92?', null, 'Ordered, 92 is the 25th of 30 scores; 24 scores lie below it: 24/30 = 80%.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Statistics", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The student who scored 92 is higher than approximately 80% of the scores.', true, 1), ('B', 'The student who scored 92 is higher than approximately 75% of the scores.', false, 2), ('C', 'The student who scored 92 is higher than approximately 85% of the scores.', false, 3), ('D', 'The student who scored 92 is higher than approximately 83% of the scores.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'For most large-scale studies, it is impossible to study the entire population. Statisticians or researchers typically gather a sample, which is a subset of the population, and then study the sample to draw inferences about the population. This type of study method is called', null, 'Studying a sample (a subset) to draw conclusions about the population is a (sample) survey; a census studies every unit.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Statistics", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Census', false, 1), ('B', 'Mixed of census and survey', false, 2), ('C', 'None of the above', false, 3), ('D', 'Survey', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is TRUE about the 95% confidence level?', null, '95% confidence means that if the sampling were repeated many times under the same conditions, about 95% of the intervals built would contain (match) the true population value.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Statistics", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A confidence level of 95% means that if we repeat the experiment numerous times (under the same conditions), the results will match that of the population in 95% of all possible cases.', true, 1), ('B', 'A confidence level of 95% means that if we repeat the experiment numerous times (under the same conditions), the results will match that of the population in 5% of all possible cases.', false, 2), ('C', 'None of the above.', false, 3), ('D', 'A confidence level of 95% means that if we repeat the experiment numerous times (under the same conditions), the probability that you will get the results will be 95%.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Ministry of Health (MoH) conducted drug tests of 10,000 individuals in 2019. The summary of the test results:
Drug user: tested positive 495, tested negative 5, total 500
Non-user: tested positive 95, tested negative 9,405, total 9,500
Total: tested positive 590, tested negative 9,410, total 10,000
What is the probability that an individual with a positive test result is an actual drug user?', null, 'P(user | positive) = 495 / 590 = 0.839, about 0.84.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Statistics", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0.99', false, 1), ('B', '0.84', true, 2), ('C', '0.16', false, 3), ('D', '0.01', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Ministry of Health (MoH) conducted drug tests of 10,000 individuals in 2019. The summary of the test results:
Drug user: tested positive 495, tested negative 5, total 500
Non-user: tested positive 95, tested negative 9,405, total 9,500
Total: tested positive 590, tested negative 9,410, total 10,000
What is the probability that an individual with a positive test result is a non-drug user (false positive)?', null, 'P(non-user | positive) = 95 / 590 = 0.161, about 0.16.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Statistics", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0.84', false, 1), ('B', '0.99', false, 2), ('C', '0.16', true, 3), ('D', '0.01', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A total of 100 students have a mean study time of 22 hours and a standard deviation of 5.7. What would be the confidence interval for 95% confidence with an alpha of 0.05?', null, '22 ± 1.96 x 5.7/√100 = 22 ± 1.96 x 0.57 = 22 ± 1.117: (20.88, 23.12).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Statistics", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '(22.00, 27.70)', false, 1), ('B', '(20.88, 23.12)', true, 2), ('C', '(21.43, 22.57)', false, 3), ('D', '(22.00, 28.00)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The summary statistics for the maths and statistics tests taken by students are: Maths - mean µ = 55, standard deviation σ = 10; Statistics - mean µ = 65, standard deviation σ = 20.
Sonam took both the exams and scored 75 in maths and 85 in statistics. In which exam did he do relatively better?', null, 'z (maths) = (75 - 55)/10 = 2.0; z (statistics) = (85 - 65)/20 = 1.0. He is 2 SDs above the mean in maths, so relatively better in maths.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Statistics", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Equally good in both the exams', false, 1), ('B', 'Maths exam', true, 2), ('C', 'None of the above', false, 3), ('D', 'Statistics exam', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The heights of students who appeared for the RCSC Preliminary Exam (PE) are normally distributed with a mean of 150 cm and a standard deviation of 20 cm. Jigme, with a height of 161.4 cm, was selected at random. What proportion of students'' heights are lower than Jigme''s height?', null, 'z = (161.4 - 150)/20 = 0.57; area to the left of 0.57 = 0.7157.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Statistics", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0.7123', false, 1), ('B', '0.7088', false, 2), ('C', '0.7054', false, 3), ('D', '0.7157', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The heights of students who appeared for the RCSC Preliminary Exam (PE) are normally distributed with a mean of 150 cm and a standard deviation of 20 cm. Norbu, with a height of 170 cm, was selected at random. What proportion of students'' heights are higher than his height?', null, 'z = (170 - 150)/20 = 1.00; P(Z > 1) = 1 - 0.8413 = 0.1587.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Statistics", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0.1587', true, 1), ('B', '0.8438', false, 2), ('C', '0.8413', false, 3), ('D', '0.1562', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A normal distribution with mean 0 and standard deviation 1 is called', null, 'A normal distribution with mean 0 and SD 1 is the standard normal (z) distribution.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Statistics", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Binomial distribution.', false, 1), ('B', 'None of the above.', false, 2), ('C', 'Standard normal distribution.', true, 3), ('D', 'Poisson distribution.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is TRUE about the standard normal distribution?', null, 'The total area under any probability density curve, including the standard normal curve, is 1.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Statistics", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The total area under the standard normal distribution curve is 100.', false, 1), ('B', 'The total area under the standard normal distribution curve is 0.50', false, 2), ('C', 'The total area under the standard normal distribution curve is 0.25', false, 3), ('D', 'The total area under the standard normal distribution curve is 1.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An approximately normal distribution has a mean of 48 and a standard deviation of 6. Without using the calculator, what percentage of the distribution is between 36 and 60?', null, '36 and 60 are 2 SDs either side of 48 (48 ± 2 x 6); by the empirical rule about 95% lies within 2 SDs.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Statistics", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '68%', false, 1), ('B', '97%', false, 2), ('C', '95%', true, 3), ('D', '99%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'To measure the average height of apple trees, a researcher divides a large apple orchard into hundreds of 10-metre-by-10-metre plots. The researcher then chooses 10 of these plots at random and measures the heights of all the apple trees in those plots. Which of the following represents the sampling plan?', null, 'The plots are clusters: some clusters are chosen at random and every tree in them is measured - cluster sampling.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Statistics", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Cluster sampling', true, 1), ('B', 'Systematic sampling', false, 2), ('C', 'Simple random sampling', false, 3), ('D', 'Stratified random sampling', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following equations represents a relatively strong negative linear relationship?', null, 'Strong negative: r = -0.83 with a negative slope. In (b) r = -0.93 but the slope +0.4451 is positive - r and the slope must have the same sign, so (b) is impossible.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Statistics", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'r = -0.83, y = 16.5332 - 0.4451x', true, 1), ('B', 'r = -0.93, y = 16.5332 + 0.4451x', false, 2), ('C', 'r = 0.93, y = 16.5332 + 0.4451x', false, 3), ('D', 'r = 0.23, y = 16.5332 - 0.4451x', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Define and differentiate between the following.

a) Data and variable (2 marks)', 'a) Data are the facts and figures (observations) collected for study, e.g. the weights 52, 61 and 58 kg of three students. A variable is a characteristic of the units being studied that can take different values from one unit to another, e.g. weight, age, gender. Variables are what we measure; data are the recorded values of the variables.', null, '[{"point": "Data: the values/ observations collected (facts and figures, e.g. 52 kg, 61 kg); variable: a characteristic that can take different values from unit to unit (e.g. weight). Data are the recorded values of variables", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Statistics", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2020-s1', 1, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Define and differentiate between the following.

b) Nominal and ordinal scale (1.5 marks)', 'b) A nominal scale only names or labels categories, with no order among them (gender, blood group, dzongkhag of residence); only counts and the mode are meaningful. An ordinal scale has categories with a meaningful order or rank, but the differences between categories are not equal or known (education level: primary < secondary < tertiary; satisfaction: poor, fair, good); the median and percentiles can also be used.', null, '[{"point": "Nominal: categories with names only, no order (gender, blood group, dzongkhag); ordinal: categories with a meaningful order but unequal/ unknown gaps (education level, satisfaction rating, ranks)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Statistics", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2020-s1', 2, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Define and differentiate between the following.

c) Parameters and statistics (1.5 marks)', 'c) A parameter is a numerical value describing a whole population (population mean µ, standard deviation σ, proportion P); it is fixed but usually unknown. A statistic is the corresponding value computed from a sample (sample mean x̄, s, p̂); it is known but varies from sample to sample, and is used to estimate the parameter.', null, '[{"point": "Parameter: a numerical measure describing a population (µ, σ, P), usually unknown and fixed; statistic: the same measure computed from a sample (x̄, s, p̂), known and varies from sample to sample, used to estimate the parameter", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Statistics", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2020-s1', 3, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'S1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Consider the following two datasets:
Set 1: 1, 2, 3, 4, 5, 6, 6, 7, 8, 9, 10, 11
Set 2: 4, 5, 5, 5, 6, 6, 6, 6, 7, 7, 7, 8
What are the mean, median and mode of each of the two datasets?', 'Set 1 (n = 12): sum = 1 + 2 + 3 + 4 + 5 + 6 + 6 + 7 + 8 + 9 + 10 + 11 = 72, so mean = 72/12 = 6. The values are already ordered; the median is the average of the 6th and 7th values = (6 + 6)/2 = 6. The mode is 6 (the only value that occurs twice).
Set 2 (n = 12): sum = 4 + 5 + 5 + 5 + 6 + 6 + 6 + 6 + 7 + 7 + 7 + 8 = 72, so mean = 6. Median = (6th + 7th)/2 = (6 + 6)/2 = 6. Mode = 6 (occurs four times).
Both datasets have mean = median = mode = 6.', null, '[{"point": "Set 1: mean = 72/12 = 6; median = (6th + 7th)/2 = (6 + 6)/2 = 6; mode = 6 (twice)", "marks": 2.5}, {"point": "Set 2: mean = 72/12 = 6; median = (6 + 6)/2 = 6; mode = 6 (four times)", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Statistics", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Consider the following two datasets:
Set 1: 1, 2, 3, 4, 5, 6, 6, 7, 8, 9, 10, 11
Set 2: 4, 5, 5, 5, 6, 6, 6, 6, 7, 7, 7, 8
What is the main difference between these two datasets? Apply a statistical method to check the main difference between these two datasets.', 'The two datasets have the same centre - mean, median and mode are all 6 - so the main difference is their spread (variability). Set 1 is spread out evenly from 1 to 11, while Set 2 is concentrated around 6.
Measures of dispersion:
Range: Set 1 = 11 - 1 = 10; Set 2 = 8 - 4 = 4.
Variance and standard deviation (sample, n - 1 = 11): Set 1 deviations from 6 are -5, -4, -3, -2, -1, 0, 0, 1, 2, 3, 4, 5; Σ(x - x̄)² = 25 + 16 + 9 + 4 + 1 + 0 + 0 + 1 + 4 + 9 + 16 + 25 = 110, s² = 110/11 = 10, s = 3.16. Set 2 deviations are -2, -1, -1, -1, 0, 0, 0, 0, 1, 1, 1, 2; Σ(x - x̄)² = 14, s² = 14/11 = 1.27, s = 1.13.
Coefficient of variation: Set 1 = 3.16/6 x 100 = 52.7%; Set 2 = 1.13/6 x 100 = 18.8%.
Interquartile range (median of each half): Set 1 Q1 = 3.5, Q3 = 8.5, IQR = 5; Set 2 Q1 = 5, Q3 = 7, IQR = 2.
Every measure shows that Set 1 is much more variable than Set 2, although both have the same average.', null, '[{"point": "Main difference: same centre (mean = median = mode = 6) but different spread/ variability - Set 1 is much more spread out", "marks": 1}, {"point": "Range: Set 1 = 11 - 1 = 10; Set 2 = 8 - 4 = 4", "marks": 1}, {"point": "Variance/ SD: Set 1 Σ(x - x̄)² = 110, s² = 110/11 = 10, s = 3.16; Set 2 Σ(x - x̄)² = 14, s² = 14/11 = 1.27, s = 1.13", "marks": 2}, {"point": "CV (3.16/6 = 52.7% vs 1.13/6 = 18.8%) or IQR (5 vs 2) confirms Set 1 is more variable; conclusion", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Statistics", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Consider the following two datasets:
Set 1: 1, 2, 3, 4, 5, 6, 6, 7, 8, 9, 10, 11
Set 2: 4, 5, 5, 5, 6, 6, 6, 6, 7, 7, 7, 8
Are there any outliers in any of these datasets? Apply a statistical method to check for data outliers.', 'Method: the 1.5 x IQR rule - a value is an outlier if it is below Q1 - 1.5 x IQR or above Q3 + 1.5 x IQR (quartiles as medians of the lower and upper halves).
Set 1: lower half 1, 2, 3, 4, 5, 6 gives Q1 = (3 + 4)/2 = 3.5; upper half 6, 7, 8, 9, 10, 11 gives Q3 = (8 + 9)/2 = 8.5; IQR = 5. Lower fence = 3.5 - 7.5 = -4; upper fence = 8.5 + 7.5 = 16. All values (1 to 11) lie inside the fences: no outliers.
Set 2: lower half 4, 5, 5, 5, 6, 6 gives Q1 = 5; upper half 6, 6, 7, 7, 7, 8 gives Q3 = 7; IQR = 2. Lower fence = 5 - 3 = 2; upper fence = 7 + 3 = 10. All values (4 to 8) lie inside: no outliers.
Check with z-scores: the most extreme values are 1 and 11 in Set 1, z = ±5/3.16 = ±1.58, and 4 and 8 in Set 2, z = ±2/1.13 = ±1.77 - all well within ±3.
Conclusion: neither dataset has an outlier.', null, '[{"point": "Method: 1.5 x IQR rule (or z-scores beyond ±3/ box plot) stated", "marks": 1}, {"point": "Set 1: Q1 = 3.5, Q3 = 8.5, IQR = 5; fences 3.5 - 7.5 = -4 and 8.5 + 7.5 = 16; all values 1 to 11 inside - no outlier", "marks": 1.5}, {"point": "Set 2: Q1 = 5, Q3 = 7, IQR = 2; fences 5 - 3 = 2 and 7 + 3 = 10; values 4 to 8 inside - no outlier", "marks": 1.5}, {"point": "Check with z-scores (largest |z|: Set 1 (11 - 6)/3.16 = 1.58; Set 2 (8 - 6)/1.13 = 1.77, all below 3) and conclusion: no outliers in either dataset", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Statistics", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
The table below shows the observations of weight loss for individuals who were on different diets (A, B, C and D).
Diet A: 9.9, 9.6, 8.0, 4.9, 10.2
Diet B: 9.5, 3.8, 11.5, 9.2, 4.5
Diet C: 10.8, 10.2, 14.4, 8.7, 12.2
Diet D: 13.2, 9.5, 10.6, 9.9, 9.5
Using the information provided in the table above, you as a statistician are given an assignment to check whether there is a difference in the mean weight loss for individuals who were on different diets. Based on the information provided, you will do an ANOVA (Analysis of Variance) test.

1. What would be your null and alternative hypothesis? (5 marks)', 'Null hypothesis H0: µA = µB = µC = µD - the population mean weight loss is the same for all four diets.
Alternative hypothesis H1: at least one population mean differs from the others (the means are not all equal).
(One-way ANOVA, k = 4 groups, n = 5 each, α = 0.05.)', null, '[{"point": "H0: µA = µB = µC = µD - the mean weight loss is the same for all four diets", "marks": 2.5}, {"point": "H1: at least one diet''s mean weight loss differs from the others (not all means are equal) - not ''all different''", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Statistics", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2020-case1', 1, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
The table below shows the observations of weight loss for individuals who were on different diets (A, B, C and D).
Diet A: 9.9, 9.6, 8.0, 4.9, 10.2
Diet B: 9.5, 3.8, 11.5, 9.2, 4.5
Diet C: 10.8, 10.2, 14.4, 8.7, 12.2
Diet D: 13.2, 9.5, 10.6, 9.9, 9.5
Using the information provided in the table above, you as a statistician are given an assignment to check whether there is a difference in the mean weight loss for individuals who were on different diets. Based on the information provided, you will do an ANOVA (Analysis of Variance) test.

2. Calculate and provide the missing information in the table below. An example of the missing information for Diet A is provided.
Diet | No. of observations | Sum | Average | Variance
Example A | 5 | 42.6 | 8.52 | 4.82
B | | | |
C | | | |
D | | | | (10 marks)', 'Sample variance s² = Σ(x - x̄)²/(n - 1), as in the example for A (19.268/4 = 4.82).
Diet B: n = 5; sum = 9.5 + 3.8 + 11.5 + 9.2 + 4.5 = 38.5; average = 38.5/5 = 7.70; deviations 1.8, -3.9, 3.8, 1.5, -3.2; squares 3.24 + 15.21 + 14.44 + 2.25 + 10.24 = 45.38; variance = 45.38/4 = 11.35.
Diet C: n = 5; sum = 10.8 + 10.2 + 14.4 + 8.7 + 12.2 = 56.3; average = 11.26; deviations -0.46, -1.06, 3.14, -2.56, 0.94; squares 0.2116 + 1.1236 + 9.8596 + 6.5536 + 0.8836 = 18.632; variance = 4.66.
Diet D: n = 5; sum = 13.2 + 9.5 + 10.6 + 9.9 + 9.5 = 52.7; average = 10.54; deviations 2.66, -1.04, 0.06, -0.64, -1.04; squares 7.0756 + 1.0816 + 0.0036 + 0.4096 + 1.0816 = 9.652; variance = 2.41.', null, '[{"point": "Diet B: n = 5, sum = 38.5, average = 7.70, variance = 45.38/4 = 11.35", "marks": 3.5}, {"point": "Diet C: n = 5, sum = 56.3, average = 11.26, variance = 18.632/4 = 4.66", "marks": 3.5}, {"point": "Diet D: n = 5, sum = 52.7, average = 10.54, variance = 9.652/4 = 2.41 (sample variance with n - 1)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Statistics", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2020-case1', 2, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
The table below shows the observations of weight loss for individuals who were on different diets (A, B, C and D).
Diet A: 9.9, 9.6, 8.0, 4.9, 10.2
Diet B: 9.5, 3.8, 11.5, 9.2, 4.5
Diet C: 10.8, 10.2, 14.4, 8.7, 12.2
Diet D: 13.2, 9.5, 10.6, 9.9, 9.5
Using the information provided in the table above, you as a statistician are given an assignment to check whether there is a difference in the mean weight loss for individuals who were on different diets. Based on the information provided, you will do an ANOVA (Analysis of Variance) test.

3. Calculate the following and complete the ANOVA table (the p-value for Between Group is given as 0.11):
Source of variation | Sum of squares (SS) | Degrees of freedom (df) | Mean square (MS) | F-stat | F-critical | P-value
Between Group | | | | | | 0.11
Within Group | | | | | |
Total | | | | | |
(i) the sums of squares, (ii) the degrees of freedom, (iii) the mean squares, (iv) the F-statistic and the F-critical value. (30 marks)', 'Totals: N = 20, k = 4, grand total = 42.6 + 38.5 + 56.3 + 52.7 = 190.1, grand mean = 190.1/20 = 9.505.
(i) Between-group sum of squares: SSB = Σ nj(x̄j - x̄)² = 5[(8.52 - 9.505)² + (7.70 - 9.505)² + (11.26 - 9.505)² + (10.54 - 9.505)²] = 5[0.9702 + 3.2580 + 3.0800 + 1.0712] = 5 x 8.3795 = 41.90.
Within-group sum of squares: SSW = Σ(nj - 1)sj² = 4(4.817 + 11.345 + 4.658 + 2.413) = 4 x 23.233 = 92.93.
Total: SST = 41.90 + 92.93 = 134.83 (the same as Σ(x - 9.505)² over all 20 values).
(ii) Degrees of freedom: between = k - 1 = 3; within = N - k = 16; total = N - 1 = 19.
(iii) Mean squares: MSB = 41.90/3 = 13.97; MSW = 92.93/16 = 5.81.
(iv) F = MSB/MSW = 13.97/5.81 = 2.40. F-critical from the F table at α = 0.05 with df (3, 16) = 3.24. The p-value is 0.105, about 0.11 (as given).
Completed table:
Between Group: SS 41.90, df 3, MS 13.97, F 2.40, F-critical 3.24, p 0.11
Within Group: SS 92.93, df 16, MS 5.81
Total: SS 134.83, df 19', null, '[{"point": "(i) Grand mean = 190.1/20 = 9.505; SSB = Σ nj(x̄j - x̄)² = 5(0.9702 + 3.2580 + 3.0800 + 1.0712) = 41.90", "marks": 6}, {"point": "(i) SSW = Σ (nj - 1)sj² = 4(4.817 + 11.345 + 4.658 + 2.413) = 92.93; SST = SSB + SSW = 134.83 (check Σ(x - x̄)²)", "marks": 6}, {"point": "(ii) df between = k - 1 = 3; df within = N - k = 20 - 4 = 16; df total = N - 1 = 19", "marks": 6}, {"point": "(iii) MSB = 41.90/3 = 13.97; MSW = 92.93/16 = 5.81", "marks": 6}, {"point": "(iv) F = MSB/MSW = 13.97/5.81 = 2.40; F-critical (α = 0.05, df 3 and 16) = 3.24; p = 0.11 (0.105)", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Statistics", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2020-case1', 3, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 18.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 7.5, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 4.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
The table below shows the observations of weight loss for individuals who were on different diets (A, B, C and D).
Diet A: 9.9, 9.6, 8.0, 4.9, 10.2
Diet B: 9.5, 3.8, 11.5, 9.2, 4.5
Diet C: 10.8, 10.2, 14.4, 8.7, 12.2
Diet D: 13.2, 9.5, 10.6, 9.9, 9.5
Using the information provided in the table above, you as a statistician are given an assignment to check whether there is a difference in the mean weight loss for individuals who were on different diets. Based on the information provided, you will do an ANOVA (Analysis of Variance) test.

4. At α = 0.05 level of significance, is there sufficient evidence to conclude that the mean weight loss differs by diets? (5 marks)', 'Decision rule: reject H0 if F > F(0.05; 3, 16) = 3.24, or equivalently if p < 0.05.
Here F = 2.40 < 3.24 and p = 0.11 > 0.05, so we fail to reject H0.
Conclusion: at the 5% level there is not sufficient evidence to conclude that the mean weight loss differs by diet. Diet C has the highest sample mean (11.26) and Diet B the lowest (7.70), but with these small samples and large within-diet variation the differences could be due to chance.', null, '[{"point": "Decision rule: reject H0 if F > F-critical (3.24) or p < 0.05", "marks": 1.5}, {"point": "F = 2.40 < 3.24 and p = 0.11 > 0.05: fail to reject (do not reject) H0", "marks": 2}, {"point": "Conclusion in context: not sufficient evidence at the 5% level that mean weight loss differs among the four diets (differences in sample means may be due to chance)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Statistics", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2020-case1', 4, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
The table below shows the production of potatoes (MT) by dzongkhag in 2018 and 2019 according to the Ministry of Agriculture & Forests, with summary statistics.
Dzongkhag: 2018 | 2019
Bumthang: 3,926.07 | 4,007.93
Chhukha: 2,515.55 | 2,420.65
Dagana: 140.96 | 283.39
Gasa: 118.58 | 185.24
Haa: 2,267.68 | 1,512.00
Lhuentse: 711.47 | 593.20
Monggar: 3,235.33 | 3,171.93
Paro: 4,661.30 | 4,246.45
Pema Gatshel: 1,236.13 | 1,356.54
Punakha: 154.93 | 173.71
Samdrup Jongkhar: 536.11 | 1,102.89
Samtse: 226.12 | 433.88
Sarpang: 197.10 | 364.76
Thimphu: 1,820.06 | 1,470.04
Trashigang: 4,400.06 | 4,222.53
Trashi Yangtse: 1,697.88 | 1,476.45
Trongsa: 448.72 | 627.24
Tsirang: 219.87 | 265.78
Wangdue Phodrang: 15,661.85 | 15,569.87
Zhemgang: 102.24 | 75.78
Mean: 2,214 | 2,178
SD: 3,514 | 3,452
n: 20 | 20
Using the above information, you will conduct a two-sample t-test with unequal variances to test whether the mean production of potatoes differs by year at α = 0.05 level of significance.

1. What would be your null and alternative hypothesis? (10 marks)', 'Let µ1 be the population mean potato production per dzongkhag in 2018 and µ2 that in 2019.
Null hypothesis H0: µ1 = µ2 (µ1 - µ2 = 0) - the mean production of potatoes does not differ between 2018 and 2019.
Alternative hypothesis H1: µ1 ≠ µ2 - the mean production differs between the years. This is two-sided (two-tailed) because the question asks whether the means differ, not whether one is larger.
Test: two-sample t-test with unequal variances (Welch), α = 0.05.', null, '[{"point": "Defines the parameters: µ1 = mean potato production per dzongkhag in 2018, µ2 = in 2019", "marks": 2}, {"point": "H0: µ1 = µ2 (µ1 - µ2 = 0) - mean production does not differ between the years", "marks": 3.5}, {"point": "H1: µ1 ≠ µ2 (two-sided, because the question asks whether it ''differs'')", "marks": 3.5}, {"point": "States α = 0.05 and the test: two-sample (Welch) t-test with unequal variances", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Statistics", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2020-case2', 1, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
The table below shows the production of potatoes (MT) by dzongkhag in 2018 and 2019 according to the Ministry of Agriculture & Forests, with summary statistics.
Dzongkhag: 2018 | 2019
Bumthang: 3,926.07 | 4,007.93
Chhukha: 2,515.55 | 2,420.65
Dagana: 140.96 | 283.39
Gasa: 118.58 | 185.24
Haa: 2,267.68 | 1,512.00
Lhuentse: 711.47 | 593.20
Monggar: 3,235.33 | 3,171.93
Paro: 4,661.30 | 4,246.45
Pema Gatshel: 1,236.13 | 1,356.54
Punakha: 154.93 | 173.71
Samdrup Jongkhar: 536.11 | 1,102.89
Samtse: 226.12 | 433.88
Sarpang: 197.10 | 364.76
Thimphu: 1,820.06 | 1,470.04
Trashigang: 4,400.06 | 4,222.53
Trashi Yangtse: 1,697.88 | 1,476.45
Trongsa: 448.72 | 627.24
Tsirang: 219.87 | 265.78
Wangdue Phodrang: 15,661.85 | 15,569.87
Zhemgang: 102.24 | 75.78
Mean: 2,214 | 2,178
SD: 3,514 | 3,452
n: 20 | 20
Using the above information, you will conduct a two-sample t-test with unequal variances to test whether the mean production of potatoes differs by year at α = 0.05 level of significance.

2. What is the value of the t-statistic? (10 marks)', 't = (x̄1 - x̄2) / √(s1²/n1 + s2²/n2)
s1²/n1 = 3514²/20 = 12,348,196/20 = 617,409.8
s2²/n2 = 3452²/20 = 11,916,304/20 = 595,815.2
Standard error = √(617,409.8 + 595,815.2) = √1,213,225 = 1,101.5
t = (2214 - 2178)/1101.5 = 36/1101.5 = 0.033 (about 0.03).', null, '[{"point": "Formula t = (x̄1 - x̄2)/√(s1²/n1 + s2²/n2)", "marks": 3}, {"point": "s1²/n1 = 3514²/20 = 617,410; s2²/n2 = 3452²/20 = 595,815; sum = 1,213,225; standard error = 1,101.5", "marks": 4}, {"point": "t = (2214 - 2178)/1101.5 = 36/1101.5 = 0.033", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Statistics", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2020-case2', 2, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
The table below shows the production of potatoes (MT) by dzongkhag in 2018 and 2019 according to the Ministry of Agriculture & Forests, with summary statistics.
Dzongkhag: 2018 | 2019
Bumthang: 3,926.07 | 4,007.93
Chhukha: 2,515.55 | 2,420.65
Dagana: 140.96 | 283.39
Gasa: 118.58 | 185.24
Haa: 2,267.68 | 1,512.00
Lhuentse: 711.47 | 593.20
Monggar: 3,235.33 | 3,171.93
Paro: 4,661.30 | 4,246.45
Pema Gatshel: 1,236.13 | 1,356.54
Punakha: 154.93 | 173.71
Samdrup Jongkhar: 536.11 | 1,102.89
Samtse: 226.12 | 433.88
Sarpang: 197.10 | 364.76
Thimphu: 1,820.06 | 1,470.04
Trashigang: 4,400.06 | 4,222.53
Trashi Yangtse: 1,697.88 | 1,476.45
Trongsa: 448.72 | 627.24
Tsirang: 219.87 | 265.78
Wangdue Phodrang: 15,661.85 | 15,569.87
Zhemgang: 102.24 | 75.78
Mean: 2,214 | 2,178
SD: 3,514 | 3,452
n: 20 | 20
Using the above information, you will conduct a two-sample t-test with unequal variances to test whether the mean production of potatoes differs by year at α = 0.05 level of significance.

3. What is the approximate p-value? [hint: refer to the t-distribution table] (20 marks)', 'Degrees of freedom (Welch-Satterthwaite):
df = (617,409.8 + 595,815.2)² / [617,409.8²/19 + 595,815.2²/19] = 1,213,225² / [(3.812 x 10^11 + 3.550 x 10^11)/19] = 1.4719 x 10^12 / 3.875 x 10^10 ≈ 38.
(A conservative choice is df = min(n1, n2) - 1 = 19.)
From the t-table: for df = 19 the upper-tail probability 0.25 corresponds to t = 0.688 (for df 30-40 about 0.68). Our t = 0.033 is far smaller than 0.688, so the upper-tail probability is greater than 0.25 and the two-tailed p-value is greater than 2 x 0.25 = 0.50.
Approximate p-value: p > 0.50 (two-tailed); computed exactly it is about 0.97, because t is almost 0.', null, '[{"point": "Degrees of freedom: Welch df = (s1²/n1 + s2²/n2)² / [(s1²/n1)²/(n1 - 1) + (s2²/n2)²/(n2 - 1)] ≈ 38 (or conservative df = min(n1, n2) - 1 = 19)", "marks": 6}, {"point": "Table: at df 19 (or 30-40) the smallest tabled value is about 0.68-0.69 for upper-tail 0.25; t = 0.033 is far below it", "marks": 6}, {"point": "So one-tail p > 0.25 and two-tailed p > 0.50", "marks": 5}, {"point": "Exact value about 0.97 (two-tailed) - t is almost 0", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Statistics", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2020-case2', 3, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
The table below shows the production of potatoes (MT) by dzongkhag in 2018 and 2019 according to the Ministry of Agriculture & Forests, with summary statistics.
Dzongkhag: 2018 | 2019
Bumthang: 3,926.07 | 4,007.93
Chhukha: 2,515.55 | 2,420.65
Dagana: 140.96 | 283.39
Gasa: 118.58 | 185.24
Haa: 2,267.68 | 1,512.00
Lhuentse: 711.47 | 593.20
Monggar: 3,235.33 | 3,171.93
Paro: 4,661.30 | 4,246.45
Pema Gatshel: 1,236.13 | 1,356.54
Punakha: 154.93 | 173.71
Samdrup Jongkhar: 536.11 | 1,102.89
Samtse: 226.12 | 433.88
Sarpang: 197.10 | 364.76
Thimphu: 1,820.06 | 1,470.04
Trashigang: 4,400.06 | 4,222.53
Trashi Yangtse: 1,697.88 | 1,476.45
Trongsa: 448.72 | 627.24
Tsirang: 219.87 | 265.78
Wangdue Phodrang: 15,661.85 | 15,569.87
Zhemgang: 102.24 | 75.78
Mean: 2,214 | 2,178
SD: 3,514 | 3,452
n: 20 | 20
Using the above information, you will conduct a two-sample t-test with unequal variances to test whether the mean production of potatoes differs by year at α = 0.05 level of significance.

4. At α = 0.05 level of significance, is there sufficient evidence to conclude that the mean production of potatoes differs by year? (10 marks)', 'Decision rule: reject H0 if p < 0.05, or if |t| exceeds the two-tailed critical value (t0.025 = 2.093 at df 19; about 2.024 at df 38).
Here |t| = 0.033 is far below the critical value and p (> 0.50; about 0.97) is much larger than 0.05, so we fail to reject H0.
Conclusion: at the 5% level there is not sufficient evidence that the mean production of potatoes per dzongkhag differs between 2018 (2,214 MT) and 2019 (2,178 MT); the small difference can be explained by chance.
Comment: the data are strongly right-skewed (Wangdue Phodrang produces about 15,600 MT, far above the other dzongkhags), which inflates the standard deviations, and the same 20 dzongkhags are measured in both years. A paired t-test on the year-to-year differences would be more appropriate; it gives t = 0.59 with 19 df (p ≈ 0.57) - the same conclusion.', null, '[{"point": "Decision rule: reject H0 if p < 0.05 or |t| > t-critical (two-tailed: 2.093 at df 19; about 2.024 at df 38)", "marks": 3}, {"point": "|t| = 0.033 < t-critical and p (> 0.5, about 0.97) > 0.05: fail to reject H0", "marks": 3}, {"point": "Conclusion: no sufficient evidence that mean potato production per dzongkhag differs between 2018 and 2019 (2214 vs 2178 MT)", "marks": 2}, {"point": "Comment: very large SD (Wangdue Phodrang outlier, skewed data) and the same dzongkhags in both years - a paired t-test on the differences would be more suitable (t = 0.59, p = 0.57: same conclusion)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Statistics", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2020-case2', 4, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Variables can be categorical or numerical. Which one of the following is a NUMERICAL (quantitative) variable?', null, 'Income in Nu is measured on a numerical (ratio) scale. Blood group and dzongkhag are categorical; gender stays categorical even when coded with numbers.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Gender of students coded 0 = male and 1 = female', false, 1), ('B', 'Dzongkhag of residence of households', false, 2), ('C', 'Monthly household income in Ngultrum', true, 3), ('D', 'Blood group of patients', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Using the formula percentile rank = (number of values below x + 0.5) / n x 100, what is the percentile rank of a score of 30 among the scores 15, 20, 30, 40 and 75?', null, 'Two values (15, 20) are below 30 and n = 5: (2 + 0.5)/5 x 100 = 50.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '75th percentile', false, 1), ('B', '40th percentile', false, 2), ('C', '50th percentile', true, 3), ('D', '60th percentile', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The box-and-whisker plot shows the waiting time in minutes of a sample of 27 customers who called a help line. What is the interquartile range (IQR) of the waiting times?', null, 'From the plot Q1 = 8 and Q3 = 20 (median 14, minimum 6, maximum 22): IQR = Q3 - Q1 = 20 - 8 = 12 minutes. 16 is the range.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), '/papers/me/tech3-stat-2020-boxplot.png')
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '16 minutes', false, 1), ('B', '14 minutes', false, 2), ('C', '6 minutes', false, 3), ('D', '12 minutes', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The histogram shows a set of 39 observations with the frequency listed above each bar. Which best describes the shape of the distribution?', null, 'Most observations are in the lower classes and a long tail of small bars (2, 1, 1, 1) stretches to the right: positively (right) skewed, so the mean is greater than the median.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), '/papers/me/tech3-stat-2020-histogram.png')
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Skewed to the right (positively skewed)', true, 1), ('B', 'Skewed to the left (negatively skewed)', false, 2), ('C', 'Uniform', false, 3), ('D', 'Symmetric', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Ministry of Health (MoH) conducted drug tests of 10,000 individuals in 2019. The summary of the test results:
Drug user: tested positive 495, tested negative 5, total 500
Non-user: tested positive 95, tested negative 9,405, total 9,500
Total: tested positive 590, tested negative 9,410, total 10,000
What is the probability that a drug user tests negative, P(negative | drug user)?', null, 'Among the 500 drug users, 5 tested negative: 5/500 = 0.01. (0.0005 = 5/9410 is P(user | negative).)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0.0005', false, 1), ('B', '0.01', true, 2), ('C', '0.05', false, 3), ('D', '0.99', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The data 12, 15, 18, 20, 25 have mean 18 and median 18. It was found later that 25 should have been 35. What are the new mean and median?', null, 'The sum rises by 10 (from 90 to 100), so the mean becomes 100/5 = 20; the middle value is still 18, so the median does not change.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mean = 20, median = 20', false, 1), ('B', 'Mean = 18, median = 18', false, 2), ('C', 'Mean = 18, median = 20', false, 3), ('D', 'Mean = 20, median = 18', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Dataset X = 5, 6, 7 and dataset Y = 1, 6, 11. Which of the following is NOT true?', null, 'Both have mean and median 6; the range of X is 2 and of Y is 10, so Y (not X) has the larger range and larger SD.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Y has a larger standard deviation than X.', false, 1), ('B', 'X and Y have the same median.', false, 2), ('C', 'X and Y have the same mean.', false, 3), ('D', 'X has a larger range than Y.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If Z is a standard normal variable, P(Z > 1.96) is', null, 'The area to the left of 1.96 is 0.9750, so P(Z > 1.96) = 1 - 0.9750 = 0.025.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'N8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0.95', false, 1), ('B', '0.025', true, 2), ('C', '0.05', false, 3), ('D', '0.975', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The heights of students who appeared for the RCSC Preliminary Exam (PE) are normally distributed with a mean of 150 cm and a standard deviation of 20 cm. What proportion of students'' heights are between 130 cm and 190 cm?', null, 'z = (130 - 150)/20 = -1 and z = (190 - 150)/20 = 2: 0.9772 - 0.1587 = 0.8185.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'N9', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0.8185', true, 1), ('B', '0.9544', false, 2), ('C', '0.8413', false, 3), ('D', '0.6826', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The heights of students who appeared for the RCSC Preliminary Exam (PE) are normally distributed with a mean of 150 cm and a standard deviation of 20 cm. What proportion of students'' heights are above 190 cm?', null, 'z = (190 - 150)/20 = 2; P(Z > 2) = 1 - 0.9772 = 0.0228.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'N10', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0.0456', false, 1), ('B', '0.1587', false, 2), ('C', '0.0228', true, 3), ('D', '0.9772', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A dataset has minimum 10, Q1 = 50, median = 60, Q3 = 66, maximum 70 and mean 52. The distribution is most likely', null, 'The mean (52) is below the median (60) and the lower tail (10 to 50) is much longer than the upper tail (66 to 70): skewed to the left (negatively skewed).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'N11', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Skewed to the left', true, 1), ('B', 'Symmetric', false, 2), ('C', 'Skewed to the right', false, 3), ('D', 'Uniform', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A sample has mean 4.10 and standard deviation 0.71. Its coefficient of variation (CV) is about', null, 'CV = SD/mean x 100 = 0.71/4.10 x 100 = 17.3%.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'N12', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '5.8%', false, 1), ('B', '71%', false, 2), ('C', '50%', false, 3), ('D', '17.3%', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N12';
commit;

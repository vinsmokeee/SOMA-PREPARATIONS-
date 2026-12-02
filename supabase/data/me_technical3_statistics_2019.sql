-- ME Paper III (Technical, Statistics): BCSE 2019, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'statistics', 'Statistics' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'statistics') is null then raise exception 'unknown specialisation statistics'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The National Statistics Bureau (NSB) wants to study the use of statistics by civil servants and decides to select 100 civil servants from a list of almost 26,355 regular civil servants as on 31st January 2019. The 100 civil servants selected in the study are called', null, 'The 100 civil servants actually selected from the list form the sample.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Statistics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Sample', true, 1), ('B', 'Statistics', false, 2), ('C', 'Parameter', false, 3), ('D', 'Population', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Director of the Royal Civil Service Commission (RCSC) instructs the statistical officer in the commission to conduct a job satisfaction survey of all of the almost 26,355 regular civil servants in the country. All the civil servants included in the study are called', null, 'All the civil servants in the study (the whole group of interest) form the population.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Statistics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Statistics', false, 1), ('B', 'Sample', false, 2), ('C', 'Parameter', false, 3), ('D', 'Population', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The box-and-whisker plot of the distance travelled by students to school is shown below. What is the median distance travelled by all students to school?', null, 'The line inside the box is the median, at a distance of 5.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Statistics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), '/papers/me/tech3-statistics-2019-boxplot.png')
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '10', false, 1), ('B', '15', false, 2), ('C', '20', false, 3), ('D', '5', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Descriptive statistics consists of procedures used to', null, 'Descriptive statistics summarise and describe data; inference about a population from a sample is inferential statistics.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Statistics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'summarise the information and describe the characteristics of a set of data.', true, 1), ('B', 'make inferences about population characteristics from information contained in a sample.', false, 2), ('C', 'All of the above.', false, 3), ('D', 'decide how large a sample should be taken.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A small corporation employs 100 people. Which descriptive measure would best characterise a typical employee''s salary?', null, 'Salaries are usually skewed by a few high earners, so the median best describes a typical salary.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Statistics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Variance', false, 1), ('B', 'Mode', false, 2), ('C', 'Median', true, 3), ('D', 'Mean', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A disadvantage of the range as a measure of dispersion is that', null, 'The range uses only the largest and smallest values, so it ignores the rest of the data and is sensitive to outliers.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Statistics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'it can be distorted by a large mean.', false, 1), ('B', 'All of the above.', false, 2), ('C', 'it is based on only two observations.', true, 3), ('D', 'it is not in the same units as the original data.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The measure of central tendency which separates the lower 50% of a set of values from the upper 50% of the set is called the', null, 'The median is the middle value: half the values lie below it and half above.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Statistics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Interquartile range', false, 1), ('B', 'Mode', false, 2), ('C', 'Mean', false, 3), ('D', 'Median', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Given a frequency distribution that has positive skewness,', null, 'In a positively (right) skewed distribution the long right tail pulls the mean above the median (mean > median > mode).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Statistics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the mean will be greater than the median.', true, 1), ('B', 'none of the above is necessarily true.', false, 2), ('C', 'the mode will be greater than the median.', false, 3), ('D', 'the mode will be greater than the mean.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which measures of central tendency are least affected when an extremely low or an extremely high value is added to a given set of data?', null, 'The mode and median depend on the frequency and position of values, not their size, so one extreme value barely affects them; the mean is pulled towards it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Statistics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mean and median.', false, 1), ('B', 'Mean and mode.', false, 2), ('C', 'Mode and median.', true, 3), ('D', 'None of the above.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'You are told that a population has a mean of 40 and there is no variance. What can you conclude from this?', null, 'Zero variance means no value differs from the mean, so every element equals 40.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Statistics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'There is only one element in the population.', false, 1), ('B', 'None of the above.', false, 2), ('C', 'All the elements in the population are 40.', true, 3), ('D', 'Someone has made a mistake.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The IQ of students has been categorised and presented in the histogram below. The IQ of students is grouped into three categories on the x-axis and the number of students in each IQ category is shown on the y-axis. What is the total number of students?', null, '6 + 11 + 3 = 20 students.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Statistics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), '/papers/me/tech3-statistics-2019-iq-histogram.png')
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '10', false, 1), ('B', '40', false, 2), ('C', '30', false, 3), ('D', '20', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The IQ of students has been categorised and presented in the histogram below. The IQ of students is grouped into three categories on the x-axis and the number of students in each IQ category is shown on the y-axis. What is the total number of students with IQ between 75 and 95?', null, 'The 75-95 bar has a frequency of 6.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Statistics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), '/papers/me/tech3-statistics-2019-iq-histogram.png')
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '17', false, 1), ('B', '6', true, 2), ('C', 'None of the above.', false, 3), ('D', '11', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The IQ of students has been categorised and presented in the histogram below. The IQ of students is grouped into three categories on the x-axis and the number of students in each IQ category is shown on the y-axis. What is the total number of students with IQ greater than 95 but less than 135?', null, '95-115 and 115-135: 11 + 3 = 14 students.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Statistics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), '/papers/me/tech3-statistics-2019-iq-histogram.png')
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '11', false, 1), ('B', '14', true, 2), ('C', '3', false, 3), ('D', 'None of the above.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The variable X represents the number of times a student visits hospital in a month. The table gives X and its probabilities: X = 0, 1, 2, 3 with P(x) = 0.1, 0.3, 0.4, 0.2. The average (mean) number of times a student visits hospital in a month is', null, 'E(X) = 0(0.1) + 1(0.3) + 2(0.4) + 3(0.2) = 1.7.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Statistics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0.25', false, 1), ('B', '0.35', false, 2), ('C', '1.5', false, 3), ('D', '1.70', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The variable X represents the number of times a student visits hospital in a month. The table gives X and its probabilities: X = 0, 1, 2, 3 with P(x) = 0.1, 0.3, 0.4, 0.2. The variance of the number of times a student visits hospital in a month is', null, 'E(X²) = 0.3 + 1.6 + 1.8 = 3.7; Var(X) = 3.7 - 1.7² = 0.81.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Statistics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0.81', true, 1), ('B', '1.25', false, 2), ('C', '0.85', false, 3), ('D', '1.67', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The ages of all the boys in a class are 38, 26, 13, 41 and 22. What is the population variance?', null, 'Mean = 140/5 = 28; squared deviations 100 + 4 + 225 + 169 + 36 = 534; 534/5 = 106.8.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Statistics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '240.3', false, 1), ('B', '91.4', false, 2), ('C', '106.8', true, 3), ('D', '42.4', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The value of z0 such that P(Z < z0) = 0.8531, where Z is a standard normal variable, is', null, 'From the z table, Φ(1.05) = 0.8531, so z0 = 1.05.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Statistics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0.8051', false, 1), ('B', '0.0500', false, 2), ('C', '1.0500', true, 3), ('D', '0.8023', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If Z is a standard normal variable, then P(Z > 0) is', null, 'The standard normal is symmetric about 0, so half the area lies above 0.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Statistics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1.0', false, 1), ('B', '0.5', true, 2), ('C', '0', false, 3), ('D', 'None of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The scores on a statistics subject are normally distributed with a mean score of 50 and a standard deviation of 15. A sample of 25 students selected from the student population produced a mean score of 55. If a student is selected at random, the probability that the student will obtain a score of 55 or more is', null, 'z = (55 - 50)/15 = 0.33; P(Z ≥ 0.33) = 1 - 0.6293 = 0.3707.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Statistics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0.6293', false, 1), ('B', '0.3707', true, 2), ('C', '0.1293', false, 3), ('D', '0.4525', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The scores on a statistics subject are normally distributed with a mean score of 50 and a standard deviation of 15. A sample of 25 students selected from the student population produced a mean score of 55. From the sample of 25 students, the standard error of the sample mean score is', null, 'SE = σ/√n = 15/√25 = 3.0.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Statistics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '3.0', true, 1), ('B', '9.0', false, 2), ('C', '0.6', false, 3), ('D', '15.0', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The scores on a statistics subject are normally distributed with a mean score of 50 and a standard deviation of 15. A sample of 25 students selected from the student population produced a mean score of 55. From the sample of 25 students, the probability of obtaining a sample mean score of 55 or more is', null, 'z = (55 - 50)/3 = 1.67; P(Z ≥ 1.67) = 1 - 0.9525 = 0.0475.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Statistics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0.0475', true, 1), ('B', '0.0485', false, 2), ('C', '0.4525', false, 3), ('D', '0.4515', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The quality control manager at a light bulb factory needs to estimate the mean life of a large shipment of light bulbs. The population standard deviation is 100 hours. A random sample of 64 light bulbs gives a sample mean life of 350 hours. What is the 95% confidence interval estimate of the population mean?', null, '350 ± 1.96 x 100/√64 = 350 ± 24.5 = (325.5, 374.5).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Statistics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '(330.0, 375.0)', false, 1), ('B', '(330.5, 375.5)', false, 2), ('C', '(325.5, 374.5)', true, 3), ('D', '(329.4, 370.6)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What does the normal distribution curve look like?', null, 'The normal curve is bell-shaped and symmetric.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Statistics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A circle.', false, 1), ('B', 'A bell.', true, 2), ('C', 'A straight line.', false, 3), ('D', 'A square.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The total area under the normal distribution curve is equal to', null, 'The total area under any probability density curve, including the normal curve, is 1.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Statistics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '100', false, 1), ('B', '0', false, 2), ('C', 'None of the above.', false, 3), ('D', '1', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Under the 68-95-99.7 empirical rule for a unimodal, symmetric distribution, about 68% of the values fall within', null, 'About 68% of values lie within 1 SD of the mean (95% within 2, 99.7% within 3).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Statistics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0 standard deviations of the mean.', false, 1), ('B', '1 standard deviation of the mean.', true, 2), ('C', '2 standard deviations of the mean.', false, 3), ('D', '3 standard deviations of the mean.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A normal distribution has a mean of 36, and 19% of the values are above 50. What is the standard deviation?', null, 'P(Z > z) = 0.19 gives z ≈ 0.88; σ = (50 - 36)/0.88 ≈ 15.91.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Statistics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '16.0', false, 1), ('B', '15.91', true, 2), ('C', '16.91', false, 3), ('D', '15.0', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The price of a litre of petrol in Thimphu is normally distributed with a mean of Nu. 60 and a standard deviation of Nu. 5. What is the probability that, at a randomly chosen petrol station in Thimphu, the price of petrol will be between Nu. 60 and Nu. 65?', null, 'z = 0 to 1: P = 0.8413 - 0.5 = 0.3413.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Statistics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0.3413', true, 1), ('B', '0.3159', false, 2), ('C', '0.3643', false, 3), ('D', '0.1587', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The price of a litre of petrol in Thimphu is normally distributed with a mean of Nu. 60 and a standard deviation of Nu. 5. What is the probability that, at a randomly chosen petrol station in Thimphu, the price of petrol will be between Nu. 55 and Nu. 60?', null, 'z = -1 to 0: by symmetry P = 0.3413.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Statistics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0.1587', false, 1), ('B', '0.3643', false, 2), ('C', '0.3159', false, 3), ('D', '0.3413', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The price of a litre of petrol in Thimphu is normally distributed with a mean of Nu. 60 and a standard deviation of Nu. 5. What percentage of the petrol stations have prices between Nu. 55 and Nu. 65?', null, 'z = -1 to 1: 2 x 0.3413 = 0.6826, about 68.26%.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Statistics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0.6826 (68.26%)', true, 1), ('B', '0.6500 (65.00%)', false, 2), ('C', 'None of the above.', false, 3), ('D', '0.6000 (60.00%)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Descriptive and inferential statistics, population and sample, and parameters and statistics are basic concepts of statistics. Differentiate between the following:

a) Descriptive and inferential statistics (2 marks)', 'a) Descriptive statistics organise, summarise and present data - for example with frequency tables, charts, the mean, median and standard deviation - and describe only the data that were collected. Inferential statistics use data from a sample to draw conclusions about a larger population, for example estimating a population mean with a confidence interval or testing a hypothesis, and they state the uncertainty (margin of error, p-value) of those conclusions.', null, '[{"point": "Descriptive: organises, summarises and presents data (tables, graphs, mean, SD) and describes only the data in hand; inferential: uses sample data to draw conclusions/ generalise about a population (estimation, confidence intervals, hypothesis tests) with a measure of uncertainty", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Statistics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2019-s1', 1, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Descriptive and inferential statistics, population and sample, and parameters and statistics are basic concepts of statistics. Differentiate between the following:

b) Population and sample (1.5 marks)', 'b) A population is the complete set of all units of interest in a study (e.g. all 26,355 regular civil servants). A sample is a subset of the population that is actually selected and observed (e.g. 100 civil servants chosen from the list); it is used because studying the whole population is often too costly or slow.', null, '[{"point": "Population: the whole group of units of interest (e.g. all civil servants); sample: a subset of the population actually selected and studied", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Statistics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2019-s1', 2, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Descriptive and inferential statistics, population and sample, and parameters and statistics are basic concepts of statistics. Differentiate between the following:

c) Parameters and statistics (1.5 marks)', 'c) A parameter is a numerical characteristic of a population, such as the population mean µ, standard deviation σ or proportion p; it is fixed but usually unknown. A statistic is a numerical characteristic calculated from a sample, such as the sample mean x̄, standard deviation s or proportion p̂; it varies from sample to sample and is used to estimate the corresponding parameter.', null, '[{"point": "Parameter: a numerical measure describing a population (µ, σ, p), usually unknown and fixed; statistic: a measure computed from a sample (x̄, s, p̂), varies from sample to sample and is used to estimate the parameter", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Statistics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2019-s1', 3, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'S1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The study time and test scores of 200 students are presented in the two-way table below (amount of time spent studying mathematics per day, in minutes, against the score on the mathematics test, in %).
Score 80-100: 0-20 min 0, 21-40 min 4, 41-60 min 16, more than 60 min 20, total 40
Score 60-79: 0-20 min 0, 21-40 min 20, 41-60 min 30, more than 60 min 10, total 60
Score 40-59: 0-20 min 2, 21-40 min 4, 41-60 min 32, more than 60 min 32, total 70
Score 20-39: 0-20 min 10, 21-40 min 2, 41-60 min 8, more than 60 min 0, total 20
Score 0-19: 0-20 min 2, 21-40 min 0, 41-60 min 0, more than 60 min 8, total 10
Total: 0-20 min 14, 21-40 min 30, 41-60 min 86, more than 60 min 70, total 200
Based on the table, answer the following:

a) What is the number of students who studied more than 60 minutes a day and scored 80-100% in mathematics? (1 mark)', 'a) Reading the cell for the 80-100% row and the ''more than 60 minutes'' column: 20 students.', null, '[{"point": "20 students", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Statistics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2019-s2', 1, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The study time and test scores of 200 students are presented in the two-way table below (amount of time spent studying mathematics per day, in minutes, against the score on the mathematics test, in %).
Score 80-100: 0-20 min 0, 21-40 min 4, 41-60 min 16, more than 60 min 20, total 40
Score 60-79: 0-20 min 0, 21-40 min 20, 41-60 min 30, more than 60 min 10, total 60
Score 40-59: 0-20 min 2, 21-40 min 4, 41-60 min 32, more than 60 min 32, total 70
Score 20-39: 0-20 min 10, 21-40 min 2, 41-60 min 8, more than 60 min 0, total 20
Score 0-19: 0-20 min 2, 21-40 min 0, 41-60 min 0, more than 60 min 8, total 10
Total: 0-20 min 14, 21-40 min 30, 41-60 min 86, more than 60 min 70, total 200
Based on the table, answer the following:

b) What is the percentage of students who scored more than 60% in mathematics? (1 mark)', 'b) Students scoring more than 60% are those in the 60-79 and 80-100 bands: 40 + 60 = 100 students; 100/200 x 100 = 50%. (The 60-79 band starts at 60, so strictly ''more than 60%'' could exclude a few students scoring exactly 60; with the grouped data the answer is 50%.)', null, '[{"point": "(40 + 60)/200 = 100/200 = 50% (score bands 60-79 and 80-100)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Statistics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2019-s2', 2, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The study time and test scores of 200 students are presented in the two-way table below (amount of time spent studying mathematics per day, in minutes, against the score on the mathematics test, in %).
Score 80-100: 0-20 min 0, 21-40 min 4, 41-60 min 16, more than 60 min 20, total 40
Score 60-79: 0-20 min 0, 21-40 min 20, 41-60 min 30, more than 60 min 10, total 60
Score 40-59: 0-20 min 2, 21-40 min 4, 41-60 min 32, more than 60 min 32, total 70
Score 20-39: 0-20 min 10, 21-40 min 2, 41-60 min 8, more than 60 min 0, total 20
Score 0-19: 0-20 min 2, 21-40 min 0, 41-60 min 0, more than 60 min 8, total 10
Total: 0-20 min 14, 21-40 min 30, 41-60 min 86, more than 60 min 70, total 200
Based on the table, answer the following:

c) What would be the overall pass percentage in mathematics if the school management set the pass mark at 40%? (1.5 marks)', 'c) With a pass mark of 40%, students in the 40-59, 60-79 and 80-100 bands pass: 70 + 60 + 40 = 170 students; pass percentage = 170/200 x 100 = 85%.', null, '[{"point": "Scores 40 and above: 40 + 60 + 70 = 170; 170/200 = 85%", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Statistics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2019-s2', 3, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'S2c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S2c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The study time and test scores of 200 students are presented in the two-way table below (amount of time spent studying mathematics per day, in minutes, against the score on the mathematics test, in %).
Score 80-100: 0-20 min 0, 21-40 min 4, 41-60 min 16, more than 60 min 20, total 40
Score 60-79: 0-20 min 0, 21-40 min 20, 41-60 min 30, more than 60 min 10, total 60
Score 40-59: 0-20 min 2, 21-40 min 4, 41-60 min 32, more than 60 min 32, total 70
Score 20-39: 0-20 min 10, 21-40 min 2, 41-60 min 8, more than 60 min 0, total 20
Score 0-19: 0-20 min 2, 21-40 min 0, 41-60 min 0, more than 60 min 8, total 10
Total: 0-20 min 14, 21-40 min 30, 41-60 min 86, more than 60 min 70, total 200
Based on the table, answer the following:

d) How much time did most of the students who scored above 80% spend studying, and what percentage of them is this? (1.5 marks)', 'd) Of the 40 students who scored 80-100%, 20 studied more than 60 minutes a day (16 studied 41-60 minutes, 4 studied 21-40 minutes, none 0-20 minutes). So the largest group spent more than 60 minutes a day: 20/40 = 50% of the top scorers.', null, '[{"point": "More than 60 minutes a day: 20 of the 40 students scoring 80-100 = 50% (the largest group)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Statistics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2019-s2', 4, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'S2d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S2d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Investing in Sonam''s Furniture House has a 60% chance of gaining Nu 10,000 and a 40% chance of losing Nu 3,000. What is the expected value of investing in Sonam''s Furniture House?', 'Let X be the gain from the investment: X = +Nu 10,000 with probability 0.6 and X = -Nu 3,000 with probability 0.4.
E(X) = Σ x P(x) = 10,000 x 0.6 + (-3,000) x 0.4 = 6,000 - 1,200 = Nu 4,800.
The expected value is a gain of Nu 4,800: if such an investment were made many times, the average gain per investment would be about Nu 4,800, so it is favourable on average (although any single investment either gains Nu 10,000 or loses Nu 3,000).', null, '[{"point": "Correct set-up: E(X) = Σ x P(x) with gain +10,000 (0.6) and loss -3,000 (0.4)", "marks": 2}, {"point": "Calculation: 6,000 - 1,200", "marks": 2}, {"point": "Answer and interpretation: Nu 4,800 expected gain per investment on average", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Statistics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Assume that the weight of 1-year-old babies in Bhutan is normally distributed with a mean of 9.5 kg and a standard deviation of approximately 1.1 kg. Using the empirical rule of the normal distribution (68-95-99.7), estimate the percentage of 1-year-old babies that meet the following conditions. Draw a sketch and shade the proper region for each.

a) Less than 8.4 kg (2.5 marks)', 'a) z = (8.4 - 9.5)/1.1 = -1, so 8.4 kg is one standard deviation below the mean. About 68% of babies weigh within 1 SD of the mean (8.4 to 10.6 kg), leaving 32% in the two tails, 16% in each. So about 16% of 1-year-olds weigh less than 8.4 kg. Sketch: a bell curve centred at 9.5 with 8.4 and 10.6 marked; shade the left tail below 8.4.', null, '[{"point": "8.4 = µ - 1σ; 68% within ±1σ so 32% outside, half below: about 16%; sketch with left tail below 8.4 shaded", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Statistics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2019-s4', 1, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Assume that the weight of 1-year-old babies in Bhutan is normally distributed with a mean of 9.5 kg and a standard deviation of approximately 1.1 kg. Using the empirical rule of the normal distribution (68-95-99.7), estimate the percentage of 1-year-old babies that meet the following conditions. Draw a sketch and shade the proper region for each.

b) Between 7.3 kg and 11.7 kg (2.5 marks)', 'b) 7.3 = 9.5 - 2 x 1.1 and 11.7 = 9.5 + 2 x 1.1, i.e. within 2 standard deviations of the mean (z = -2 to 2). By the empirical rule about 95% of 1-year-olds weigh between 7.3 kg and 11.7 kg. Sketch: a bell curve centred at 9.5 with 7.3 and 11.7 marked; shade the whole central area between them.', null, '[{"point": "7.3 = µ - 2σ and 11.7 = µ + 2σ: about 95%; sketch with central region shaded", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Statistics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2019-s4', 2, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
A statistics teacher investigates the relationship between the height and weight of 10 students in a class. The height and weight of the 10 students are recorded as follows:
Height (cm): 158, 162, 163, 170, 154, 167, 177, 170, 179, 179
Weight (kg): 48, 57, 57, 60, 45, 55, 62, 65, 70, 68
The most effective way to display such information is a scatterplot, as it gives a visual representation of the relation between the two variables. The relationship can be quantified by calculating the sample correlation coefficient (r), r = Σ(x - x̄)(y - ȳ) / √[Σ(x - x̄)² Σ(y - ȳ)²]. For the height and weight of the 10 students, answer the following.

Q1. Draw a scatterplot showing the relationship between these two variables. (10 marks)', 'Put weight (kg) on the horizontal axis (about 40 to 75 kg) and height (cm) on the vertical axis (about 150 to 185 cm), both labelled with units, and give the plot a title such as ''Height against weight of 10 students''. Plot the 10 points (weight, height): (48, 158), (57, 162), (57, 163), (60, 170), (45, 154), (55, 167), (62, 177), (65, 170), (70, 179), (68, 179). The points rise from the lower left (light, short students such as 45 kg/154 cm) to the upper right (heavy, tall students such as 70 kg/179 cm) and lie fairly close to a straight line: a strong positive linear relationship. (Height on the x-axis and weight on the y-axis is equally acceptable.)', null, '[{"point": "Correct axes: one variable on each axis (e.g. weight on x, height on y, or the reverse), labelled with units and suitable scales", "marks": 3}, {"point": "All 10 points plotted correctly (e.g. (48, 158), (57, 162), (57, 163), (60, 170), (45, 154), (55, 167), (62, 177), (65, 170), (70, 179), (68, 179))", "marks": 5}, {"point": "Title and comment: points rise from lower left to upper right - strong positive linear pattern", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Statistics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2019-case1', 1, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
A statistics teacher investigates the relationship between the height and weight of 10 students in a class. The height and weight of the 10 students are recorded as follows:
Height (cm): 158, 162, 163, 170, 154, 167, 177, 170, 179, 179
Weight (kg): 48, 57, 57, 60, 45, 55, 62, 65, 70, 68
The most effective way to display such information is a scatterplot, as it gives a visual representation of the relation between the two variables. The relationship can be quantified by calculating the sample correlation coefficient (r), r = Σ(x - x̄)(y - ȳ) / √[Σ(x - x̄)² Σ(y - ȳ)²]. For the height and weight of the 10 students, answer the following.

Q2. Calculate the sample correlation between these two variables. (20 marks)', 'Let x = height and y = weight (n = 10).
Means: x̄ = 1679/10 = 167.9 cm; ȳ = 587/10 = 58.7 kg.
Deviations (x - x̄, y - ȳ): (-9.9, -10.7), (-5.9, -1.7), (-4.9, -1.7), (2.1, 1.3), (-13.9, -13.7), (-0.9, -3.7), (9.1, 3.3), (2.1, 6.3), (11.1, 11.3), (11.1, 9.3).
Products (x - x̄)(y - ȳ): 105.93, 10.03, 8.33, 2.73, 190.43, 3.33, 30.03, 13.23, 125.43, 103.23; sum Σ(x - x̄)(y - ȳ) = 592.7.
Σ(x - x̄)² = 98.01 + 34.81 + 24.01 + 4.41 + 193.21 + 0.81 + 82.81 + 4.41 + 123.21 + 123.21 = 688.9.
Σ(y - ȳ)² = 114.49 + 2.89 + 2.89 + 1.69 + 187.69 + 13.69 + 10.89 + 39.69 + 127.69 + 86.49 = 588.1.
r = 592.7 / √(688.9 x 588.1) = 592.7 / √405 142 = 592.7 / 636.5 ≈ 0.93.', null, '[{"point": "Means: height x̄ = 1679/10 = 167.9 cm; weight ȳ = 587/10 = 58.7 kg", "marks": 4}, {"point": "Sum of cross-products Σ(x - x̄)(y - ȳ) = 592.7", "marks": 6}, {"point": "Sums of squares Σ(x - x̄)² = 688.9 and Σ(y - ȳ)² = 588.1", "marks": 6}, {"point": "r = 592.7/√(688.9 x 588.1) = 592.7/636.5 ≈ 0.93", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Statistics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2019-case1', 2, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
A statistics teacher investigates the relationship between the height and weight of 10 students in a class. The height and weight of the 10 students are recorded as follows:
Height (cm): 158, 162, 163, 170, 154, 167, 177, 170, 179, 179
Weight (kg): 48, 57, 57, 60, 45, 55, 62, 65, 70, 68
The most effective way to display such information is a scatterplot, as it gives a visual representation of the relation between the two variables. The relationship can be quantified by calculating the sample correlation coefficient (r), r = Σ(x - x̄)(y - ȳ) / √[Σ(x - x̄)² Σ(y - ȳ)²]. For the height and weight of the 10 students, answer the following.

Q3. Interpret your results. (10 marks)', 'r ≈ 0.93 is close to +1, so there is a strong positive linear relationship between height and weight in these 10 students: taller students tend to be heavier, and the points lie close to a straight upward-sloping line (as the scatterplot shows). r² ≈ 0.87, so about 87% of the variation in weight is associated with the linear relationship with height (and vice versa). Cautions: correlation measures association, not cause and effect (both depend on age, growth, diet and so on); the sample is only 10 students from one class, so the result should not be generalised to all students without a larger random sample (and a significance test).', null, '[{"point": "r ≈ 0.93: strong (very strong) positive linear relationship", "marks": 4}, {"point": "Meaning: taller students tend to be heavier; points close to a straight line; r² ≈ 0.87, about 87% of the variation in one explained by the other", "marks": 4}, {"point": "Cautions: correlation is not causation; only 10 students from one class, so generalise with care", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Statistics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2019-case1', 3, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
A statistics teacher investigates the relationship between the height and weight of 10 students in a class. The height and weight of the 10 students are recorded as follows:
Height (cm): 158, 162, 163, 170, 154, 167, 177, 170, 179, 179
Weight (kg): 48, 57, 57, 60, 45, 55, 62, 65, 70, 68
The most effective way to display such information is a scatterplot, as it gives a visual representation of the relation between the two variables. The relationship can be quantified by calculating the sample correlation coefficient (r), r = Σ(x - x̄)(y - ȳ) / √[Σ(x - x̄)² Σ(y - ȳ)²]. For the height and weight of the 10 students, answer the following.

Q4. The linear relationship between height and weight was derived as ht = 108.74 + 1.01 x wt (height in cm, weight in kg). What would be the estimated height of a student whose weight is about 80 kg? (10 marks)', 'ht = 108.74 + 1.01 x 80 = 108.74 + 80.80 = 189.54, so the estimated height is about 189.5 cm. Caution: the weights in the data range only from 45 to 70 kg, so 80 kg is outside the observed range; this is an extrapolation and the linear relationship may not hold there, so the estimate should be treated with care.', null, '[{"point": "Substitution: ht = 108.74 + 1.01 x 80", "marks": 4}, {"point": "= 108.74 + 80.8 = 189.54 ≈ 189.5 cm", "marks": 4}, {"point": "Caution: 80 kg is outside the observed weights (45-70 kg) - extrapolation, so the estimate is less reliable", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Statistics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2019-case1', 4, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
Sonam grows apples in two different fields. When the apples are ready to be picked, he is curious whether the sizes of the apple plants differ between the two fields. He takes a random sample of plants from each field and measures the heights of the plants. A summary of the results:
Field A: mean 1.3 m, standard deviation 0.5 m, number of plants 22
Field B: mean 1.6 m, standard deviation 0.3 m, number of plants 24
Using this information, you will conduct a two-sample t-test at the α = 0.05 level of significance, with t = (x̄A - x̄B) / √(sA²/nA + sB²/nB).

Q1. What would be your null and alternative hypotheses? (10 marks)', 'Let µA and µB be the population mean heights of apple plants in Field A and Field B.
H0: µA = µB (µA - µB = 0): there is no difference in the mean height of apple plants between the two fields.
H1: µA ≠ µB (µA - µB ≠ 0): the mean heights differ. This is a two-sided test, because Sonam wants to know whether the sizes differ, not whether one field is specifically larger.', null, '[{"point": "H0: µA = µB (no difference in mean plant height between the two fields)", "marks": 5}, {"point": "H1: µA ≠ µB (the mean heights differ) - two-sided, since the question is whether they differ", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Statistics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2019-case2', 1, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
Sonam grows apples in two different fields. When the apples are ready to be picked, he is curious whether the sizes of the apple plants differ between the two fields. He takes a random sample of plants from each field and measures the heights of the plants. A summary of the results:
Field A: mean 1.3 m, standard deviation 0.5 m, number of plants 22
Field B: mean 1.6 m, standard deviation 0.3 m, number of plants 24
Using this information, you will conduct a two-sample t-test at the α = 0.05 level of significance, with t = (x̄A - x̄B) / √(sA²/nA + sB²/nB).

Q2. What is the value of the t-statistic? (10 marks)', 'SE = √(sA²/nA + sB²/nB) = √(0.25/22 + 0.09/24) = √(0.011364 + 0.003750) = √0.015114 ≈ 0.1229 m.
t = (x̄A - x̄B)/SE = (1.3 - 1.6)/0.1229 = -0.3/0.1229 ≈ -2.44 (|t| = 2.44).', null, '[{"point": "SE = √(0.5²/22 + 0.3²/24) = √(0.01136 + 0.00375) = √0.01511 ≈ 0.123", "marks": 5}, {"point": "t = (1.3 - 1.6)/0.123 ≈ -2.44", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Statistics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2019-case2', 2, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
Sonam grows apples in two different fields. When the apples are ready to be picked, he is curious whether the sizes of the apple plants differ between the two fields. He takes a random sample of plants from each field and measures the heights of the plants. A summary of the results:
Field A: mean 1.3 m, standard deviation 0.5 m, number of plants 22
Field B: mean 1.6 m, standard deviation 0.3 m, number of plants 24
Using this information, you will conduct a two-sample t-test at the α = 0.05 level of significance, with t = (x̄A - x̄B) / √(sA²/nA + sB²/nB).

Q3. What is the approximate p-value? (Use the t-distribution table.) (20 marks)', 'Degrees of freedom: with unequal variances, the conservative choice is df = min(nA - 1, nB - 1) = min(21, 23) = 21. (The Welch-Satterthwaite formula gives df ≈ 33.8; either is accepted.)
From the t table with 21 df: t(0.025) = 2.080 and t(0.01) = 2.518. Our |t| = 2.44 lies between them, so the area in one tail is between 0.01 and 0.025.
For the two-sided test the p-value is twice this: 0.02 < p < 0.05. (Exact values: about 0.024 with 21 df, 0.020 with Welch df.) So the approximate p-value is about 0.02.', null, '[{"point": "Degrees of freedom: conservative df = smaller of nA - 1 and nB - 1 = 21 (Welch df ≈ 34 also accepted)", "marks": 6}, {"point": "Two-sided test: from the t table with 21 df, t(0.025) = 2.080 and t(0.01) = 2.518; 2.08 < 2.44 < 2.52", "marks": 8}, {"point": "So the one-tail area is between 0.01 and 0.025, and the two-sided p-value is between 0.02 and 0.05 (about 0.02-0.024)", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Statistics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2019-case2', 3, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
Sonam grows apples in two different fields. When the apples are ready to be picked, he is curious whether the sizes of the apple plants differ between the two fields. He takes a random sample of plants from each field and measures the heights of the plants. A summary of the results:
Field A: mean 1.3 m, standard deviation 0.5 m, number of plants 22
Field B: mean 1.6 m, standard deviation 0.3 m, number of plants 24
Using this information, you will conduct a two-sample t-test at the α = 0.05 level of significance, with t = (x̄A - x̄B) / √(sA²/nA + sB²/nB).

Q4. At the α = 0.05 level of significance, is there sufficient evidence to conclude that the mean size of apple plants differs between the two fields? (10 marks)', 'Since the p-value (about 0.02, below 0.05) is less than α = 0.05 - equivalently |t| = 2.44 is greater than the critical value 2.080 (21 df, two-sided) - we reject H0. At the 5% level there is sufficient evidence that the mean height of apple plants differs between the two fields: plants in Field B are taller on average (1.6 m against 1.3 m, a difference of about 0.3 m). (Assumes random, independent samples and roughly normal heights in each field.)', null, '[{"point": "Decision: p-value (≈ 0.02) < 0.05, or |t| = 2.44 > critical 2.080 - reject H0", "marks": 5}, {"point": "Conclusion in context: sufficient evidence that the mean plant heights differ; Field B plants taller on average (about 0.3 m)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Statistics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2019-case2', 4, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q4';
commit;

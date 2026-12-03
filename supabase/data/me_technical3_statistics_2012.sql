-- ME Paper III (Technical, Statistics): BCSE 2012, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'statistics', 'Statistics' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'statistics') is null then raise exception 'unknown specialisation statistics'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Consider the weighted mean and the mean, written as: weighted mean x̄w = Σ wi xi / Σ wi (i = 1 to n) and mean x̄ = Σ xi / n (i = 1 to n). Which statement is true?', null, 'The weighted mean multiplies each value by its weight, so values count according to their relative importance; the simple mean gives every value equal weight.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Statistics", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Both take into account observed values according to their relative importance', false, 1), ('B', 'Weighted mean takes into account of observed values according to their relative importance', true, 2), ('C', 'None of them take account of observed values according to their relative importance', false, 3), ('D', 'Mean takes into account of observed values according to their relative importance', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Measure of the height of a person is an example of', null, 'Height can take any value in a range (limited only by the measuring instrument), so it is a continuous variable.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Statistics", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ordinal variable', false, 1), ('B', 'Discrete variable', false, 2), ('C', 'Continuous variable', true, 3), ('D', 'Categorical variable', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Coefficient of Variation', null, 'CV = SD / mean has no unit (the units cancel), and it may be written as a ratio or as a percentage, so neither statement is true.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Statistics", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Is expressed always as a percent', false, 1), ('B', 'Both of the above are true', false, 2), ('C', 'Has a unit of measurement', false, 3), ('D', 'None of the above are true', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'For a bell-shaped distribution the following statement is true', null, 'Empirical rule: about 68% within 1 SD, 95% within 2 SD and 99.7% within 3 SD of the mean.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Statistics", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '95% of the observations lie within three standard deviations of the mean', false, 1), ('B', '99.7% of the observations lie within three standard deviations of the mean', true, 2), ('C', 'None of the above', false, 3), ('D', '68% of the observations lie within three standard deviations of the mean', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If the mean is greater than the median, the distribution is said to be', null, 'A long right tail pulls the mean above the median: positive (right) skew.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Statistics", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Normally distributed', false, 1), ('B', 'None of the above', false, 2), ('C', 'Negatively skewed', false, 3), ('D', 'Positively skewed', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'p(x) = e^(-µ) µ^x / x! is the distribution function of', null, 'p(x) = e^(-µ) µ^x / x!, x = 0, 1, 2, ... is the Poisson distribution with mean µ.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Statistics", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Trinomial distribution', false, 1), ('B', 'Hypergeometric distribution', false, 2), ('C', 'Binomial distribution', false, 3), ('D', 'Poisson distribution', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the design of questionnaire, the following statement is true', null, 'Good questionnaire wording is simple, direct and brief, avoiding uncommon words and long sentences - all three apply.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Statistics", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Do not use uncommon words or long sentences', false, 1), ('B', 'Use simple and direct language', false, 2), ('C', 'All of the above', true, 3), ('D', 'Make items as brief as possible', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The question "How old is Sangay as of last birthday and what is his marital status" is an example of', null, 'It asks two things (age and marital status) in one question, so it is double-barrelled.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Statistics", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Double-barreled question', true, 1), ('B', 'Leading question', false, 2), ('C', 'Both the above', false, 3), ('D', 'None of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The budget of a survey depends largely on', null, 'Survey cost depends on the design (e.g. clustering), the sample size needed for the required precision and the area to be covered.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Statistics", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Geographical coverage', false, 1), ('B', 'Precision required', false, 2), ('C', 'All of the above', true, 3), ('D', 'Survey design', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Cost consideration in a survey arise at which level?', null, 'Costs are considered when planning the budget, monitored during the survey and resources reallocated when needed.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Statistics", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'All of the above', true, 1), ('B', 'Monitoring of survey costs', false, 2), ('C', 'Reallocation of resources', false, 3), ('D', 'Planning phase', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is not an advantage of household surveys compared to censuses?', null, 'A survey studies only a sample, so it has sampling error; a census has none. Lower cost, wider scope and more questions are advantages.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Statistics", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Lower cost', false, 1), ('B', 'Greater scope and flexibility', false, 2), ('C', 'Large number of questions can be accommodated', false, 3), ('D', 'Unaffected by sampling error', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Small area estimation has to be carried out usually for', null, 'Small area estimation is needed because a sample survey has too few cases in small areas for direct estimates; census/ register data serve only as auxiliary information.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Statistics", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Survey data', true, 1), ('B', 'Both of above', false, 2), ('C', 'None of the above', false, 3), ('D', 'Census data', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Personal interview method is commonly used in developing countries in data collection due to', null, 'Face-to-face interviews give high response rates and also work where many respondents cannot read or write a self-completed form.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Statistics", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'None of the above', false, 1), ('B', 'High illiteracy rates', false, 2), ('C', 'High response rates', false, 3), ('D', 'Both of the above', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the conduct of a survey, the tabulation plan should be ideally made', null, 'The tabulation plan is drawn up before fieldwork so that the questionnaire collects every item the planned tables need.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Statistics", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Before analysis', false, 1), ('B', 'After field work', false, 2), ('C', 'Before field work', true, 3), ('D', 'None of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'BBS conducts instant polls during its shows through SMS. This is an example of', null, 'Viewers choose themselves whether to reply, so the sample is a non-probability (self-selected, convenience) sample.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Statistics", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Judgmental sampling', false, 1), ('B', 'Quota sampling', false, 2), ('C', 'Convenience sampling', true, 3), ('D', 'Probability sampling', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is a property of a sampling frame?', null, 'A good sampling frame is complete (covers the whole population), accurate (no duplicates or errors) and up to date.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Statistics", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Accurate', false, 1), ('B', 'All of the above', true, 2), ('C', 'Complete', false, 3), ('D', 'Up-to-date', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A random sample refers to', null, 'In a (simple) random sample every element of the population has an equal (known, non-zero) chance of selection.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Statistics", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A sample drawn in such a way that each element of the population have equal chance of being selected', true, 1), ('B', 'A sample drawn based on a quota system', false, 2), ('C', 'A sample drawn randomly from the population based on the researchers judgment', false, 3), ('D', 'None of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The difference between model error term ε and the residual e is', null, 'The model error ε is unobservable (it depends on the unknown true parameters); the residual e = y - ŷ is computed from the fitted model, so it is known.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Statistics", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'None of the above', false, 1), ('B', 'Residual error term is known', true, 2), ('C', 'Model error term is known', false, 3), ('D', 'Residual error term is unknown', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Descriptive statistics: which of the following is not a measure of central tendency?', null, 'Variance is a measure of dispersion; mean, median and mode are measures of central tendency.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Statistics", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mean', false, 1), ('B', 'Variance', true, 2), ('C', 'Median', false, 3), ('D', 'Mode', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is not a possible value of the correlation coefficient?', null, 'A correlation coefficient lies between -1 and +1, so 1.1 is impossible.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Statistics", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '-1', false, 1), ('B', '0.01', false, 2), ('C', '1.1', true, 3), ('D', '+1', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An enumerator''s manual contains', null, 'The enumerator''s manual gives instructions for filling in each question and the concepts and definitions used.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Statistics", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Both the above', true, 1), ('B', 'Detailed instructions for filling-up the questionnaires', false, 2), ('C', 'Concepts and definitions of terms used', false, 3), ('D', 'None of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Problems encountered during enumeration are', null, 'Field problems include accidents and injuries, shortage of forms and non-response (refusals, not-at-home).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Statistics", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Lack of forms', false, 1), ('B', 'All of the above', true, 2), ('C', 'Non-response', false, 3), ('D', 'Accidents and injuries', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Post enumeration activities include', null, 'After enumeration the forms are screened, reviewed, edited and coded before data entry.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Statistics", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'General screening', false, 1), ('B', 'All of the above', true, 2), ('C', 'Editing and coding', false, 3), ('D', 'General review', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Micro data can be accessed through', null, 'Statistical offices give access to micro data through public use files, licensed (contract) files and processing of users'' requests.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Statistics", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Request processing', false, 1), ('B', 'Contract', false, 2), ('C', 'All of the above', true, 3), ('D', 'Public Use Files', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Population in statistics refers to', null, 'A statistical population is all the elements (people, households, farms, items) whose characteristics are studied, not only people.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Statistics", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A sample of elements whose characteristics are being studied', false, 1), ('B', 'None of the above', false, 2), ('C', 'All people whose characteristics are being studied', false, 3), ('D', 'All elements whose characteristics are being studied', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Find the Coefficient of Variation of the sample of measurements 3, 10, 10, 11, 15, 15, 25 and 30.', 'n = 8; Σx = 3 + 10 + 10 + 11 + 15 + 15 + 25 + 30 = 119; mean x̄ = 119/8 = 14.875.
Deviations squared: (3 - 14.875)² = 141.02, (10 - 14.875)² = 23.77 (twice), (11 - 14.875)² = 15.02, (15 - 14.875)² = 0.02 (twice), (25 - 14.875)² = 102.52, (30 - 14.875)² = 228.77; total = 534.875.
Sample variance s² = 534.875 / (8 - 1) = 76.41; s = √76.41 = 8.74.
CV = s / x̄ x 100 = 8.74 / 14.875 x 100 ≈ 58.8%. (Using the population SD, 8.18, the CV is about 55.0% - accept with the formula shown.) The SD is more than half the mean, so the measurements vary a lot relative to their average.', null, '[{"point": "Mean = 119/8 = 14.875", "marks": 1}, {"point": "Sum of squared deviations = 534.875; sample variance s² = 534.875/7 = 76.41", "marks": 2}, {"point": "s = 8.74", "marks": 1}, {"point": "CV = s/x̄ x 100 = 8.74/14.875 x 100 ≈ 58.8%", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Statistics", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Explain in your own words the difference between a point estimate and an interval estimate.', 'A point estimate is a single number calculated from the sample and used as the best guess of an unknown population parameter - for example, the sample mean x̄ = 52 kg as the estimate of the population mean weight µ, or the sample proportion p̂ = 0.35 for the population proportion p. It is simple, but on its own it says nothing about how close it is likely to be to the true value.
An interval estimate is a range of values, usually point estimate ± margin of error, that is expected to contain the parameter with a stated level of confidence - for example, a 95% confidence interval for µ of 50 to 54 kg (x̄ ± 1.96 SE). If the sampling were repeated many times, about 95% of such intervals would contain the true µ.
So the point estimate gives one best value, while the interval estimate also shows the precision (width) and the uncertainty of the estimate; a larger sample gives a narrower interval.', null, '[{"point": "Point estimate: a single value from the sample used as the best guess of the parameter (e.g. x̄ for µ, p̂ for p)", "marks": 2}, {"point": "Interval estimate: a range of values (estimate ± margin of error) believed to contain the parameter with a stated confidence level, e.g. 95% CI", "marks": 2}, {"point": "Difference/ example: point gives no idea of precision; interval shows precision and uncertainty; example with numbers", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Statistics", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Designing a survey on happiness in Bhutan
On 28 June 2012 the United Nations declared 20 March the International Day of Happiness. This declaration was because of the effort and input by the Royal Government of Bhutan. You are asked to design a survey on happiness to reflect the state of happiness of the Bhutanese populace. How would you go about designing the survey? Discuss all the phases: (a) target population, (b) domains, (c) sampling strategy, (d) sample size, (e) stratification, (f) scope, (g) questionnaire design, (h) data collection, (i) tabulation plan, (j) analysis, (k) publication and (l) dissemination, in detail.

1. Describe the target population, the scope and the domains of the survey (phases a, b and f). (10 marks)', 'Target population: all persons aged 15 years and above who usually live in private households in Bhutan at the time of the survey (people in institutions such as barracks, hospitals, monastic institutions and prisons, and non-Bhutanese, are usually excluded and the exclusions stated). The reference period (e.g. the last 12 months or the last month for time use) is fixed.
Scope (what and where): the survey covers the whole country - all 20 dzongkhags, urban and rural areas. Its subject scope is the different dimensions of happiness and wellbeing, for example psychological wellbeing (life satisfaction, emotions, spirituality), health, time use, education, cultural diversity and resilience, good governance, community vitality, ecological diversity and living standards, plus background variables (age, sex, education, occupation, income) needed for analysis.
Domains: the levels for which separate, reliable estimates are needed - national, urban and rural, each dzongkhag, and perhaps sex and age groups. The choice of domains drives the sample size and allocation, because each domain must have enough sample for its own estimates.', null, '[{"point": "Target population: all persons (e.g. aged 15 years and above) usually living in private households in Bhutan; exclusions stated (institutions, monks/ nuns in institutions, non-nationals, very remote areas if any) and reference period", "marks": 3}, {"point": "Scope: subject coverage - the domains/ dimensions of happiness and wellbeing (e.g. psychological wellbeing, health, time use, education, culture, good governance, community vitality, ecological diversity, living standards), plus background characteristics; geographic coverage - all 20 dzongkhags, urban and rural", "marks": 4}, {"point": "Domains (reporting levels): national, urban/ rural, dzongkhag, and sex/ age groups; each domain needs its own adequate sample", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Statistics", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2012-case1', 1, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Designing a survey on happiness in Bhutan
On 28 June 2012 the United Nations declared 20 March the International Day of Happiness. This declaration was because of the effort and input by the Royal Government of Bhutan. You are asked to design a survey on happiness to reflect the state of happiness of the Bhutanese populace. How would you go about designing the survey? Discuss all the phases: (a) target population, (b) domains, (c) sampling strategy, (d) sample size, (e) stratification, (f) scope, (g) questionnaire design, (h) data collection, (i) tabulation plan, (j) analysis, (k) publication and (l) dissemination, in detail.

2. Describe the sampling strategy and the stratification you would use (phases c and e). (10 marks)', 'Sampling frame: the enumeration areas (EAs) of the latest Population and Housing Census, with their household counts, updated by a fresh listing of households in the selected EAs.
Sampling strategy: a stratified two-stage cluster sample. Stage 1 - in each stratum, select EAs with probability proportional to size (number of households). Stage 2 - in each selected EA, list all households and select a fixed number (e.g. 12-15) by systematic random sampling. In each selected household, one eligible person aged 15+ is chosen at random (e.g. Kish grid or the person with the next birthday), so that individual happiness is measured without the bias of always interviewing the head.
Stratification: explicit strata are formed by dzongkhag and urban/rural (40 strata), with implicit stratification by gewog/ town within strata. This makes sure every dzongkhag and both urban and rural areas are represented, gives separate dzongkhag estimates, increases precision because units within a stratum are more alike, and makes fieldwork easier to organise.
Weights: each respondent gets a design weight equal to the inverse of the overall selection probability (EA x household x person), adjusted for non-response and calibrated to census population totals.', null, '[{"point": "Frame: Population and Housing Census enumeration areas (blocks) with household listing, updated", "marks": 2}, {"point": "Design: stratified multi-stage (two-stage) cluster sampling - EAs selected with probability proportional to size, then a fixed number of households by systematic random sampling; one eligible person selected per household (e.g. Kish grid)", "marks": 4}, {"point": "Stratification: dzongkhag x urban/ rural (explicit strata), with implicit stratification by geography; reasons - precision, representation, domain estimates, administration", "marks": 3}, {"point": "Weights: design weights = inverse of selection probabilities, adjusted for non-response", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Statistics", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2012-case1', 2, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Designing a survey on happiness in Bhutan
On 28 June 2012 the United Nations declared 20 March the International Day of Happiness. This declaration was because of the effort and input by the Royal Government of Bhutan. You are asked to design a survey on happiness to reflect the state of happiness of the Bhutanese populace. How would you go about designing the survey? Discuss all the phases: (a) target population, (b) domains, (c) sampling strategy, (d) sample size, (e) stratification, (f) scope, (g) questionnaire design, (h) data collection, (i) tabulation plan, (j) analysis, (k) publication and (l) dissemination, in detail.

3. How would you determine the sample size and allocate it (phase d)? Show the main formula. (10 marks)', 'The sample size depends on the precision required for the key indicator (e.g. the proportion of people who are ''happy''), the design effect, the expected response rate and the number of domains.
1. Basic size for one domain (proportion): n0 = z² p(1 - p) / e². With 95% confidence (z = 1.96), p = 0.5 (most conservative) and margin of error e = 0.05: n0 = 1.96² x 0.25 / 0.0025 ≈ 384. (For a small population, apply the finite population correction n = n0 / (1 + n0/N).)
2. Design effect: cluster sampling loses precision; with deff = 1.5, n = 384 x 1.5 ≈ 576.
3. Non-response: with an expected 90% response, n = 576 / 0.9 ≈ 640 persons per domain.
4. Domains: if reliable estimates are needed for each of the 20 dzongkhags, a margin of about ±7-8% per dzongkhag (about 250-350 per dzongkhag) may be accepted to keep the total within budget, giving a national sample of roughly 6,000-8,000 households; national and urban/rural estimates will be much more precise.
5. Allocation: allocate to strata by a compromise (e.g. square-root of size, or equal per dzongkhag with proportional split between urban and rural), then number of EAs = stratum sample / households per EA (e.g. 600 / 12 = 50 EAs). The final size is checked against the budget, staff and time available.', null, '[{"point": "Formula for a proportion: n0 = z² p(1 - p) / e², e.g. z = 1.96, p = 0.5, e = 0.05 -> 384", "marks": 3}, {"point": "Adjust for design effect (e.g. 1.5-2), non-response (e.g. 10%) and finite population if needed: n = n0 x deff / response rate", "marks": 3}, {"point": "Multiply by number of domains needing separate estimates (e.g. 20 dzongkhags x about 400-600) - total several thousand households; balance with budget and time", "marks": 2}, {"point": "Allocation: equal/ square-root or proportional allocation to strata; number of clusters = n / households per cluster", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Statistics", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2012-case1', 3, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Designing a survey on happiness in Bhutan
On 28 June 2012 the United Nations declared 20 March the International Day of Happiness. This declaration was because of the effort and input by the Royal Government of Bhutan. You are asked to design a survey on happiness to reflect the state of happiness of the Bhutanese populace. How would you go about designing the survey? Discuss all the phases: (a) target population, (b) domains, (c) sampling strategy, (d) sample size, (e) stratification, (f) scope, (g) questionnaire design, (h) data collection, (i) tabulation plan, (j) analysis, (k) publication and (l) dissemination, in detail.

4. Describe how you would design the questionnaire and organise data collection (phases g and h). (10 marks)', 'Questionnaire design: start from the objectives and the tabulation plan so that every indicator needed is covered and nothing unnecessary is asked. Sections: household roster and characteristics; individual background (age, sex, education, work, income); then modules for each happiness dimension - psychological wellbeing (life satisfaction on a 0-10 scale, positive and negative emotions, spirituality), health, time use (24-hour recall diary), education and knowledge, culture, governance, community vitality, ecology and living standards. Use simple, clear, neutral wording, one idea per question (no double-barrelled or leading questions), standard concepts and definitions, mostly closed questions with pre-coded answers, clear skip patterns and consistent scales. Translate into Dzongkha and local languages and back-translate; pre-test on a small group and run a pilot survey; prepare the enumerator''s manual.
Data collection: personal (face-to-face) interviews, preferably with tablets (CAPI) that have built-in range and consistency checks. Recruit and train enumerators and supervisors (concepts, interviewing, mock interviews, field practice). Plan fieldwork by dzongkhag, avoiding peak farming seasons and festivals, with transport and logistics. Obtain informed consent and keep answers confidential; interview the selected person privately; make call-backs (at least three) for people not at home. Supervisors do spot checks, re-interviews (back-checks) and daily data review to control quality and response rates.', null, '[{"point": "Questionnaire: based on objectives/ tabulation plan; sections (household roster, background, each happiness domain, subjective wellbeing scales, time use diary); clear, simple, neutral wording; standard concepts; translation into Dzongkha/ local languages with back-translation; closed questions with codes and skips", "marks": 4}, {"point": "Pre-test and pilot; manual for enumerators; CAPI (tablets) with checks", "marks": 2}, {"point": "Data collection: recruitment and training of enumerators and supervisors; face-to-face interviews; fieldwork plan by dzongkhag and season; call-backs for non-response; supervision, spot checks and back-checks; informed consent and confidentiality", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Statistics", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2012-case1', 4, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Designing a survey on happiness in Bhutan
On 28 June 2012 the United Nations declared 20 March the International Day of Happiness. This declaration was because of the effort and input by the Royal Government of Bhutan. You are asked to design a survey on happiness to reflect the state of happiness of the Bhutanese populace. How would you go about designing the survey? Discuss all the phases: (a) target population, (b) domains, (c) sampling strategy, (d) sample size, (e) stratification, (f) scope, (g) questionnaire design, (h) data collection, (i) tabulation plan, (j) analysis, (k) publication and (l) dissemination, in detail.

5. Describe the tabulation plan, the analysis, and the publication and dissemination of the results (phases i, j, k and l). (10 marks)', 'Tabulation plan: prepared before fieldwork as a set of dummy tables showing each indicator (e.g. percentage happy, mean life satisfaction, sufficiency in each dimension, happiness index) by national, urban/rural, dzongkhag, sex, age group, education, occupation and income group, with the weighted estimate, standard error or confidence interval and unweighted sample size.
Analysis: after data editing, coding, consistency checks and imputation, apply the survey weights. Construct the indicators and a composite happiness index (e.g. set a sufficiency threshold for each indicator, identify who is happy or deeply happy and in which dimensions they lack sufficiency - headcount and breadth). Describe distributions and differences between groups, estimate sampling errors (taking account of strata and clusters), and use multivariate analysis (e.g. regression) to find factors linked to happiness. Document limitations (non-response, subjective measures).
Publication: a main report with the background, methodology, questionnaire, key findings, detailed tables and sampling error tables; a short highlights/ summary report; and dzongkhag profiles, released on a pre-announced date.
Dissemination: a national launch and workshops for policy makers (GNH Commission, ministries, local governments), press release and media briefings, the report and tables on the statistics office website, summaries in Dzongkha and simple charts/ infographics for the public, presentations at international forums, and anonymised micro data for researchers on request - with feedback collected from users for the next round.', null, '[{"point": "Tabulation plan: dummy tables prepared before fieldwork - indicators by domain (national, urban/ rural, dzongkhag, sex, age, education, income), with weighted estimates and standard errors/ CIs", "marks": 3}, {"point": "Analysis: data processing (editing, coding, imputation, weighting); index construction (e.g. sufficiency cut-offs and a happiness index, headcount and breadth), descriptive and multivariate analysis of factors linked to happiness; sampling errors", "marks": 3}, {"point": "Publication: main report with methodology, key findings, tables, sampling errors; summary/ highlights; dzongkhag profiles; release calendar", "marks": 2}, {"point": "Dissemination: national launch/ workshop with policy makers (GNH Commission), media, website, Dzongkha summaries; anonymised micro data for researchers; feedback to users", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Statistics", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2012-case1', 5, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Fertilizer and corn yield
The following data are provided on fertilizer (X) and corn yield (Y):
X (fertilizer): 0.3, 0.6, 0.9, 1.2, 1.5, 1.8, 2.1, 2.4
Y (corn yield): 10, 15, 30, 35, 25, 30, 50, 45
Hint: the general equation of any line is Y = a + bX.

a) Plot the dependent variable against the independent variable. (10 marks)', 'Draw a scatter plot with fertilizer (X, the independent variable) on the horizontal axis from 0 to 2.5 and corn yield (Y, the dependent variable) on the vertical axis from 0 to 55, both labelled. Plot the eight points: (0.3, 10), (0.6, 15), (0.9, 30), (1.2, 35), (1.5, 25), (1.8, 30), (2.1, 50), (2.4, 45).
The points rise from the lower left to the upper right: yield tends to increase with fertilizer, and the pattern is roughly a straight line with some scatter (for example 1.5 gives only 25), so a linear model Y = a + bX is reasonable (r ≈ 0.88).', null, '[{"point": "Correct axes: X (fertilizer, independent) on the horizontal axis, Y (corn yield, dependent) on the vertical axis, labelled with scales", "marks": 3}, {"point": "All 8 points plotted correctly: (0.3, 10), (0.6, 15), (0.9, 30), (1.2, 35), (1.5, 25), (1.8, 30), (2.1, 50), (2.4, 45)", "marks": 5}, {"point": "Comment: points rise from lower left to upper right - positive, roughly linear relationship with some scatter (e.g. 1.5, 25)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Statistics", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2012-case2', 1, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Fertilizer and corn yield
The following data are provided on fertilizer (X) and corn yield (Y):
X (fertilizer): 0.3, 0.6, 0.9, 1.2, 1.5, 1.8, 2.1, 2.4
Y (corn yield): 10, 15, 30, 35, 25, 30, 50, 45
Hint: the general equation of any line is Y = a + bX.

b) Find the least squares line for these data. (25 marks)', 'Working table: n = 8.
Σx = 0.3 + 0.6 + 0.9 + 1.2 + 1.5 + 1.8 + 2.1 + 2.4 = 10.8; x̄ = 1.35.
Σy = 10 + 15 + 30 + 35 + 25 + 30 + 50 + 45 = 240; ȳ = 30.
Σxy = 3 + 9 + 27 + 42 + 37.5 + 54 + 105 + 108 = 385.5.
Σx² = 0.09 + 0.36 + 0.81 + 1.44 + 2.25 + 3.24 + 4.41 + 5.76 = 18.36.
Sxy = Σxy - (Σx)(Σy)/n = 385.5 - (10.8 x 240)/8 = 385.5 - 324 = 61.5.
Sxx = Σx² - (Σx)²/n = 18.36 - 116.64/8 = 18.36 - 14.58 = 3.78.
Slope b = Sxy / Sxx = 61.5 / 3.78 = 16.27.
Intercept a = ȳ - b x̄ = 30 - 16.27 x 1.35 = 30 - 21.96 = 8.04.
Least squares line: Ŷ = 8.04 + 16.27X. Each extra unit of fertilizer is associated with about 16.3 more units of corn yield. (Check: the line passes through (x̄, ȳ) = (1.35, 30).)', null, '[{"point": "Sums: n = 8, Σx = 10.8, Σy = 240, Σxy = 385.5, Σx² = 18.36; x̄ = 1.35, ȳ = 30", "marks": 7}, {"point": "Sxy = Σxy - ΣxΣy/n = 385.5 - 324 = 61.5; Sxx = Σx² - (Σx)²/n = 18.36 - 14.58 = 3.78", "marks": 6}, {"point": "b = Sxy/Sxx = 61.5/3.78 ≈ 16.27", "marks": 5}, {"point": "a = ȳ - b x̄ = 30 - 16.27 x 1.35 ≈ 8.04", "marks": 4}, {"point": "Line: Ŷ = 8.04 + 16.27X (yield rises about 16.3 units per unit of fertilizer)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Statistics", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2012-case2', 2, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 15.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 6.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 4.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Fertilizer and corn yield
The following data are provided on fertilizer (X) and corn yield (Y):
X (fertilizer): 0.3, 0.6, 0.9, 1.2, 1.5, 1.8, 2.1, 2.4
Y (corn yield): 10, 15, 30, 35, 25, 30, 50, 45
Hint: the general equation of any line is Y = a + bX.

c) What is the Y-intercept? (5 marks)', 'The Y-intercept is a ≈ 8.04: the predicted corn yield when no fertilizer is used (X = 0). It is an extrapolation just outside the observed range (the smallest X is 0.3), so it should be interpreted with care.', null, '[{"point": "a ≈ 8.04", "marks": 3}, {"point": "Meaning: predicted yield with no fertilizer (X = 0); an extrapolation slightly below the data range (smallest X = 0.3)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Statistics", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2012-case2', 3, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Fertilizer and corn yield
The following data are provided on fertilizer (X) and corn yield (Y):
X (fertilizer): 0.3, 0.6, 0.9, 1.2, 1.5, 1.8, 2.1, 2.4
Y (corn yield): 10, 15, 30, 35, 25, 30, 50, 45
Hint: the general equation of any line is Y = a + bX.

d) If 3.0 units of fertilizer were used, what would be a good guess as to the resultant corn yield? (10 marks)', 'Ŷ = 8.04 + 16.27 x 3.0 = 8.04 + 48.81 ≈ 56.8. A good guess is a corn yield of about 57 units. However, 3.0 is beyond the largest fertilizer level in the data (2.4), so this is an extrapolation: the straight-line relationship may not hold (yield response to fertilizer usually levels off or even falls at high rates), so the prediction is less reliable than one inside the range.', null, '[{"point": "Ŷ = 8.04 + 16.27 x 3.0", "marks": 3}, {"point": "≈ 56.8 units of corn yield", "marks": 4}, {"point": "Caution: X = 3.0 is outside the observed range (0.3-2.4) - extrapolation; yield response to fertilizer usually levels off, so the estimate is uncertain", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Statistics", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2012-case2', 4, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When planning a sample survey, which of the following should be done first?', null, 'Everything else - population, domains, questionnaire, sample design and budget - follows from clearly stated objectives.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Define the objectives of the survey', true, 1), ('B', 'Prepare the data entry programme', false, 2), ('C', 'Train the enumerators', false, 3), ('D', 'Draw the sample of households', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A survey question that lets respondents answer freely in their own words is called', null, 'Open-ended questions have no answer categories; closed-ended (dichotomous, multiple choice, rating scale) questions give fixed choices.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A rating-scale question', false, 1), ('B', 'A closed-ended question', false, 2), ('C', 'A dichotomous question', false, 3), ('D', 'An open-ended question', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The main purpose of pre-testing a survey questionnaire is to', null, 'A pre-test tries the questionnaire on a small group like the target population to find unclear questions, poor flow, missing codes and interview length, so they are fixed before fieldwork.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Find and correct problems in wording, order and coding before the main survey', true, 1), ('B', 'Select the final sample of households', false, 2), ('C', 'Replace the training of enumerators', false, 3), ('D', 'Estimate the population parameters', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
commit;

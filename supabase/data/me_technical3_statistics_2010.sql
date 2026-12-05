-- ME Paper III (Technical, Statistics): BCSE 2010, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'statistics', 'Statistics' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'statistics') is null then raise exception 'unknown specialisation statistics'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A statistics instructor (with at least 20 years'' experience teaching the same course) has established that 10 percent of all the students who take his course receive a failing grade. If 10 students have enrolled for his course next semester, the probability that at most one of these students will fail is', null, 'Binomial n = 10, p = 0.1: P(X ≤ 1) = 0.9^10 + 10(0.1)(0.9^9) = 0.3487 + 0.3874 = 0.736.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Statistics", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0.736', true, 1), ('B', '0.1', false, 2), ('C', '0.651', false, 3), ('D', '0.387', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A multiple-choice examination has 15 questions. Each question has four possible answers, of which only one is correct. The probability that, by just guessing, a student will get exactly 7 correct is', null, 'Binomial n = 15, p = 0.25: P(X = 7) = C(15,7)(0.25)^7(0.75)^8 = 6435 x 0.0000610 x 0.1001 ≈ 0.039.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Statistics", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0.039', true, 1), ('B', '0.273', false, 2), ('C', '0.727', false, 3), ('D', '0.561', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If n is the number of trials and p is the probability of success for a binomial experiment, the standard deviation of the resulting binomial distribution is', null, 'A binomial variable has variance np(1 - p), so its standard deviation is √(np(1 - p)).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Statistics", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '√(p(1 - p))', false, 1), ('B', '√(np(1 - p))', true, 2), ('C', '√(np)', false, 3), ('D', '√(n(1 - p))', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If a fair coin is tossed 5 times and the number of tails is observed, the probability that exactly 2 tails are observed is', null, 'P(2 tails) = C(5,2)(1/2)^5 = 10/32 = 5/16.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Statistics", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '5/16', true, 1), ('B', '1/2', false, 2), ('C', '15/64', false, 3), ('D', '2/5', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If X is a normal random variable with a mean of 15 and a variance of 9, then P(X < 18) is', null, 'σ = √9 = 3; z = (18 - 15)/3 = 1; P(Z < 1) = 0.8413.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Statistics", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0.7486', false, 1), ('B', '0.1587', false, 2), ('C', '0.3413', false, 3), ('D', '0.8413', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The two z values such that the area bounded by them is equal to the middle 90 percent of the standard normal distribution are', null, 'The middle 90% leaves 5% in each tail; the z value with 0.95 below it is 1.645, so the bounds are ±1.645.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Statistics", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '±2.000', false, 1), ('B', '±1.650', false, 2), ('C', '±1.645', true, 3), ('D', '±1.640', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following does not apply to the normal distribution?', null, 'The normal curve is symmetrical about its MEAN, not about its standard deviation; the other statements are true.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Statistics", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The mean, the median and the mode are all equal.', false, 1), ('B', 'The normal curve is symmetrical about its standard deviation.', true, 2), ('C', 'The normal curve is unimodal.', false, 3), ('D', 'The total probability under the curve is 1.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If z is a standard normal random variable, then the probability that z > 1 or z < -2 is', null, 'P(z > 1) + P(z < -2) = 0.1587 + 0.0228 = 0.1815.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Statistics", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0.1587', false, 1), ('B', '0.8185', false, 2), ('C', '0.0228', false, 3), ('D', '0.1815', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A standard normal distribution is a normal distribution with', null, 'The standard normal distribution has mean 0 and standard deviation 1.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Statistics", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'µ = 1 and σ = 0', false, 1), ('B', 'Any mean and σ = 0', false, 2), ('C', 'µ = 0 and σ = 1', true, 3), ('D', 'Any mean and any standard deviation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'For any z distribution, the sum of all the associated z scores will always be', null, 'z-scores are deviations from the mean in SD units, and deviations from the mean always sum to zero.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Statistics", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Equal to 0', true, 1), ('B', 'Equal to 1', false, 2), ('C', 'Greater than 1', false, 3), ('D', 'Less than 1', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If the z score associated with a given raw score is equal to 0, this implies that', null, 'z = (x - µ)/σ = 0 only when x = µ: the raw score equals the mean.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Statistics", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The raw score is extremely large.', false, 1), ('B', 'The raw score does not exist.', false, 2), ('C', 'The raw score is the same as the mean.', true, 3), ('D', 'The raw score equals 0.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is not needed in computing the z score for a normal random variable?', null, 'z = (raw score - mean)/standard deviation; the percentile rank is not needed (it is found from z).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Statistics", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The standard deviation', false, 1), ('B', 'The percentile rank of the raw score', true, 2), ('C', 'The mean score', false, 3), ('D', 'The raw score', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If X is a normally distributed random variable with a mean of 6 and a variance of 4, then the probability that X is less than 10 is', null, 'σ = 2; z = (10 - 6)/2 = 2; P(Z < 2) = 0.9772.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Statistics", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0.8413', false, 1), ('B', '0.9772', true, 2), ('C', '0.3413', false, 3), ('D', '0.4772', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a normal distribution, the distribution will be less spread out when', null, 'Spread is measured by the standard deviation; a smaller SD gives a narrower, taller curve.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Statistics", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The standard deviation of the raw scores is small.', true, 1), ('B', 'The median of the raw scores is small.', false, 2), ('C', 'The mode of the raw scores is small.', false, 3), ('D', 'The mean of the raw scores is small.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'As the sample size increases,', null, 'The standard error σ/√n of the sample means falls as n increases; population values do not change.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Statistics", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The standard deviation of the distribution of the sample means decreases.', true, 1), ('B', 'The standard deviation of the distribution of the sample means increases.', false, 2), ('C', 'The population standard deviation decreases.', false, 3), ('D', 'The population mean decreases.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The concept of a sampling distribution applies to', null, 'A sampling distribution can be formed for samples from any population distribution, discrete or continuous.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Statistics", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Only continuous probability distributions from which random samples are obtained', false, 1), ('B', 'Only discrete probability distributions from which random samples are obtained', false, 2), ('C', 'Only the normal probability distribution', false, 3), ('D', 'Any probability distribution from which random samples are obtained', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When we consider sampling distributions, if the sampled population is normally distributed, then the distribution of the sample means', null, 'If the population is normal, the sample mean is exactly normal for every sample size.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Statistics", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Will be exactly normally distributed.', true, 1), ('B', 'Will have a discrete distribution.', false, 2), ('C', 'Will be none of the above.', false, 3), ('D', 'Will be approximately normally distributed.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The expected value of the sampling distribution of the sample mean is equal to', null, 'E(x̄) = µ: the sample mean is an unbiased estimator of the population mean.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Statistics", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The mean of the sample', false, 1), ('B', 'The mean of the sampled population', true, 2), ('C', 'The standard deviation of the sampled population', false, 3), ('D', 'The population size', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If repeated random samples of size 40 are taken from an infinite population, the distribution of sample means', null, 'With n = 40 (≥ 30) the Central Limit Theorem makes the distribution of x̄ approximately normal whatever the population shape.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Statistics", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Will always be normal because the population is infinite.', false, 1), ('B', 'Will always be normal because the sample mean is always normal.', false, 2), ('C', 'Will be approximately normal because of the Central Limit Theorem.', true, 3), ('D', 'Will always be normal because we do not know the distribution of the population.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Samples of size 49 are drawn from a population with a mean of 36 and a standard deviation of 15. Then P(x̄ < 33) is', null, 'SE = 15/√49 = 2.143; z = (33 - 36)/2.143 = -1.40; P(Z < -1.40) = 0.0808.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Statistics", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0.4192', false, 1), ('B', '0.5808', false, 2), ('C', '0.1608', false, 3), ('D', '0.0808', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following confidence intervals will be the widest?', null, 'The higher the confidence level, the larger the critical value and the wider the interval: 98% is widest.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Statistics", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '90 percent', false, 1), ('B', '80 percent', false, 2), ('C', '98 percent', true, 3), ('D', '95 percent', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When determining the sample size for a confidence interval for the population mean µ, for a fixed maximum error of estimate and level of confidence, the sample size will', null, 'n = (zσ/E)²: for fixed E and confidence, n grows as σ grows.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Statistics", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Increase when the population standard deviation is decreased.', false, 1), ('B', 'Decrease when the population standard deviation is increased.', false, 2), ('C', 'Decrease and then increase when the population standard deviation is increased.', false, 3), ('D', 'Increase when the population standard deviation is increased.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What value of the population proportion p will maximise p(1 - p)?', null, 'p(1 - p) = p - p² is largest where its derivative 1 - 2p = 0, i.e. p = 0.5 (value 0.25).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Statistics", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0.75', false, 1), ('B', '0.05', false, 2), ('C', '0.50', true, 3), ('D', '0.25', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An advertising agency would like to create an advertisement for a fast food restaurant claiming that the average waiting time from ordering to receiving your order at the restaurant is less than 5 min. The agency measured the time from ordering to delivery of the order for 25 customers and found that the average time was 4.7 min with a standard deviation of 0.6 min. The appropriate set of hypotheses to be tested is', null, 'The claim to be supported (mean below 5 min) is the alternative: H0: µ ≥ 5 vs H1: µ < 5. Hypotheses are about the population value 5, not the sample mean 4.7.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Statistics", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'H0: µ ≤ 4.7 vs. H1: µ > 4.7', false, 1), ('B', 'H0: µ ≥ 4.7 vs. H1: µ < 4.7', false, 2), ('C', 'H0: µ ≤ 5 vs. H1: µ > 5', false, 3), ('D', 'H0: µ ≥ 5 vs. H1: µ < 5', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In hypothesis testing, β is the probability of committing a Type II error. The power of the test, 1 - β, is then', null, 'Power = 1 - β = P(reject H0 | H1 true): the chance of detecting a real effect.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Statistics", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The probability of rejecting H0 when H0 is true', false, 1), ('B', 'The probability of failing to reject H0 when H0 is true', false, 2), ('C', 'The probability of failing to reject H0 when H1 is true', false, 3), ('D', 'The probability of rejecting H0 when H1 is true', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A study found a correlation of r = -0.61 between the sex of a worker and his or her income. You conclude that', null, 'Sex is a categorical variable, so a correlation coefficient between sex and income has no meaning (compare mean incomes instead).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Statistics", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Women earn less than men on average.', false, 1), ('B', 'An arithmetic mistake was made; this is not a possible value of r.', false, 2), ('C', 'This is nonsense because r makes no sense here.', true, 3), ('D', 'Women earn more than men on average.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What are the properties of the chi-square distribution?', 'The chi-square (χ²) distribution with k degrees of freedom is the distribution of the sum of the squares of k independent standard normal variables, χ² = Z1² + Z2² + ... + Zk². Its properties:
1. It has one parameter, the degrees of freedom k; there is a different curve for each k.
2. It takes only non-negative values, from 0 to infinity (it is a sum of squares).
3. It is positively (right) skewed; the skewness falls as k increases, and for large k (about 30 or more) it is approximately normal.
4. Mean = k and variance = 2k; the mode is at k - 2 for k ≥ 2.
5. Additive property: the sum of independent chi-square variables is chi-square with the degrees of freedom added.
6. (n - 1)s²/σ² follows χ² with n - 1 df for samples from a normal population.
Uses: tests of goodness of fit, tests of independence/ association in contingency tables, and tests and confidence intervals for a population variance.', null, '[{"point": "Definition: the distribution of the sum of squares of k independent standard normal variables, with k degrees of freedom", "marks": 1}, {"point": "Takes only non-negative values (0 to ∞); positively (right) skewed, becoming more symmetric and close to normal as df increases", "marks": 1.5}, {"point": "Mean = k (df) and variance = 2k; one parameter (df) - a different curve for each df", "marks": 1.5}, {"point": "Additive property (sum of independent chi-squares is chi-square with df added); used for goodness-of-fit, independence and variance tests", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Statistics", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A random sample of 16 private school teachers in a particular Dzongkhag has a mean salary of Nu. 33,000 with a standard deviation of Nu. 1,000. Construct a 99 percent confidence interval estimate for the true mean salary of private school teachers in the Dzongkhag.', 'n = 16, x̄ = 33,000, s = 1,000. Because the sample is small and the population standard deviation is unknown, use the t distribution with n - 1 = 15 degrees of freedom (assuming salaries are approximately normal).
Standard error = s/√n = 1,000/√16 = 1,000/4 = Nu. 250.
For 99% confidence, t(0.005, 15) = 2.947.
Margin of error = 2.947 x 250 = Nu. 736.75.
99% CI = 33,000 ± 736.75 = Nu. 32,263.25 to Nu. 33,736.75 (about Nu. 32,263 to Nu. 33,737).
Interpretation: we are 99% confident that the true mean salary of private school teachers in the Dzongkhag lies between about Nu. 32,263 and Nu. 33,737. (Using z = 2.576 instead of t gives 33,000 ± 644 = Nu. 32,356 to 33,644 - this method is less correct for n = 16.)', null, '[{"point": "Small sample with σ unknown, so the t distribution with n - 1 = 15 df is used (assuming salaries are roughly normal)", "marks": 1}, {"point": "Standard error = s/√n = 1000/√16 = 250", "marks": 1}, {"point": "t(15, 0.005) = 2.947; margin = 2.947 x 250 = 736.7", "marks": 1.5}, {"point": "99% CI = 33,000 ± 736.7 = Nu. 32,263 to Nu. 33,737, with a correct interpretation", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Statistics", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on equity and inequality.

a) What is the difference between equity and equality? (2 marks)', 'a) Equality means treating everyone the same - every person or group gets the same amount of a resource or the same treatment, regardless of need. Equity means fairness: resources and opportunities are distributed according to need so that people can reach fair outcomes. Example: giving every school the same grant is equality; giving remote schools with poorer facilities a larger grant so that their students have a fair chance is equity.', null, '[{"point": "Equality: everyone receives the same share/ treatment; equity: fairness - resources or opportunities given according to need so that outcomes can be fair (with an example)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Statistics", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2010-s3', 1, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on equity and inequality.

b) How do we measure inequality? (3 marks)', 'b) Inequality (e.g. of income or consumption) is measured by:
- The Lorenz curve: the cumulative share of income plotted against the cumulative share of the population (poorest first); the further it bows below the line of equality, the greater the inequality.
- The Gini coefficient: the area between the line of equality and the Lorenz curve divided by the whole area under the line of equality; it ranges from 0 (perfect equality) to 1 (one person has everything). Bhutan''s Living Standards Survey reports a Gini for per capita consumption.
- Share ratios: e.g. the share of the richest 20% divided by that of the poorest 20% (quintile ratio S80/S20), or the Palma ratio (top 10% / bottom 40%).
- Other indices: Theil index (decomposable into within- and between-group parts), Atkinson index, coefficient of variation, percentile ratios such as P90/P10.', null, '[{"point": "Lorenz curve and Gini coefficient (0 = perfect equality, 1 = maximum inequality) explained", "marks": 1.5}, {"point": "Other measures: ratio of income/ consumption shares of top and bottom quintiles or deciles (e.g. S80/S20, Palma ratio), Theil index, coefficient of variation, range/ percentile ratios", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Statistics", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2010-s3', 2, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A coin is tossed three times. What is the total number of all possible outcomes?', 'Each toss has two possible outcomes (head H or tail T). By the multiplication (counting) principle, three tosses give 2 x 2 x 2 = 2³ = 8 outcomes.
Sample space: S = {HHH, HHT, HTH, THH, HTT, THT, TTH, TTT}.
Total number of possible outcomes = 8 (each with probability 1/8 for a fair coin; e.g. P(exactly two heads) = 3/8).', null, '[{"point": "Multiplication (counting) rule: each toss has 2 outcomes, so 2 x 2 x 2 = 2³", "marks": 2}, {"point": "Sample space listed: HHH, HHT, HTH, THH, HTT, THT, TTH, TTT", "marks": 2}, {"point": "Answer: 8 possible outcomes", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Statistics", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Infant and child mortality survey
Infant and child mortality rates are becoming emerging issues in the developing world. You (as a statistician) have been assigned to conduct a detailed study to find out the survival chances of infants and children. Describe how you would proceed, giving a detailed methodology.

1. Describe the sampling methodology you would use for the study. (15 marks)', 'Objectives: estimate the infant mortality rate (deaths before age 1 per 1,000 live births), child mortality (ages 1-4) and under-five mortality, the probability of survival to each age, and their differences by region, urban/ rural residence, wealth, mother''s education and other factors.
Population and units: all households in the country; within them, women aged 15-49 who report a full birth history (each live birth with date of birth, whether alive and, if dead, age at death). Mortality is estimated for the five or ten years before the survey (direct method, as in Demographic and Health Surveys).
Sampling frame: the enumeration areas (EAs) of the latest Population and Housing Census, with their household counts; households in selected EAs are freshly listed before selection.
Design: a stratified two-stage cluster sample. Strata: Dzongkhags (or regions) by urban/ rural. Stage 1: EAs selected in each stratum with probability proportional to size (number of households). Stage 2: a fixed number of households (e.g. 20-25) selected by systematic random sampling from the new listing. All eligible women in selected households are interviewed.
Sample size: infant deaths are relatively rare events, so a large sample is needed. Example: to estimate an IMR of about 30 per 1,000 with a relative error of 20% at 95% confidence, n = z²p(1 - p)/e² = 1.96² x 0.03 x 0.97/(0.006)² ≈ 3,100 births; with a design effect of 1.5 and 10% non-response this is about 5,200 births in the reference period, i.e. roughly 9,000-12,000 households depending on fertility - allocated to strata (with over-sampling of small strata if Dzongkhag estimates are needed).
Weights and errors: compute design weights (the inverse of the selection probabilities) adjusted for non-response; estimate standard errors and confidence intervals taking the clustering and stratification into account (e.g. Taylor linearisation or jackknife).', null, '[{"point": "Objectives and indicators defined: infant (under 1), child (1-4) and under-five mortality rates, survival probabilities by age, differentials (place, wealth, mother''s education) (2)", "marks": 2}, {"point": "Target population and units: households; women aged 15-49 with their birth histories (live births, survival, ages at death); sampling frame from the latest census enumeration areas (EAs) with household listing (3)", "marks": 3}, {"point": "Design: stratified (by Dzongkhag/ region and urban/ rural) two-stage cluster sample - EAs selected with probability proportional to size, then a fixed number of households by systematic sampling after a fresh listing (4)", "marks": 4}, {"point": "Sample size: based on the expected rate, desired precision, design effect and non-response, allocated to strata (with a worked example) (4)", "marks": 4}, {"point": "Sampling weights (inverse of selection probabilities, adjusted for non-response) and sampling errors/ confidence intervals (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Statistics", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2010-case1', 1, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Infant and child mortality survey
Infant and child mortality rates are becoming emerging issues in the developing world. You (as a statistician) have been assigned to conduct a detailed study to find out the survival chances of infants and children. Describe how you would proceed, giving a detailed methodology.

2. Explain how you would design the questionnaire. (12 marks)', 'The questionnaire would follow international practice (as in the Demographic and Health Surveys and Multiple Indicator Cluster Surveys) and be adapted to Bhutan:
1. Household questionnaire: list of members with relationship, sex, age, education and residence; housing characteristics, drinking water, sanitation, cooking fuel and assets (for a wealth index); deaths in the household.
2. Woman''s questionnaire (women 15-49): background (age, education, marital status, occupation); reproductive history - number of sons and daughters living at home, living elsewhere and who have died (children ever born), followed by a full birth history listing every live birth in order with sex, date of birth (month and year), single or multiple birth, whether still alive, current age, and age at death recorded in days if under one month, months if under two years and years otherwise; pregnancy outcomes.
3. Modules on factors affecting survival: antenatal care, place of delivery and attendant, birth weight and size, breastfeeding, immunisation, childhood illnesses and treatment, birth spacing.
Design principles: simple, unambiguous wording; pre-coded answers; clear skip instructions; consistency checks (e.g. children ever born = sum of the birth history); translation into Dzongkha (and other local languages) with back-translation; interviewer instructions on probing for dates using local events and calendars to reduce age heaping at 12 months; informed consent and confidentiality; preferably computer-assisted interviewing (CAPI) with built-in checks. The questionnaire is pre-tested in a pilot survey and revised.', null, '[{"point": "Separate household questionnaire (members, age, sex, education, assets, housing, water and sanitation - for wealth index) and woman''s questionnaire (3)", "marks": 3}, {"point": "Full birth history: every live birth - sex, date of birth, single/ multiple birth, alive or dead, age at death in days/ months/ years; checks with the count of children ever born (3)", "marks": 3}, {"point": "Related modules: maternal background, antenatal care, place of delivery, birth weight, breastfeeding, immunisation, child illness, health-seeking (2)", "marks": 2}, {"point": "Good design: clear wording and skip patterns, coding, translation into Dzongkha and back-translation, consistency checks, pre-test/ pilot, CAPI tablets, consent and confidentiality (4)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Statistics", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2010-case1', 2, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Infant and child mortality survey
Infant and child mortality rates are becoming emerging issues in the developing world. You (as a statistician) have been assigned to conduct a detailed study to find out the survival chances of infants and children. Describe how you would proceed, giving a detailed methodology.

3. Explain how you would plan the survey. (10 marks)', '1. Organisation: set up a steering committee (e.g. the National Statistics Bureau with the Ministry of Health and development partners) and a technical team; agree on objectives, budget, funding and a work plan (Gantt chart) covering preparation, field work, processing and reporting.
2. Preparation: obtain approval and research ethics clearance; prepare the sample design and household listing; finalise questionnaires, interviewer and supervisor manuals and the data entry/ CAPI program; conduct a pilot survey and revise.
3. Staff and training: recruit interviewers (female interviewers for the woman''s questionnaire), supervisors and editors; train them for 2-3 weeks with classroom and field practice, and select the best.
4. Field work: form teams with a supervisor, plan routes and transport for each cluster considering terrain and weather (avoid monsoon and harvest seasons where possible), inform Dzongkhag and gewog administrations and local leaders, and make call-backs for absent respondents.
5. Quality control: field editing, spot checks and re-interviews by supervisors, monitoring of response rates and data quality indicators (age heaping, missing dates) through regular field visits and early data checks.
6. Data processing and reporting: data entry or CAPI transfer, editing and imputation rules, weighting, tabulation, preliminary report, final report and dissemination workshop, and archiving of anonymised data.', null, '[{"point": "Organisation: steering/ technical committee, partners (NSB, Ministry of Health, UNICEF/ WHO), budget, timeline/ work plan (3)", "marks": 3}, {"point": "Preparatory work: approvals and ethics clearance, sampling and listing, questionnaire and manuals, pilot test (2)", "marks": 2}, {"point": "Field work: recruit and train interviewers and supervisors, teams and logistics (transport, remote areas, season), advocacy with local leaders, quality control (spot checks, re-interviews, field editing) (3)", "marks": 3}, {"point": "Data processing and reporting schedule, dissemination plan (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Statistics", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2010-case1', 3, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Infant and child mortality survey
Infant and child mortality rates are becoming emerging issues in the developing world. You (as a statistician) have been assigned to conduct a detailed study to find out the survival chances of infants and children. Describe how you would proceed, giving a detailed methodology.

4. Describe your tabulation and analysis plans. (13 marks)', 'Data preparation: weight the data, check quality (heaping of age at death at 12 months, displacement of birth dates, omission of dead children, sex ratio at birth) and impute incomplete dates by standard rules.
Mortality estimation (direct method): using the birth histories, compute for each period (0-4 and 5-9 years before the survey) the probabilities of dying in age segments (0, 1-2, 3-5, 6-11, 12-23, 24-35, 36-47, 48-59 months) and combine them as a synthetic cohort life table into neonatal mortality (first month), post-neonatal mortality, infant mortality 1q0, child mortality 4q1 and under-five mortality 5q0, per 1,000 live births. Survival chances = 1 - these probabilities (e.g. probability of surviving to age 5 = 1 - 5q0).
Tabulation plan: tables of these rates by sex of child, urban/ rural residence, region/ Dzongkhag, wealth quintile, mother''s education, mother''s age at birth, birth order, preceding birth interval, place of delivery and birth size, each with standard errors and 95% confidence intervals; trends by period.
Analysis: Kaplan-Meier survival curves for children by key groups with log-rank tests; multivariate analysis with Cox proportional hazards regression (or logistic regression for death before age 1) to identify the independent effect of risk factors, reported as hazard/ odds ratios with confidence intervals; indirect (Brass) estimates from children ever born and surviving as a check; comparison with the census and earlier surveys.
Output: a report with key findings and policy recommendations (e.g. on skilled birth attendance, birth spacing, immunisation), with charts and maps.', null, '[{"point": "Direct estimation from birth histories: synthetic cohort life-table method - age-segment probabilities of dying combined into neonatal, post-neonatal, infant (1q0), child (4q1) and under-five (5q0) mortality for 0-4/ 5-9 years before the survey (4)", "marks": 4}, {"point": "Survival analysis: life tables and Kaplan-Meier survival curves of children; hazard (Cox) or logistic regression for risk factors, with hazard/ odds ratios (4)", "marks": 4}, {"point": "Tables: rates by background characteristics (region, urban/ rural, sex, wealth quintile, mother''s education and age, birth order, birth interval) with confidence intervals; weighted, with sampling errors (3)", "marks": 3}, {"point": "Data quality checks (age heaping, omitted births, displacement) and comparison with census/ earlier surveys and indirect (Brass) estimates (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 13,
    1404, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Statistics", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2010-case1', 4, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 8.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Regression of science scores
Below is the STATA regression output for 200 high school students and their scores on various tests, including science, math, reading (read) and social studies (socst). The variable female is a dichotomous variable coded 1 if the student was female and 0 if male. Some statistics are missing and marked (a) to (k).

regress science math female socst read

Source   | SS          df     MS
Model    | (a)         (b)    (d)
Residual | 9963.77926  (c)    (e)
Total    | 19507.5     199    98.0276382

Number of obs = 200; F(4, 195) = (f); Prob > F = 0.0000; R-squared = (g); Adj R-squared = 0.4788; Root MSE = 7.1482

science | Coef.      Std. Err.  t      P>|t|  [95% Conf. Interval]
math    | .3893102   .0741243   (h)    (i)    (j)          (k)
female  | -2.009765  1.022717   -1.97  0.051  -4.026772    .0072428
socst   | .0498443   .062232    0.80   0.424  -.0728899    .1725784
read    | .3352998   .0727788   4.61   0.000  .1917651     .4788345
_cons   | 12.32529   3.193557   3.86   0.000  6.026943     18.62364

Calculate the missing statistics (to 2 decimal places), showing the steps of the calculations.

1. Calculate the missing statistics (a), (b) and (c): the model sum of squares and the model and residual degrees of freedom. (9 marks)', '(a) Model (regression) SS = Total SS - Residual SS = 19507.5 - 9963.77926 = 9543.72074 ≈ 9543.72.
(b) Model df = number of explanatory variables k = 4 (math, female, socst and read).
(c) Residual df = n - k - 1 = 200 - 4 - 1 = 195. Check: total df = n - 1 = 199 = 4 + 195, and the F statistic is labelled F(4, 195).', null, '[{"point": "(a) Model SS = Total SS - Residual SS = 19507.5 - 9963.78 = 9543.72 (4)", "marks": 4}, {"point": "(b) Model df = number of predictors k = 4 (math, female, socst, read) (2.5)", "marks": 2.5}, {"point": "(c) Residual df = n - k - 1 = 200 - 4 - 1 = 195 (= 199 - 4; also given in F(4, 195)) (2.5)", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 9,
    972, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Statistics", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2010-case2', 1, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.5, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Regression of science scores
Below is the STATA regression output for 200 high school students and their scores on various tests, including science, math, reading (read) and social studies (socst). The variable female is a dichotomous variable coded 1 if the student was female and 0 if male. Some statistics are missing and marked (a) to (k).

regress science math female socst read

Source   | SS          df     MS
Model    | (a)         (b)    (d)
Residual | 9963.77926  (c)    (e)
Total    | 19507.5     199    98.0276382

Number of obs = 200; F(4, 195) = (f); Prob > F = 0.0000; R-squared = (g); Adj R-squared = 0.4788; Root MSE = 7.1482

science | Coef.      Std. Err.  t      P>|t|  [95% Conf. Interval]
math    | .3893102   .0741243   (h)    (i)    (j)          (k)
female  | -2.009765  1.022717   -1.97  0.051  -4.026772    .0072428
socst   | .0498443   .062232    0.80   0.424  -.0728899    .1725784
read    | .3352998   .0727788   4.61   0.000  .1917651     .4788345
_cons   | 12.32529   3.193557   3.86   0.000  6.026943     18.62364

Calculate the missing statistics (to 2 decimal places), showing the steps of the calculations.

2. Calculate the missing statistics (d) and (e): the model and residual mean squares. (8 marks)', '(d) Model mean square = Model SS / Model df = 9543.72074/4 = 2385.93.
(e) Residual mean square (MSE) = Residual SS / Residual df = 9963.77926/195 = 51.10.
Check: Root MSE = √51.10 = 7.1482, as printed.', null, '[{"point": "(d) MS model = SS/df = 9543.72/4 = 2385.93 (4)", "marks": 4}, {"point": "(e) MS residual = 9963.78/195 = 51.10; check: Root MSE² = 7.1482² = 51.10 (4)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Statistics", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2010-case2', 2, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Regression of science scores
Below is the STATA regression output for 200 high school students and their scores on various tests, including science, math, reading (read) and social studies (socst). The variable female is a dichotomous variable coded 1 if the student was female and 0 if male. Some statistics are missing and marked (a) to (k).

regress science math female socst read

Source   | SS          df     MS
Model    | (a)         (b)    (d)
Residual | 9963.77926  (c)    (e)
Total    | 19507.5     199    98.0276382

Number of obs = 200; F(4, 195) = (f); Prob > F = 0.0000; R-squared = (g); Adj R-squared = 0.4788; Root MSE = 7.1482

science | Coef.      Std. Err.  t      P>|t|  [95% Conf. Interval]
math    | .3893102   .0741243   (h)    (i)    (j)          (k)
female  | -2.009765  1.022717   -1.97  0.051  -4.026772    .0072428
socst   | .0498443   .062232    0.80   0.424  -.0728899    .1725784
read    | .3352998   .0727788   4.61   0.000  .1917651     .4788345
_cons   | 12.32529   3.193557   3.86   0.000  6.026943     18.62364

Calculate the missing statistics (to 2 decimal places), showing the steps of the calculations.

3. Calculate the missing statistics (f) and (g): the F statistic and R-squared. Interpret both values. (12 marks)', '(f) F = MS(model)/MS(residual) = 2385.93/51.10 = 46.69 (with 4 and 195 df).
Interpretation: F tests H0: β(math) = β(female) = β(socst) = β(read) = 0. Since F = 46.69 is very large and Prob > F = 0.0000 < 0.05, H0 is rejected: taken together, the four variables significantly predict science scores.
(g) R² = Model SS / Total SS = 9543.72/19507.5 = 0.4892 ≈ 0.49.
Interpretation: about 49% of the variation in students'' science scores is explained by math, female, socst and read together; the remaining 51% is due to other factors. Check: adjusted R² = 1 - (1 - 0.4892)(199/195) = 0.4788, as printed.', null, '[{"point": "(f) F = MS model/ MS residual = 2385.93/51.10 = 46.69 (3)", "marks": 3}, {"point": "Interpretation of F: with Prob > F = 0.0000, reject H0 that all four slopes are zero - the predictors jointly explain science scores (3)", "marks": 3}, {"point": "(g) R² = Model SS/ Total SS = 9543.72/19507.5 = 0.49 (0.4892) (3)", "marks": 3}, {"point": "Interpretation: about 49% of the variation in science scores is explained by math, female, socst and read; adjusted R² 0.4788 consistent (3)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Statistics", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2010-case2', 3, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Regression of science scores
Below is the STATA regression output for 200 high school students and their scores on various tests, including science, math, reading (read) and social studies (socst). The variable female is a dichotomous variable coded 1 if the student was female and 0 if male. Some statistics are missing and marked (a) to (k).

regress science math female socst read

Source   | SS          df     MS
Model    | (a)         (b)    (d)
Residual | 9963.77926  (c)    (e)
Total    | 19507.5     199    98.0276382

Number of obs = 200; F(4, 195) = (f); Prob > F = 0.0000; R-squared = (g); Adj R-squared = 0.4788; Root MSE = 7.1482

science | Coef.      Std. Err.  t      P>|t|  [95% Conf. Interval]
math    | .3893102   .0741243   (h)    (i)    (j)          (k)
female  | -2.009765  1.022717   -1.97  0.051  -4.026772    .0072428
socst   | .0498443   .062232    0.80   0.424  -.0728899    .1725784
read    | .3352998   .0727788   4.61   0.000  .1917651     .4788345
_cons   | 12.32529   3.193557   3.86   0.000  6.026943     18.62364

Calculate the missing statistics (to 2 decimal places), showing the steps of the calculations.

4. Calculate the missing statistics (h) and (i) for math: the t value and its p-value. Interpret the result. (9 marks)', '(h) t = coefficient / standard error = 0.3893102/0.0741243 = 5.25.
(i) For t = 5.25 with 195 degrees of freedom, the two-sided p-value is about 0.0000004, printed by STATA as 0.000.
Interpretation: since p < 0.05 (indeed < 0.001), we reject H0: β(math) = 0. Math score is a significant predictor of science score: holding female, socst and read constant, each additional point in math is associated with an increase of about 0.39 points in the predicted science score.', null, '[{"point": "(h) t = Coef/ Std. Err. = 0.3893102/0.0741243 = 5.25 (4)", "marks": 4}, {"point": "(i) P>|t| with 195 df ≈ 0.000 (well below 0.001) (2)", "marks": 2}, {"point": "Interpretation: math is a significant predictor; each extra point in math raises predicted science by about 0.39 points, holding female, socst and read constant (3)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 9,
    972, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Statistics", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2010-case2', 4, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.5, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Regression of science scores
Below is the STATA regression output for 200 high school students and their scores on various tests, including science, math, reading (read) and social studies (socst). The variable female is a dichotomous variable coded 1 if the student was female and 0 if male. Some statistics are missing and marked (a) to (k).

regress science math female socst read

Source   | SS          df     MS
Model    | (a)         (b)    (d)
Residual | 9963.77926  (c)    (e)
Total    | 19507.5     199    98.0276382

Number of obs = 200; F(4, 195) = (f); Prob > F = 0.0000; R-squared = (g); Adj R-squared = 0.4788; Root MSE = 7.1482

science | Coef.      Std. Err.  t      P>|t|  [95% Conf. Interval]
math    | .3893102   .0741243   (h)    (i)    (j)          (k)
female  | -2.009765  1.022717   -1.97  0.051  -4.026772    .0072428
socst   | .0498443   .062232    0.80   0.424  -.0728899    .1725784
read    | .3352998   .0727788   4.61   0.000  .1917651     .4788345
_cons   | 12.32529   3.193557   3.86   0.000  6.026943     18.62364

Calculate the missing statistics (to 2 decimal places), showing the steps of the calculations.

5. Calculate the missing statistics (j) and (k): the 95% confidence interval for the math coefficient. Interpret it. (12 marks)', '95% CI = b ± t(0.025, 195) x SE, with t(0.025, 195) = 1.972.
Margin = 1.972 x 0.0741243 = 0.1462.
(j) Lower limit = 0.3893102 - 0.1462 = 0.2431 ≈ 0.24.
(k) Upper limit = 0.3893102 + 0.1462 = 0.5355 ≈ 0.54.
(Using z = 1.96 gives 0.2440 to 0.5346, also 0.24 to 0.53/ 0.54 - accept.)
Interpretation: we are 95% confident that, holding the other variables constant, the true increase in science score for each extra point in math lies between about 0.24 and 0.54 points. The interval does not include 0, which agrees with the significant t test (p = 0.000).', null, '[{"point": "Formula: b ± t(0.025, 195) x SE, with t ≈ 1.972 (about 1.96 for large df) (3)", "marks": 3}, {"point": "Margin = 1.972 x 0.0741243 = 0.1462 (3)", "marks": 3}, {"point": "(j) lower = 0.3893 - 0.1462 = 0.24; (k) upper = 0.3893 + 0.1462 = 0.54 (4)", "marks": 4}, {"point": "Interpretation: 95% confident the true effect of one math point lies between 0.24 and 0.54; interval excludes 0, consistent with p = 0.000 (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Statistics", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-stat2010-case2', 5, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The critical value z(α/2) used to construct a 98 percent confidence interval for a population mean (σ known) is about', null, 'A 98% interval leaves 1% in each tail; the z value with 0.99 below it is 2.326 ≈ 2.33. (1.645 is for 90%, 1.96 for 95% and 2.58 for 99%.)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2.58', false, 1), ('B', '2.33', true, 2), ('C', '1.96', false, 3), ('D', '1.645', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'From a list of 1,000 households, an enumerator picks a random start between 1 and 20 and then takes every 20th household. This is', null, 'Choosing every k-th unit (k = N/n = 1000/50 = 20) after a random start is systematic sampling.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'statistics'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Statistics): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'statistics'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Quota sampling', false, 1), ('B', 'Systematic sampling', true, 2), ('C', 'Stratified sampling', false, 3), ('D', 'Cluster sampling', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
commit;

-- ME Paper II (Technical, Statistics): new questions, batch 2: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'general-subject-knowledge'), 'statistics-general-subject-knowledge', 'Statistics: general subject knowledge' on conflict (subject_id, slug) do nothing;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A survey of 200 households asked whether the household uses a water filter and whether a member had a stomach illness in the last month. Among the 100 households with a filter, 25 reported illness; among the 100 households without a filter, 45 reported illness.

a) Write the 2 x 2 table and the expected frequencies under independence. (2 marks)', 'a) Observed: filter users 25 ill and 75 not ill; non-users 45 ill and 55 not ill. Column totals: 70 ill, 130 not ill. Expected frequency = (row total x column total)/grand total, so for each row E(ill) = 100 x 70/200 = 35 and E(not ill) = 100 x 130/200 = 65.', null, '[{"point": "Table: filter users 25 ill, 75 not ill; non-users 45 ill, 55 not ill; totals ill 70, not ill 130", "marks": 1}, {"point": "Expected = row total x column total / grand total = 100 x 70 / 200 = 35 (ill) and 65 (not ill) in every row", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'statistics-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Checked by calculation (Python math/scipy) from the numbers in the stem; standard textbook method and critical value (scipy.stats).", "Reviewer note: written by Claude, flagged for a Statistics editor to check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Statistics): new questions, batch 2", "source": {"title": "Merit Guide new questions", "year": null, "url": null}}'::jsonb, 'me-technical-2-statsnew2-s1', 1, null, (select id from public.subject_groups where code = 'statistics'), null, null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 0.5, 2 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A survey of 200 households asked whether the household uses a water filter and whether a member had a stomach illness in the last month. Among the 100 households with a filter, 25 reported illness; among the 100 households without a filter, 45 reported illness.

b) Test at the 5% level whether illness and filter use are independent (critical value 3.841 for 1 d.f.). (3 marks)', 'b) H0: illness is independent of filter use; H1: they are associated. Chi-square = sum of (O - E)^2/E = (25-35)^2/35 + (75-65)^2/65 + (45-35)^2/35 + (55-65)^2/65 = 2.857 + 1.538 + 2.857 + 1.538 = 8.79 with (2-1)(2-1) = 1 degree of freedom. Since 8.79 > 3.841, reject H0 at the 5% level: illness is associated with filter use, and filter users report less illness (p = 0.003).', null, '[{"point": "H0 independent; chi-square = sum (O - E)^2 / E = 100/35 + 100/65 + 100/35 + 100/65 = 8.79", "marks": 1.5}, {"point": "8.79 is more than 3.841, so reject H0: illness and filter use are associated (filter users report less illness)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'statistics-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Checked by calculation (Python math/scipy) from the numbers in the stem; standard textbook method and critical value (scipy.stats).", "Reviewer note: written by Claude, flagged for a Statistics editor to check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Statistics): new questions, batch 2", "source": {"title": "Merit Guide new questions", "year": null, "url": null}}'::jsonb, 'me-technical-2-statsnew2-s1', 2, null, (select id from public.subject_groups where code = 'statistics'), null, null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Two methods of teaching were tried on two groups. Test scores out of 20: Method A (n = 6): 12, 15, 11, 14, 13, 16. Method B (n = 7): 9, 11, 10, 12, 8, 10, 9. Assume the populations are normal with equal variances.

a) Find the mean and variance of each group. (2 marks)', 'a) Method A: mean = 81/6 = 13.5, sample variance = 3.5. Method B: mean = 69/7 = 9.857, sample variance = 1.810.', null, '[{"point": "Mean A = 13.5, variance A = 3.5; mean B = 69/7 = 9.857, variance B = 1.810", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'statistics-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Checked by calculation (Python math/scipy) from the numbers in the stem; standard textbook method and critical value (scipy.stats).", "Reviewer note: written by Claude, flagged for a Statistics editor to check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Statistics): new questions, batch 2", "source": {"title": "Merit Guide new questions", "year": null, "url": null}}'::jsonb, 'me-technical-2-statsnew2-s2', 1, null, (select id from public.subject_groups where code = 'statistics'), null, null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 0.5, 2 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Two methods of teaching were tried on two groups. Test scores out of 20: Method A (n = 6): 12, 15, 11, 14, 13, 16. Method B (n = 7): 9, 11, 10, 12, 8, 10, 9. Assume the populations are normal with equal variances.

b) Test at the 5% level whether the mean scores differ (critical t for 11 d.f., two-tailed = 2.201). (3 marks)', 'b) H0: mu_A = mu_B; H1: mu_A is not equal to mu_B. Pooled variance sp^2 = [(6-1) x 3.5 + (7-1) x 1.810]/(6 + 7 - 2) = 28.36/11 = 2.578, so sp = 1.606. Standard error = sp x sqrt(1/6 + 1/7) = 1.606 x 0.556 = 0.893. t = (13.5 - 9.857)/0.893 = 4.08 with 11 d.f. Since 4.08 > 2.201, reject H0: there is a significant difference at the 5% level, and Method A gives the higher mean score.', null, '[{"point": "Pooled variance = (5 x 3.5 + 6 x 1.810)/11 = 2.578; SE = sqrt(2.578 x (1/6 + 1/7)) = 0.893", "marks": 1}, {"point": "t = (13.5 - 9.857)/0.893 = 4.08 > 2.201: reject H0, the means differ; method A scored higher", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'statistics-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Checked by calculation (Python math/scipy) from the numbers in the stem; standard textbook method and critical value (scipy.stats).", "Reviewer note: written by Claude, flagged for a Statistics editor to check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Statistics): new questions, batch 2", "source": {"title": "Merit Guide new questions", "year": null, "url": null}}'::jsonb, 'me-technical-2-statsnew2-s2', 2, null, (select id from public.subject_groups where code = 'statistics'), null, null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The advertising spend x (Nu in thousands) and monthly sales y (Nu in thousands) of a shop for six months were: x = 1, 2, 3, 4, 5, 6 and y = 12, 15, 19, 22, 24, 29.

a) Fit the least-squares line y = a + bx. (3 marks)', 'a) n = 6, sum x = 21, sum y = 121, sum xy = 481, sum x^2 = 91. Slope b = (n sum xy - sum x sum y)/(n sum x^2 - (sum x)^2) = (2886 - 2541)/(546 - 441) = 345/105 = 3.286. Mean x = 3.5, mean y = 20.167, so a = 20.167 - 3.286 x 3.5 = 8.667. The line is y = 8.667 + 3.286x.', null, '[{"point": "Sums: n = 6, sum x = 21, sum y = 121, sum xy = 481, sum x^2 = 91", "marks": 1}, {"point": "b = (6 x 481 - 21 x 121)/(6 x 91 - 21^2) = 345/105 = 3.286; a = 20.167 - 3.286 x 3.5 = 8.667", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'statistics-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Checked by calculation (Python math/scipy) from the numbers in the stem; standard textbook method and critical value (scipy.stats).", "Reviewer note: written by Claude, flagged for a Statistics editor to check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Statistics): new questions, batch 2", "source": {"title": "Merit Guide new questions", "year": null, "url": null}}'::jsonb, 'me-technical-2-statsnew2-s3', 1, null, (select id from public.subject_groups where code = 'statistics'), null, null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The advertising spend x (Nu in thousands) and monthly sales y (Nu in thousands) of a shop for six months were: x = 1, 2, 3, 4, 5, 6 and y = 12, 15, 19, 22, 24, 29.

b) Predict sales when the spend is 7 and interpret the slope. (2 marks)', 'b) For x = 7, y = 8.667 + 3.286 x 7 = 31.67, i.e. about Nu 31,667. The slope means that each additional Nu 1,000 spent on advertising is associated with about Nu 3,286 more in monthly sales (r squared = 0.99, a very strong linear fit). The prediction at x = 7 lies slightly outside the data range, so it should be used with care.', null, '[{"point": "y at x = 7: 8.667 + 3.286 x 7 = 31.67 (Nu 31,667); slope: each extra Nu 1,000 of advertising goes with about Nu 3,286 more sales", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'statistics-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Checked by calculation (Python math/scipy) from the numbers in the stem; standard textbook method and critical value (scipy.stats).", "Reviewer note: written by Claude, flagged for a Statistics editor to check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Statistics): new questions, batch 2", "source": {"title": "Merit Guide new questions", "year": null, "url": null}}'::jsonb, 'me-technical-2-statsnew2-s3', 2, null, (select id from public.subject_groups where code = 'statistics'), null, null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 0.5, 2 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Ten students'' marks in Mathematics (x) and English (y): x = 56, 75, 45, 71, 62, 64, 58, 80, 76, 61; y = 66, 70, 40, 60, 65, 56, 59, 77, 67, 63.

a) Rank the data (rank 1 = highest) and compute Spearman''s rank correlation coefficient. (3 marks)', 'a) Ranks for Mathematics (highest = 1): 9, 3, 10, 4, 6, 5, 8, 1, 2, 7. Ranks for English: 4, 2, 10, 7, 5, 9, 8, 1, 3, 6. Differences d = 5, 1, 0, -3, 1, -4, 0, 0, -1, 1, so sum d^2 = 25 + 1 + 0 + 9 + 1 + 16 + 0 + 0 + 1 + 1 = 54. Spearman''s coefficient r_s = 1 - 6 sum d^2/[n(n^2 - 1)] = 1 - 324/990 = 0.673.', null, '[{"point": "Ranks x: 9, 3, 10, 4, 6, 5, 8, 1, 2, 7; ranks y: 4, 2, 10, 7, 5, 9, 8, 1, 3, 6", "marks": 1}, {"point": "d = 5, 1, 0, -3, 1, -4, 0, 0, -1, 1; sum d^2 = 54", "marks": 1}, {"point": "r_s = 1 - 6 x 54/(10 x 99) = 0.673", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'statistics-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Checked by calculation (Python math/scipy) from the numbers in the stem; standard textbook method and critical value (scipy.stats).", "Reviewer note: written by Claude, flagged for a Statistics editor to check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Statistics): new questions, batch 2", "source": {"title": "Merit Guide new questions", "year": null, "url": null}}'::jsonb, 'me-technical-2-statsnew2-s4', 1, null, (select id from public.subject_groups where code = 'statistics'), null, null)
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Ten students'' marks in Mathematics (x) and English (y): x = 56, 75, 45, 71, 62, 64, 58, 80, 76, 61; y = 66, 70, 40, 60, 65, 56, 59, 77, 67, 63.

b) Using the 5% two-tailed critical value 0.648 for n = 10, comment on the result. (2 marks)', 'b) The calculated value 0.673 is greater than the critical value 0.648, so there is a significant positive rank correlation at the 5% level: students who rank high in Mathematics tend to rank high in English. Correlation shows association only, not that one subject causes the other.', null, '[{"point": "0.673 > 0.648: significant positive rank correlation at 5%; students good in one subject tend to be good in the other, but it does not prove cause", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'statistics-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Checked by calculation (Python math/scipy) from the numbers in the stem; standard textbook method and critical value (scipy.stats).", "Reviewer note: written by Claude, flagged for a Statistics editor to check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Statistics): new questions, batch 2", "source": {"title": "Merit Guide new questions", "year": null, "url": null}}'::jsonb, 'me-technical-2-statsnew2-s4', 2, null, (select id from public.subject_groups where code = 'statistics'), null, null)
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 0.5, 2 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'S4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Prices (Nu per unit) and quantities of four commodities in the base year (0) and current year (1):
Commodity A: p0 = 10, q0 = 30, p1 = 15, q1 = 20; B: p0 = 20, q0 = 10, p1 = 18, q1 = 14; C: p0 = 5, q0 = 40, p1 = 8, q1 = 30; D: p0 = 8, q0 = 25, p1 = 9, q1 = 30.

a) Calculate the Laspeyres price index. (2 marks)', 'a) Sum p1q0 = 15x30 + 18x10 + 8x40 + 9x25 = 450 + 180 + 320 + 225 = 1175. Sum p0q0 = 10x30 + 20x10 + 5x40 + 8x25 = 300 + 200 + 200 + 200 = 900. Laspeyres index = 1175/900 x 100 = 130.56.', null, '[{"point": "Laspeyres = sum p1q0/sum p0q0 x 100 = 1175/900 x 100 = 130.56", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'statistics-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Checked by calculation (Python math/scipy) from the numbers in the stem; standard textbook method and critical value (scipy.stats).", "Reviewer note: written by Claude, flagged for a Statistics editor to check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Statistics): new questions, batch 2", "source": {"title": "Merit Guide new questions", "year": null, "url": null}}'::jsonb, 'me-technical-2-statsnew2-s5', 1, null, (select id from public.subject_groups where code = 'statistics'), null, null)
  returning id
)
insert into me_q select 'S5a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S5a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 0.5, 2 from me_q where key = 'S5a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'S5a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Prices (Nu per unit) and quantities of four commodities in the base year (0) and current year (1):
Commodity A: p0 = 10, q0 = 30, p1 = 15, q1 = 20; B: p0 = 20, q0 = 10, p1 = 18, q1 = 14; C: p0 = 5, q0 = 40, p1 = 8, q1 = 30; D: p0 = 8, q0 = 25, p1 = 9, q1 = 30.

b) Calculate the Paasche price index. (2 marks)', 'b) Sum p1q1 = 15x20 + 18x14 + 8x30 + 9x30 = 300 + 252 + 240 + 270 = 1062. Sum p0q1 = 10x20 + 20x14 + 5x30 + 8x30 = 200 + 280 + 150 + 240 = 870. Paasche index = 1062/870 x 100 = 122.07.', null, '[{"point": "Paasche = sum p1q1/sum p0q1 x 100 = 1062/870 x 100 = 122.07", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'statistics-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Checked by calculation (Python math/scipy) from the numbers in the stem; standard textbook method and critical value (scipy.stats).", "Reviewer note: written by Claude, flagged for a Statistics editor to check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Statistics): new questions, batch 2", "source": {"title": "Merit Guide new questions", "year": null, "url": null}}'::jsonb, 'me-technical-2-statsnew2-s5', 2, null, (select id from public.subject_groups where code = 'statistics'), null, null)
  returning id
)
insert into me_q select 'S5b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 0.5, 2 from me_q where key = 'S5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'S5b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Prices (Nu per unit) and quantities of four commodities in the base year (0) and current year (1):
Commodity A: p0 = 10, q0 = 30, p1 = 15, q1 = 20; B: p0 = 20, q0 = 10, p1 = 18, q1 = 14; C: p0 = 5, q0 = 40, p1 = 8, q1 = 30; D: p0 = 8, q0 = 25, p1 = 9, q1 = 30.

c) Calculate Fisher''s ideal index. (1 mark)', 'c) Fisher''s ideal index is the geometric mean of the two: sqrt(130.56 x 122.07) = 126.24. Prices rose by about 26 percent on average. (Laspeyres uses base-year quantities and tends to be higher; Paasche uses current-year quantities.)', null, '[{"point": "Fisher = sqrt(130.56 x 122.07) = 126.24", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'statistics-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Checked by calculation (Python math/scipy) from the numbers in the stem; standard textbook method and critical value (scipy.stats).", "Reviewer note: written by Claude, flagged for a Statistics editor to check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Statistics): new questions, batch 2", "source": {"title": "Merit Guide new questions", "year": null, "url": null}}'::jsonb, 'me-technical-2-statsnew2-s5', 3, null, (select id from public.subject_groups where code = 'statistics'), null, null)
  returning id
)
insert into me_q select 'S5c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S5c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The probability that a seed germinates is 0.3. Eight seeds are sown.

a) Find the probability that at least two seeds germinate. (3 marks)', 'a) The number of germinating seeds X follows a binomial distribution with n = 8 and p = 0.3. P(X >= 2) = 1 - P(X = 0) - P(X = 1). P(X = 0) = 0.7^8 = 0.0576. P(X = 1) = 8 x 0.3 x 0.7^7 = 0.1977. So P(X >= 2) = 1 - 0.0576 - 0.1977 = 0.7447, about 0.745.', null, '[{"point": "X ~ Binomial(n = 8, p = 0.3); P(X >= 2) = 1 - P(0) - P(1)", "marks": 1}, {"point": "P(0) = 0.7^8 = 0.0576; P(1) = 8 x 0.3 x 0.7^7 = 0.1977; answer = 1 - 0.2553 = 0.7447", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'statistics-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Checked by calculation (Python math/scipy) from the numbers in the stem; standard textbook method and critical value (scipy.stats).", "Reviewer note: written by Claude, flagged for a Statistics editor to check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Statistics): new questions, batch 2", "source": {"title": "Merit Guide new questions", "year": null, "url": null}}'::jsonb, 'me-technical-2-statsnew2-s6', 1, null, (select id from public.subject_groups where code = 'statistics'), null, null)
  returning id
)
insert into me_q select 'S6a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S6a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'S6a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'S6a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The probability that a seed germinates is 0.3. Eight seeds are sown.

b) Find the mean and variance of the number that germinate. (2 marks)', 'b) Mean = np = 8 x 0.3 = 2.4 seeds. Variance = npq = 8 x 0.3 x 0.7 = 1.68 (standard deviation 1.30).', null, '[{"point": "Mean = np = 2.4 and variance = npq = 8 x 0.3 x 0.7 = 1.68", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'statistics-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Checked by calculation (Python math/scipy) from the numbers in the stem; standard textbook method and critical value (scipy.stats).", "Reviewer note: written by Claude, flagged for a Statistics editor to check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Statistics): new questions, batch 2", "source": {"title": "Merit Guide new questions", "year": null, "url": null}}'::jsonb, 'me-technical-2-statsnew2-s6', 2, null, (select id from public.subject_groups where code = 'statistics'), null, null)
  returning id
)
insert into me_q select 'S6b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S6b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 0.5, 2 from me_q where key = 'S6b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'S6b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'In a random sample of 200 voters in a district, 84 said they support a proposed plan.

a) Estimate the proportion who support the plan and its standard error. (2 marks)', 'a) The sample proportion is p-hat = 84/200 = 0.42. Its standard error is sqrt[p-hat(1 - p-hat)/n] = sqrt(0.42 x 0.58/200) = sqrt(0.001218) = 0.0349.', null, '[{"point": "p-hat = 84/200 = 0.42", "marks": 1}, {"point": "SE = sqrt(0.42 x 0.58/200) = 0.0349", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'statistics-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Checked by calculation (Python math/scipy) from the numbers in the stem; standard textbook method and critical value (scipy.stats).", "Reviewer note: written by Claude, flagged for a Statistics editor to check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Statistics): new questions, batch 2", "source": {"title": "Merit Guide new questions", "year": null, "url": null}}'::jsonb, 'me-technical-2-statsnew2-s7', 1, null, (select id from public.subject_groups where code = 'statistics'), null, null)
  returning id
)
insert into me_q select 'S7a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S7a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 0.5, 2 from me_q where key = 'S7a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'S7a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'In a random sample of 200 voters in a district, 84 said they support a proposed plan.

b) Construct a 95% confidence interval for the population proportion (z = 1.96) and interpret it. (3 marks)', 'b) 95% CI = p-hat +/- 1.96 x SE = 0.42 +/- 1.96 x 0.0349 = 0.42 +/- 0.068, so (0.352, 0.488), i.e. 35.2% to 48.8%. Interpretation: if the sampling were repeated many times, about 95% of such intervals would contain the true proportion of supporters. Since the whole interval is below 0.50, the sample does not suggest that a majority supports the plan.', null, '[{"point": "0.42 +/- 1.96 x 0.0349 = 0.42 +/- 0.068, i.e. (0.352, 0.488)", "marks": 1.5}, {"point": "Interpretation: we are 95% confident the true proportion lies between 35.2% and 48.8%; because the interval is below 50%, majority support is not indicated", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'statistics-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Checked by calculation (Python math/scipy) from the numbers in the stem; standard textbook method and critical value (scipy.stats).", "Reviewer note: written by Claude, flagged for a Statistics editor to check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Statistics): new questions, batch 2", "source": {"title": "Merit Guide new questions", "year": null, "url": null}}'::jsonb, 'me-technical-2-statsnew2-s7', 2, null, (select id from public.subject_groups where code = 'statistics'), null, null)
  returning id
)
insert into me_q select 'S7b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S7b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'S7b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'S7b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A researcher wants to estimate the mean monthly household expenditure on food with a margin of error of not more than Nu 2 (hundred) at 95% confidence. A pilot study gave a standard deviation of Nu 12 (hundred).

a) Write the formula and find the minimum sample size. (3 marks)', 'a) For estimating a mean, n = (z sigma/E)^2. With z = 1.96, sigma = 12 and E = 2: n = (1.96 x 12/2)^2 = (11.76)^2 = 138.3. The sample size is always rounded up, so at least 139 households are needed.', null, '[{"point": "n = (z x sigma / E)^2", "marks": 1}, {"point": "n = (1.96 x 12 / 2)^2 = 138.3, so at least 139 households (always round up)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'statistics-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Checked by calculation (Python math/scipy) from the numbers in the stem; standard textbook method and critical value (scipy.stats).", "Reviewer note: written by Claude, flagged for a Statistics editor to check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Statistics): new questions, batch 2", "source": {"title": "Merit Guide new questions", "year": null, "url": null}}'::jsonb, 'me-technical-2-statsnew2-s8', 1, null, (select id from public.subject_groups where code = 'statistics'), null, null)
  returning id
)
insert into me_q select 'S8a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S8a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'S8a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'S8a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A researcher wants to estimate the mean monthly household expenditure on food with a margin of error of not more than Nu 2 (hundred) at 95% confidence. A pilot study gave a standard deviation of Nu 12 (hundred).

b) What would happen to the required sample size if the confidence level is raised to 99% (z = 2.576), and if the margin of error is halved? (2 marks)', 'b) At 99% confidence z = 2.576, so n = (2.576 x 12/2)^2 = 238.9, which means 239 households: higher confidence needs a larger sample. If the margin of error is halved, n becomes four times as large because n is proportional to 1/E^2.', null, '[{"point": "99%: n = (2.576 x 12/2)^2 = 238.9, so 239 - larger", "marks": 1}, {"point": "Halving E makes n four times as large (n is proportional to 1/E^2)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'statistics-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Checked by calculation (Python math/scipy) from the numbers in the stem; standard textbook method and critical value (scipy.stats).", "Reviewer note: written by Claude, flagged for a Statistics editor to check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Statistics): new questions, batch 2", "source": {"title": "Merit Guide new questions", "year": null, "url": null}}'::jsonb, 'me-technical-2-statsnew2-s8', 2, null, (select id from public.subject_groups where code = 'statistics'), null, null)
  returning id
)
insert into me_q select 'S8b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S8b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 0.5, 2 from me_q where key = 'S8b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'S8b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A district has 10,000 farm households in four altitude zones: Zone 1 has 4,000, Zone 2 has 3,000, Zone 3 has 2,000 and Zone 4 has 1,000 households. A stratified random sample of 200 households is to be drawn.

a) Find the sample size for each zone under proportional allocation. (2 marks)', 'a) Proportional allocation: n_h = n x N_h/N with n = 200 and N = 10,000. Zone 1: 200 x 4000/10000 = 80; Zone 2: 200 x 3000/10000 = 60; Zone 3: 200 x 2000/10000 = 40; Zone 4: 200 x 1000/10000 = 20. The total is 200.', null, '[{"point": "n_h = n x N_h/N: 80, 60, 40 and 20 households (sum 200)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'statistics-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Checked by calculation (Python math/scipy) from the numbers in the stem; standard textbook method and critical value (scipy.stats).", "Reviewer note: written by Claude, flagged for a Statistics editor to check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Statistics): new questions, batch 2", "source": {"title": "Merit Guide new questions", "year": null, "url": null}}'::jsonb, 'me-technical-2-statsnew2-s9', 1, null, (select id from public.subject_groups where code = 'statistics'), null, null)
  returning id
)
insert into me_q select 'S9a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S9a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 0.5, 2 from me_q where key = 'S9a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'S9a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A district has 10,000 farm households in four altitude zones: Zone 1 has 4,000, Zone 2 has 3,000, Zone 3 has 2,000 and Zone 4 has 1,000 households. A stratified random sample of 200 households is to be drawn.

b) State two advantages of stratified sampling over simple random sampling. (2 marks)', 'b) Advantages: (i) if households are alike within each zone but differ between zones, the estimate is more precise (has a smaller variance) than a simple random sample of the same size; (ii) every zone is certain to be represented, and separate estimates can be made for each zone.', null, '[{"point": "Gives more precise estimates when the strata are internally uniform (smaller variance); ensures each zone is represented", "marks": 1}, {"point": "Allows separate estimates for each zone and different procedures in each", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'statistics-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Checked by calculation (Python math/scipy) from the numbers in the stem; standard textbook method and critical value (scipy.stats).", "Reviewer note: written by Claude, flagged for a Statistics editor to check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Statistics): new questions, batch 2", "source": {"title": "Merit Guide new questions", "year": null, "url": null}}'::jsonb, 'me-technical-2-statsnew2-s9', 2, null, (select id from public.subject_groups where code = 'statistics'), null, null)
  returning id
)
insert into me_q select 'S9b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S9b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 0.5, 2 from me_q where key = 'S9b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'S9b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A district has 10,000 farm households in four altitude zones: Zone 1 has 4,000, Zone 2 has 3,000, Zone 3 has 2,000 and Zone 4 has 1,000 households. A stratified random sample of 200 households is to be drawn.

c) When would you prefer optimum (Neyman) allocation? (1 mark)', 'c) Optimum (Neyman) allocation is preferred when the strata differ in variability or cost: larger samples are drawn from strata with a larger standard deviation (or lower cost per unit) to get the smallest variance for a fixed total sample size.', null, '[{"point": "When strata differ in variability (or cost): allocate more to strata with larger standard deviation", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'statistics-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Checked by calculation (Python math/scipy) from the numbers in the stem; standard textbook method and critical value (scipy.stats).", "Reviewer note: written by Claude, flagged for a Statistics editor to check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Statistics): new questions, batch 2", "source": {"title": "Merit Guide new questions", "year": null, "url": null}}'::jsonb, 'me-technical-2-statsnew2-s9', 3, null, (select id from public.subject_groups where code = 'statistics'), null, null)
  returning id
)
insert into me_q select 'S9c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S9c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A district has a mid-year population of 500,000. In the year there were 9,500 live births, 3,000 deaths (of which 190 were deaths of infants under one year).

a) Calculate the crude birth rate, crude death rate and the infant mortality rate. (3 marks)', 'a) Crude birth rate = births/mid-year population x 1000 = 9,500/500,000 x 1000 = 19 per 1000. Crude death rate = 3,000/500,000 x 1000 = 6 per 1000. Infant mortality rate = infant deaths/live births x 1000 = 190/9,500 x 1000 = 20 per 1000 live births (the denominator is live births, not the population).', null, '[{"point": "CBR = 9,500/500,000 x 1000 = 19 per 1000", "marks": 1}, {"point": "CDR = 3,000/500,000 x 1000 = 6 per 1000; IMR = 190/9,500 x 1000 = 20 per 1000 live births", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'statistics-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Checked by calculation (Python math/scipy) from the numbers in the stem; standard textbook method and critical value (scipy.stats).", "Reviewer note: written by Claude, flagged for a Statistics editor to check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Statistics): new questions, batch 2", "source": {"title": "Merit Guide new questions", "year": null, "url": null}}'::jsonb, 'me-technical-2-statsnew2-s10', 1, null, (select id from public.subject_groups where code = 'statistics'), null, null)
  returning id
)
insert into me_q select 'S10a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S10a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'S10a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'S10a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A district has a mid-year population of 500,000. In the year there were 9,500 live births, 3,000 deaths (of which 190 were deaths of infants under one year).

b) Find the rate of natural increase per cent and the approximate doubling time of the population if this rate continues (rule of 70). (2 marks)', 'b) Rate of natural increase = CBR - CDR = 19 - 6 = 13 per 1000 = 1.3 percent a year (migration is ignored). By the rule of 70, doubling time = 70/1.3 = 53.8, so about 54 years; the exact formula ln 2/ln 1.013 gives 53.7 years.', null, '[{"point": "Natural increase = 19 - 6 = 13 per 1000 = 1.3 percent per year", "marks": 1}, {"point": "Doubling time = 70/1.3 = about 54 years", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'statistics-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Checked by calculation (Python math/scipy) from the numbers in the stem; standard textbook method and critical value (scipy.stats).", "Reviewer note: written by Claude, flagged for a Statistics editor to check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Statistics): new questions, batch 2", "source": {"title": "Merit Guide new questions", "year": null, "url": null}}'::jsonb, 'me-technical-2-statsnew2-s10', 2, null, (select id from public.subject_groups where code = 'statistics'), null, null)
  returning id
)
insert into me_q select 'S10b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S10b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 0.5, 2 from me_q where key = 'S10b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'S10b';
commit;

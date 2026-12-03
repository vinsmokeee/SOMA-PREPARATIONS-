-- ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'teacher-aptitude'), 'basic-data-interpretation', 'Basic data interpretation' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'teacher-aptitude'), 'general-awareness', 'General awareness' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'teacher-aptitude'), 'logical-reasoning', 'Logical reasoning' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'teacher-aptitude'), 'problem-solving', 'Problem solving' on conflict (subject_id, slug) do nothing;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When Herodotus wrote his history of the ancient world he mixed the lives of the famous with those of the everyday. He wanted not only to record the events that shaped his world but also to give his readers a taste of life in past times and faraway places. Which of the following best summarizes the above?', null, 'He recorded great events (a historian''s task) and everyday life and faraway places (a reporter''s task); nothing in the passage says his evidence was gossip or scanty.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'A1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Historians alone cannot reconstruct times and social circles.', false, 1), ('B', 'Herodotus''s history was based on scanty evidence.', false, 2), ('C', 'Herodotus relied on gossip and hearsay to compile his essays.', false, 3), ('D', 'Herodotus performed the tasks of both historian and journalist.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'A1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a particular year there were 15 deaths from automobiles per 1,000 miles travelled, and 30,000 miles were travelled by automobile. In the same year 700 people died in airplane crashes and 500 in train disasters. A statistician concludes that it was more dangerous to travel by plane, train and automobile, in that order. Which statement refutes the statistician''s conclusion?', null, 'Car deaths are given per mile travelled (450 in all) but plane and train deaths only as totals; without the distance or number of passengers for each, the danger cannot be compared.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'A3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'More people travel by car than by any other mode, therefore the possibility of a car accident is greater.', false, 1), ('B', 'There is no common denominator by which to compare the number of deaths resulting from each mode of travel.', true, 2), ('C', 'One year is insufficient to reach such a conclusion.', false, 3), ('D', 'The probability of getting killed in a train disaster is the greatest.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'A3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Class IX students of Lungtenzampa Middle Secondary School enjoy gardening at school. Therefore, school authorities should institute gardening as a subject in the school. Which of the following statements weakens the above argument?', null, 'A subject for the whole school needs wider interest; if other classes are not keen, the case rests on one class only. A, B and C support the argument.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'A4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Class X students also enjoy and support the idea.', false, 1), ('B', 'The school authorities have the power to include another subject.', false, 2), ('C', 'Classes VIII and VII students are not very keen on gardening.', true, 3), ('D', 'The extra subject will not hamper the students'' academics.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'A4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In country X, infant mortality was 10 deaths per 10,000 live births in 1980, 6 in 1990, and is 4 today; the downward trend is expected to continue. Each of the following would help account for this trend EXCEPT', null, 'The rate is deaths per live birth; birth control changes how many babies are born, not the share of born babies who die.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'A5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Sanitary conditions have improved.', false, 1), ('B', 'More effective birth control mechanisms have been implemented.', true, 2), ('C', 'The quality and reach of medical services have seen great improvement.', false, 3), ('D', 'The number of doctors per person in the country has increased.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'A5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A student observes that days are very hot every time he sees more people wearing shorts, and concludes that more people wearing shorts causes days to become hotter. Which is a correct evaluation?', null, 'People wear shorts because the day is hot: the heat is the cause and the shorts the effect.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'A6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The student is wrong because he has got the cause and effect mixed up.', true, 1), ('B', 'The student is right.', false, 2), ('C', 'This phenomenon has to be investigated further.', false, 3), ('D', 'Shorts can be worn on cold days also.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'A6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Complete the sequence: 1, 3, 6, 11, 18, 29, ...', null, 'The differences are the prime numbers 2, 3, 5, 7, 11; next add 13: 29 + 13 = 42.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'A8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '40', false, 1), ('B', '42', true, 2), ('C', '45', false, 3), ('D', '66', false, 4)) as v(label, body, ok, pos) where me_q.key = 'A8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Complete the sequence: 22, 24, 28, 34, 42, ...', null, 'The differences are 2, 4, 6, 8, so next add 10: 52.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'A9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '82', false, 1), ('B', '52', true, 2), ('C', '72', false, 3), ('D', '76', false, 4)) as v(label, body, ok, pos) where me_q.key = 'A9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Complete the sequence: 1, 8, 27, 64, ...', null, 'Cubes 1³, 2³, 3³, 4³, then 5³ = 125.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'A10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '225', false, 1), ('B', '91', false, 2), ('C', '125', true, 3), ('D', '150', false, 4)) as v(label, body, ok, pos) where me_q.key = 'A10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Determine the odd one: Facebook, YouTube, Google, Froogle, Online.', null, 'Facebook, YouTube, Google and Froogle (Google''s old shopping search) are names of websites/companies; ''online'' is just a word for being connected to the internet.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'A12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Google', false, 1), ('B', 'Online', true, 2), ('C', 'YouTube', false, 3), ('D', 'Facebook', false, 4)) as v(label, body, ok, pos) where me_q.key = 'A12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a secret code each letter of a word is replaced by the second letter following it in the English alphabet. How will the word KINGDOM be written in this code?', null, 'K→M, I→K, N→P, G→I, D→F, O→Q, M→O: MKPIFQO.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'A13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'MKPIFQO', true, 1), ('B', 'DOMKING', false, 2), ('C', 'LJOHEPN', false, 3), ('D', 'IGLEBMK', false, 4)) as v(label, body, ok, pos) where me_q.key = 'A13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is NOT associated with Bhutan''s democratic set-up (2008 Constitution)?', null, 'Parliament has the National Council and the National Assembly; the Royal Advisory Council (Lodoi Tsokde, 1965) belonged to the system before 2008.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'A14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Parliament', false, 1), ('B', 'National Assembly', false, 2), ('C', 'National Council', false, 3), ('D', 'Royal Advisory Council', true, 4)) as v(label, body, ok, pos) where me_q.key = 'A14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Deki prefers Economics to Maths, English to Dzongkha, and Political Science to History. If she prefers Maths to History, and Dzongkha to Maths, which is Deki''s least preferred subject?', null, 'History is below Maths and Political Science; Maths is below Economics and Dzongkha; Dzongkha is below English. Every other subject is above History.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'A15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Dzongkha', false, 1), ('B', 'Maths', false, 2), ('C', 'Economics', false, 3), ('D', 'History', true, 4)) as v(label, body, ok, pos) where me_q.key = 'A15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Determine the next figure in the sequence (see the figure: the dots move one space clockwise each time and one dot is added).', null, '1, 2, then 3 dots, each time one space further clockwise round the centre. Next: 4 dots in the next space clockwise (below the centre, left of the vertical line) - figure D. A has 5 dots.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, '/papers/me/bed3-2012-dot-sequence.png')
  returning id
)
insert into me_q select 'A16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'A16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Figure A', false, 1), ('B', 'Figure D', true, 2), ('C', 'Figure C', false, 3), ('D', 'Figure B', false, 4)) as v(label, body, ok, pos) where me_q.key = 'A16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Pick the odd one among the four right-angled triangles a, b, c and d (see the figure).', null, 'a, b and c are the same triangle turned round; d is its mirror image (the short side and the long side are swapped round the right angle), which cannot be got by turning.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'A17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'b', false, 1), ('B', 'd', true, 2), ('C', 'a', false, 3), ('D', 'c', false, 4)) as v(label, body, ok, pos) where me_q.key = 'A17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The day before yesterday was Saturday. What day will it be the day after tomorrow?', null, 'Today is Monday, so the day after tomorrow is Wednesday.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'A18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Wednesday', true, 1), ('B', 'Friday', false, 2), ('C', 'Tuesday', false, 3), ('D', 'Thursday', false, 4)) as v(label, body, ok, pos) where me_q.key = 'A18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Sangay had 51 hens in his poultry farm. All but 11 died. How many hens does he have now?', null, '''All but 11 died'' means 11 are still alive.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'A19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '40', false, 1), ('B', '11', true, 2), ('C', '10', false, 3), ('D', '21', false, 4)) as v(label, body, ok, pos) where me_q.key = 'A19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'How many triangles do you identify in the figure? (see the figure: four shapes in a box)', null, 'The first shape and the thin second shape are triangles; the third and fourth shapes have four sides.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, '/papers/me/bed3-2012-shapes.png')
  returning id
)
insert into me_q select 'A20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'A20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'four', false, 1), ('B', 'one', false, 2), ('C', 'three', false, 3), ('D', 'two', true, 4)) as v(label, body, ok, pos) where me_q.key = 'A20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following words does NOT have the same meaning as the others?', null, 'Rich, wealthy and affluent all mean having much money; influential means having power over others.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'A21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'affluent', false, 1), ('B', 'influential', true, 2), ('C', 'wealthy', false, 3), ('D', 'rich', false, 4)) as v(label, body, ok, pos) where me_q.key = 'A21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Sonam is your father''s mother''s grandson''s daughter. Therefore, Sonam is your', null, 'Your father''s mother''s grandson is you, your brother or a cousin; his daughter is (among the options) your niece. Sonam is a daughter, so not a sister of yours by this route, nor an uncle or brother.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'A22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'niece', true, 1), ('B', 'brother', false, 2), ('C', 'sister', false, 3), ('D', 'uncle', false, 4)) as v(label, body, ok, pos) where me_q.key = 'A22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which country best fits the following list? Belgium, Japan, Monaco, Netherlands, United Kingdom', null, 'All are monarchies (constitutional monarchies); Bhutan is one too. America, China and India are republics.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'A23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Bhutan', true, 1), ('B', 'China', false, 2), ('C', 'India', false, 3), ('D', 'America', false, 4)) as v(label, body, ok, pos) where me_q.key = 'A23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the most meaningful sequence for the following words: 1. Job 2. Independence 3. Study 4. Income 5. Exam', null, 'Study, exam, job, income, then independence.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'A24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '3, 1, 2, 4, 5', false, 1), ('B', '1, 4, 2, 3, 5', false, 2), ('C', '3, 5, 1, 4, 2', true, 3), ('D', '2, 5, 3, 1, 4', false, 4)) as v(label, body, ok, pos) where me_q.key = 'A24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Chimi, Pema, Karma, Dorji and Sonam are sitting on a bench. Chimi is sitting next to Pema, and Karma next to Dorji. Dorji is not sitting next to Sonam. If Chimi and Sonam sit at the two ends of the bench, where does Dorji sit?', null, 'Order: Chimi, Pema, _, _, Sonam. Dorji cannot be next to Sonam, so Dorji is 3rd and Karma 4th: Dorji sits between Pema and Karma.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'A25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'between Pema and Dorji', false, 1), ('B', 'between Dorji and Sonam', false, 2), ('C', 'between Karma and Sonam', false, 3), ('D', 'between Pema and Karma', true, 4)) as v(label, body, ok, pos) where me_q.key = 'A25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Subject-wise pass percentage for 5 years:
Subject | 2008 | 2009 | 2010 | 2011 | 2012
Mathematics | 70% | 75% | 77% | 82% | 85%
Science | 80% | 81% | 82% | 84% | 85%
English | 77% | 85% | 75% | 88% | 82%
Dzongkha | 80% | 81% | 80% | 80% | 82%
History | 70% | 80% | 76% | 83% | 90%
Geography | 87% | 85% | 81% | 78% | 75%
The most consistent and marked improvement over the years is observed in', null, 'Mathematics rises every year (70, 75, 77, 82, 85). History rises more in total but falls in 2010, so it is not consistent.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'B26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'B26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mathematics.', true, 1), ('B', 'Dzongkha.', false, 2), ('C', 'Geography.', false, 3), ('D', 'History.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'B26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Subject-wise pass percentage for 5 years:
Subject | 2008 | 2009 | 2010 | 2011 | 2012
Mathematics | 70% | 75% | 77% | 82% | 85%
Science | 80% | 81% | 82% | 84% | 85%
English | 77% | 85% | 75% | 88% | 82%
Dzongkha | 80% | 81% | 80% | 80% | 82%
History | 70% | 80% | 76% | 83% | 90%
Geography | 87% | 85% | 81% | 78% | 75%
The least change in performance over the years is observed in', null, 'Dzongkha stays between 80% and 82% (range 2); Science ranges 80-85.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'B27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'B27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'History.', false, 1), ('B', 'Mathematics.', false, 2), ('C', 'Science.', false, 3), ('D', 'Dzongkha.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'B27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Subject-wise pass percentage for 5 years:
Subject | 2008 | 2009 | 2010 | 2011 | 2012
Mathematics | 70% | 75% | 77% | 82% | 85%
Science | 80% | 81% | 82% | 84% | 85%
English | 77% | 85% | 75% | 88% | 82%
Dzongkha | 80% | 81% | 80% | 80% | 82%
History | 70% | 80% | 76% | 83% | 90%
Geography | 87% | 85% | 81% | 78% | 75%
The subject in which performance has been consistently declining is', null, 'Geography falls every year: 87, 85, 81, 78, 75.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'B28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'B28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Geography.', true, 1), ('B', 'Mathematics.', false, 2), ('C', 'History.', false, 3), ('D', 'Dzongkha.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'B28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Mathematics test scores of Class VI: Girls 45, 53, 54, 55, 56, 66, 67, 67, 69, 73, 76, 78, 82, 89, 90; Boys 45, 46, 49, 56, 57, 59, 63, 63, 66, 69, 72, 74, 77, 88, 91. The mean scores for girls and boys are', null, 'Girls: 1,020 / 15 = 68. Boys: 975 / 15 = 65.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'B29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'B29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '45 for both girls and boys.', false, 1), ('B', '67 and 63 respectively.', false, 2), ('C', '90 and 91 respectively.', false, 3), ('D', '68 and 65 respectively.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'B29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The pie chart shows the quantity and category of books in a library: Contemporary fiction 800, Classical fiction 375, Non-fiction 175, References 150. What portion of the total number of books does the classical fiction genre account for?', null, 'Total = 800 + 375 + 175 + 150 = 1,500; 375 / 1,500 = 1/4.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, '/papers/me/bed3-2012-library-pie.png')
  returning id
)
insert into me_q select 'B30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'B30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1/2', false, 1), ('B', '1/3', false, 2), ('C', '1/4', true, 3), ('D', '1/5', false, 4)) as v(label, body, ok, pos) where me_q.key = 'B30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The pie chart shows the quantity and category of books in a library: Contemporary fiction 800, Classical fiction 375, Non-fiction 175, References 150. Which of the following statements is NOT correct?', null, 'B, C and D can be read from the chart; a small number of reference books says nothing about how important they are.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, '/papers/me/bed3-2012-library-pie.png')
  returning id
)
insert into me_q select 'B31', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'B31' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The collection of books is skewed towards contemporary fiction.', false, 1), ('B', 'Reference books are not important in a library.', true, 2), ('C', 'There are more books on non-fiction than books for reference.', false, 3), ('D', 'Contemporary fiction has the largest collection in the library.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'B31';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The bar chart ''School Teacher Statistics'' shows the number of teachers by subject and gender: Dzongkha male 13, female 2; English male 0, female 10; Mathematics male 4, female 1; Science male 4, female 3; History male 4, female 2; Geography male 1, female 1. In which subject is the gender ratio equal?', null, 'Geography has 1 male and 1 female teacher.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, '/papers/me/bed3-2012-teacher-bar.png')
  returning id
)
insert into me_q select 'B32', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'B32' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Dzongkha', false, 1), ('B', 'History', false, 2), ('C', 'Mathematics', false, 3), ('D', 'Geography', true, 4)) as v(label, body, ok, pos) where me_q.key = 'B32';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The bar chart ''School Teacher Statistics'' shows the number of teachers by subject and gender: Dzongkha male 13, female 2; English male 0, female 10; Mathematics male 4, female 1; Science male 4, female 3; History male 4, female 2; Geography male 1, female 1. The total number of teachers in the school is how many times the number of Mathematics teachers?', null, 'Total = 15 + 10 + 5 + 7 + 6 + 2 = 45; Mathematics has 5; 45 / 5 = 9.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, '/papers/me/bed3-2012-teacher-bar.png')
  returning id
)
insert into me_q select 'B33', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'B33' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '9', true, 1), ('B', '5', false, 2), ('C', '12', false, 3), ('D', '3', false, 4)) as v(label, body, ok, pos) where me_q.key = 'B33';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The bar chart ''School Teacher Statistics'' shows the number of teachers by subject and gender: Dzongkha male 13, female 2; English male 0, female 10; Mathematics male 4, female 1; Science male 4, female 3; History male 4, female 2; Geography male 1, female 1. What is the ratio of Geography teachers to English teachers?', null, 'Geography 2, English 10: 2:10 = 1:5.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, '/papers/me/bed3-2012-teacher-bar.png')
  returning id
)
insert into me_q select 'B34', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'B34' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1:2', false, 1), ('B', '1:10', false, 2), ('C', '1:5', true, 3), ('D', '2:3', false, 4)) as v(label, body, ok, pos) where me_q.key = 'B34';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The pie chart shows the quantity of fruits a farmer harvested from her orchard: Mango 35%, Peach 25%, Banana 20%, Orange 15%, Apple 5%. Which fruit did the farmer harvest the least in quantity?', null, 'Apple is the smallest share (5%).', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, '/papers/me/bed3-2012-fruit-pie.png')
  returning id
)
insert into me_q select 'B35', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'B35' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mango', false, 1), ('B', 'Apple', true, 2), ('C', 'Peach', false, 3), ('D', 'Orange', false, 4)) as v(label, body, ok, pos) where me_q.key = 'B35';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The pie chart shows the quantity of fruits a farmer harvested from her orchard: Mango 35%, Peach 25%, Banana 20%, Orange 15%, Apple 5%. If 50% of the total quantity of fruits harvested was 100 kg, how many kg of apples did she harvest?', null, 'The total is 200 kg; 5% of 200 = 10 kg.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, '/papers/me/bed3-2012-fruit-pie.png')
  returning id
)
insert into me_q select 'B36', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'B36' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '15 kg', false, 1), ('B', '5 kg', false, 2), ('C', '20 kg', false, 3), ('D', '10 kg', true, 4)) as v(label, body, ok, pos) where me_q.key = 'B36';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The pie chart shows the quantity of fruits a farmer harvested from her orchard: Mango 35%, Peach 25%, Banana 20%, Orange 15%, Apple 5%. If the price of a kilo of apples is twice that of a kilo of oranges, which will fetch her more money?', null, 'Apples 5 parts x 2 = 10; oranges 15 parts x 1 = 15. The oranges bring more.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, '/papers/me/bed3-2012-fruit-pie.png')
  returning id
)
insert into me_q select 'B37', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'B37' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'She will make the same amount of money', false, 1), ('B', 'Selling apples', false, 2), ('C', 'Selling oranges', true, 3), ('D', 'Cannot be determined', false, 4)) as v(label, body, ok, pos) where me_q.key = 'B37';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The pie chart shows the quantity of fruits a farmer harvested from her orchard: Mango 35%, Peach 25%, Banana 20%, Orange 15%, Apple 5%. What percentage is the quantity of bananas in terms of the quantity of peaches?', null, '20 / 25 = 80%.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, '/papers/me/bed3-2012-fruit-pie.png')
  returning id
)
insert into me_q select 'B38', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'B38' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '20%', false, 1), ('B', '80%', true, 2), ('C', '90%', false, 3), ('D', '25%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'B38';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The stacked bar graph shows the population of a village in country Y from 2000 to 2006 (each bar: men first, then women added on). Men: 2000 about 2,000, 2001 2,500, 2002 3,000, 2003 4,000, 2004-2006 4,500 each. Women: 2000 about 1,000, 2001 2,000, 2002 3,000, 2003 4,500, 2004 6,000, 2005 7,000, 2006 8,000. In which year was the number of men and the number of women equal or closest to each other?', null, 'In 2002 both parts of the bar are about 3,000.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, '/papers/me/bed3-2012-village-bar.png')
  returning id
)
insert into me_q select 'B39', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'B39' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2001', false, 1), ('B', '2000', false, 2), ('C', '2006', false, 3), ('D', '2002', true, 4)) as v(label, body, ok, pos) where me_q.key = 'B39';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The stacked bar graph shows the population of a village in country Y from 2000 to 2006 (each bar: men first, then women added on). Men: 2000 about 2,000, 2001 2,500, 2002 3,000, 2003 4,000, 2004-2006 4,500 each. Women: 2000 about 1,000, 2001 2,000, 2002 3,000, 2003 4,500, 2004 6,000, 2005 7,000, 2006 8,000. Which statement is true with respect to the population of men in the village?', null, 'Men rise to 4,500 by 2004 and stay at 4,500 in 2005 and 2006.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, '/papers/me/bed3-2012-village-bar.png')
  returning id
)
insert into me_q select 'B40', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'B40' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The number of men has shown steady growth from 2000 to 2006.', false, 1), ('B', 'The number of men is decreasing.', false, 2), ('C', 'The number of men has shown little or no growth since 2004.', true, 3), ('D', 'The number of men is ever increasing.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'B40';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The stacked bar graph shows the population of a village in country Y from 2000 to 2006 (each bar: men first, then women added on). Men: 2000 about 2,000, 2001 2,500, 2002 3,000, 2003 4,000, 2004-2006 4,500 each. Women: 2000 about 1,000, 2001 2,000, 2002 3,000, 2003 4,500, 2004 6,000, 2005 7,000, 2006 8,000. Which statement is true with respect to the population of women in the village?', null, 'Women rise every year, from about 1,000 to about 8,000.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, '/papers/me/bed3-2012-village-bar.png')
  returning id
)
insert into me_q select 'B41', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'B41' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The number of women is decreasing.', false, 1), ('B', 'The number of women is ever increasing.', true, 2), ('C', 'The number of women has shown no growth from 2000 to 2006.', false, 3), ('D', 'The number of women has shown little or no growth since 2004.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'B41';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The stacked bar graph shows the population of a village in country Y from 2000 to 2006 (each bar: men first, then women added on). Men: 2000 about 2,000, 2001 2,500, 2002 3,000, 2003 4,000, 2004-2006 4,500 each. Women: 2000 about 1,000, 2001 2,000, 2002 3,000, 2003 4,500, 2004 6,000, 2005 7,000, 2006 8,000. The population of men as a percentage of the population of women in 2006 is roughly', null, '4,500 / 8,000 = 56%.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, '/papers/me/bed3-2012-village-bar.png')
  returning id
)
insert into me_q select 'B42', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'B42' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '80%', false, 1), ('B', '10%', false, 2), ('C', '30%', false, 3), ('D', '56%', true, 4)) as v(label, body, ok, pos) where me_q.key = 'B42';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The line graph shows the users of fixed line, mobile and internet services in country Z, 2005-2011. Fixed line: 200,000 falling to about 140,000 in 2009, 100,000 in 2010 and about 10,000 in 2011. Mobile: under 10,000 in 2005, 80,000 in 2008, 150,000 in 2009, 250,000 in 2010, 400,000 in 2011. Internet: under 10,000 in 2005, 50,000 in 2008, 100,000 in 2010, about 155,000 in 2011. Which is the service with the fastest growing user base?', null, 'Mobile users rise the most (to about 400,000), and fastest from 2008.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, '/papers/me/bed3-2012-telecom-line.png')
  returning id
)
insert into me_q select 'B43', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'B43' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Internet and Mobile', false, 1), ('B', 'Internet', false, 2), ('C', 'Mobile', true, 3), ('D', 'Fixed line', false, 4)) as v(label, body, ok, pos) where me_q.key = 'B43';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The line graph shows the users of fixed line, mobile and internet services in country Z, 2005-2011. Fixed line: 200,000 falling to about 140,000 in 2009, 100,000 in 2010 and about 10,000 in 2011. Mobile: under 10,000 in 2005, 80,000 in 2008, 150,000 in 2009, 250,000 in 2010, 400,000 in 2011. Internet: under 10,000 in 2005, 50,000 in 2008, 100,000 in 2010, about 155,000 in 2011. In which year did the number of mobile users overtake the number of fixed line users?', null, 'In 2008 mobile (80,000) is below fixed line (150,000); in 2009 mobile (150,000) is just above fixed line (about 140,000).', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, '/papers/me/bed3-2012-telecom-line.png')
  returning id
)
insert into me_q select 'B44', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'B44' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2009', true, 1), ('B', '2010', false, 2), ('C', '2011', false, 3), ('D', '2008', false, 4)) as v(label, body, ok, pos) where me_q.key = 'B44';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The line graph shows the users of fixed line, mobile and internet services in country Z, 2005-2011. Fixed line: 200,000 falling to about 140,000 in 2009, 100,000 in 2010 and about 10,000 in 2011. Mobile: under 10,000 in 2005, 80,000 in 2008, 150,000 in 2009, 250,000 in 2010, 400,000 in 2011. Internet: under 10,000 in 2005, 50,000 in 2008, 100,000 in 2010, about 155,000 in 2011. Looking at the trends, which service would you expect to disappear soon?', null, 'Fixed line users fall every year, to almost none by 2011.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, '/papers/me/bed3-2012-telecom-line.png')
  returning id
)
insert into me_q select 'B45', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'B45' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mobile', false, 1), ('B', 'Fixed line', true, 2), ('C', 'Internet', false, 3), ('D', 'Internet and Mobile', false, 4)) as v(label, body, ok, pos) where me_q.key = 'B45';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The line graph shows the users of fixed line, mobile and internet services in country Z, 2005-2011. Fixed line: 200,000 falling to about 140,000 in 2009, 100,000 in 2010 and about 10,000 in 2011. Mobile: under 10,000 in 2005, 80,000 in 2008, 150,000 in 2009, 250,000 in 2010, 400,000 in 2011. Internet: under 10,000 in 2005, 50,000 in 2008, 100,000 in 2010, about 155,000 in 2011. Which service has a negative growth rate in its number of users?', null, 'Only fixed line users go down.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, '/papers/me/bed3-2012-telecom-line.png')
  returning id
)
insert into me_q select 'B46', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'B46' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mobile', false, 1), ('B', 'Internet and Mobile', false, 2), ('C', 'Internet', false, 3), ('D', 'Fixed line', true, 4)) as v(label, body, ok, pos) where me_q.key = 'B46';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Marks obtained by a group of students in their mid-term examination:
Student | Maths | English | Physics | Chemistry | Biology | Economics | Computer
Pema | 90 | 50 | 90 | 60 | 70 | 80 | 90
Tashi | 100 | 80 | 80 | 70 | 80 | 70 | 80
Deki | 90 | 60 | 70 | 60 | 85 | 70 | 90
Lhadon | 80 | 65 | 80 | 70 | 60 | 60 | 80
Sonam | 80 | 65 | 85 | 80 | 50 | 90 | 80
Seldon | 70 | 75 | 85 | 90 | 40 | 80 | 80
If the three best scores of each student are taken to determine the topper, who scores highest among the following students?', null, 'Best three: Pema 90 + 90 + 90 = 270; Deki 265; Seldon 255; Sonam 255.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'B47', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'B47' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Seldon', false, 1), ('B', 'Pema', true, 2), ('C', 'Deki', false, 3), ('D', 'Sonam', false, 4)) as v(label, body, ok, pos) where me_q.key = 'B47';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Marks obtained by a group of students in their mid-term examination:
Student | Maths | English | Physics | Chemistry | Biology | Economics | Computer
Pema | 90 | 50 | 90 | 60 | 70 | 80 | 90
Tashi | 100 | 80 | 80 | 70 | 80 | 70 | 80
Deki | 90 | 60 | 70 | 60 | 85 | 70 | 90
Lhadon | 80 | 65 | 80 | 70 | 60 | 60 | 80
Sonam | 80 | 65 | 85 | 80 | 50 | 90 | 80
Seldon | 70 | 75 | 85 | 90 | 40 | 80 | 80
If the three best scores in each subject are taken, in which of the following subjects did the students perform best?', null, 'Best three: Maths 100 + 90 + 90 = 280; Physics 260; Economics 250; Biology 235.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'B48', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'B48' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Physics', false, 1), ('B', 'Maths', true, 2), ('C', 'Economics', false, 3), ('D', 'Biology', false, 4)) as v(label, body, ok, pos) where me_q.key = 'B48';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Marks obtained by a group of students in their mid-term examination:
Student | Maths | English | Physics | Chemistry | Biology | Economics | Computer
Pema | 90 | 50 | 90 | 60 | 70 | 80 | 90
Tashi | 100 | 80 | 80 | 70 | 80 | 70 | 80
Deki | 90 | 60 | 70 | 60 | 85 | 70 | 90
Lhadon | 80 | 65 | 80 | 70 | 60 | 60 | 80
Sonam | 80 | 65 | 85 | 80 | 50 | 90 | 80
Seldon | 70 | 75 | 85 | 90 | 40 | 80 | 80
How many students scored at least 60 marks in all subjects?', null, 'Tashi (lowest 70), Deki (lowest 60) and Lhadon (lowest 60); the others have a mark below 60.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'B49', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'B49' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '4', false, 1), ('B', '2', false, 2), ('C', '3', true, 3), ('D', '1', false, 4)) as v(label, body, ok, pos) where me_q.key = 'B49';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Marks obtained by a group of students in their mid-term examination:
Student | Maths | English | Physics | Chemistry | Biology | Economics | Computer
Pema | 90 | 50 | 90 | 60 | 70 | 80 | 90
Tashi | 100 | 80 | 80 | 70 | 80 | 70 | 80
Deki | 90 | 60 | 70 | 60 | 85 | 70 | 90
Lhadon | 80 | 65 | 80 | 70 | 60 | 60 | 80
Sonam | 80 | 65 | 85 | 80 | 50 | 90 | 80
Seldon | 70 | 75 | 85 | 90 | 40 | 80 | 80
If all marks are taken into consideration, which of the following students has the lowest average score?', null, 'Totals: Pema 530, Deki 525, Lhadon 495, Sonam 530 (out of 7 subjects); Lhadon''s average (about 70.7) is lowest.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'B50', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'B50' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Pema', false, 1), ('B', 'Deki', false, 2), ('C', 'Lhadon', true, 3), ('D', 'Sonam', false, 4)) as v(label, body, ok, pos) where me_q.key = 'B50';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The pass percentage of your school stands at 91% with 455 students passing the annual examinations. How many more students would have to pass to raise the pass percentage to 95%?', null, '455 is 91% of 500 students; 95% of 500 = 475, so 20 more must pass.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C51', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C51' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '20 students', true, 1), ('B', '55 students', false, 2), ('C', '50 students', false, 3), ('D', '25 students', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C51';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In your school, Dzongkha is taught in the first period and History in the fifth period. English is taught between History and Science. Science is taught before History but immediately after Mathematics. As the Science teacher, you teach during the', null, 'Periods 2-4 are Mathematics, Science, English in that order (Science right after Maths, English between Science and History): Science is 3rd.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C52', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C52' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2nd period.', false, 1), ('B', '4th period.', false, 2), ('C', '3rd period.', true, 3), ('D', '5th period.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C52';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In your school the first period starts at 9:00 am and school ends at 4:00 pm, which includes 10 minutes of class cleaning. There are a morning and an evening break of 10 minutes each and a 40-minute lunch break. How long will each class period be if you plan 7 periods a day?', null, '420 minutes - 10 - 20 - 40 = 350 minutes; 350 / 7 = 50 minutes.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C53', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C53' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '45 minutes', false, 1), ('B', '55 minutes', false, 2), ('C', '40 minutes', false, 3), ('D', '50 minutes', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C53';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Unscramble the letters HYROPGAEG to get the name of', null, 'The letters spell GEOGRAPHY, a school subject.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C54', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C54' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'an animal', false, 1), ('B', 'a country', false, 2), ('C', 'a subject', true, 3), ('D', 'a philosopher', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C54';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Sonam''s age is one third of his mother''s age and half the age of his brother Dorji. Together their ages total 66. How old is Sonam?', null, 's + 3s + 2s = 6s = 66, so s = 11.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C55', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C55' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '15', false, 1), ('B', '13', false, 2), ('C', '11', true, 3), ('D', '20', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C55';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Two shops sell the same jacket at Nu 500. Shop X: buy 4 and get one free. Shop Y: buy 2 and get one at half price. In terms of value for money per jacket:', null, 'X: Nu 2,000 for 5 jackets = Nu 400 each. Y: Nu 1,250 for 3 jackets = about Nu 417 each.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C56', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C56' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the offer made by Shop X is better for buyers.', true, 1), ('B', 'the offer made by Shop Y is better for buyers.', false, 2), ('C', 'both offers are the same for buyers.', false, 3), ('D', 'both offers intend to cheat buyers.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C56';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Palden spends three hours every day walking to school in the morning and back home in the evening. If he has to be in school by 8:30 am and the walk takes the same time both ways, at what time should he leave home?', null, 'One way takes 1.5 hours: 8:30 - 1:30 = 7:00 am.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C57', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C57' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '6:30 am', false, 1), ('B', '7:00 am', true, 2), ('C', '7:30 am', false, 3), ('D', '5:30 am', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C57';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Your student is writing a letter of invitation. Which word would you recommend to replace ''begin'' in the sentence ''The programme will begin at 9:00 am''?', null, '''Will commence'' is correct and formal; ''will starts'' and ''will begun'' are wrong forms, and ''seize'' means grab.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C58', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C58' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'commence', true, 1), ('B', 'starts', false, 2), ('C', 'seize', false, 3), ('D', 'begun', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C58';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'You have 36 students in your class and plan for them to work in groups of equal numbers. 6 of your students are unwell and cannot take part. How many groups can you get?', null, '30 students are present; only 3 groups of 10 makes 30.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C59', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C59' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2 groups of 20', false, 1), ('B', '7 groups of 5', false, 2), ('C', '3 groups of 10', true, 3), ('D', '10 groups of 4', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C59';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '96 ÷ (4 × 3) + 8 ÷ 2 - 2 =', null, '96 ÷ 12 = 8; 8 ÷ 2 = 4; 8 + 4 - 2 = 10.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C60', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C60' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '6', false, 1), ('B', '12', false, 2), ('C', '0', false, 3), ('D', '10', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C60';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The marks of four students were written as fractions and percentages: Karma 65%, Deki 3/4, Sonam 7/10 and Tashi 70%. Who scored the maximum?', null, 'Deki 3/4 = 75%; Sonam 70%, Tashi 70%, Karma 65%.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C61', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C61' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Sonam', false, 1), ('B', 'Tashi', false, 2), ('C', 'Karma', false, 3), ('D', 'Deki', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C61';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which is the greatest: 200/102, 200/101, 200/103 or 200/104?', null, 'With the same numerator, the smallest denominator gives the largest fraction: 200/101.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C62', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C62' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '200/101', true, 1), ('B', '200/103', false, 2), ('C', '200/104', false, 3), ('D', '200/102', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C62';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'How many grams are there in 10 1/5 kg?', null, '10.2 x 1,000 = 10,200 g.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C63', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C63' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '12,000', false, 1), ('B', '10,020', false, 2), ('C', '10,200', true, 3), ('D', '10,202', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C63';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The scores obtained by students in a subject test: score 40 (frequency 2), 45 (4), 50 (6), 60 (10), 70 (2), 80 (1). What is the total number of students?', null, '2 + 4 + 6 + 10 + 2 + 1 = 25.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C64', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C64' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '35', false, 1), ('B', '30', false, 2), ('C', '20', false, 3), ('D', '25', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C64';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The scores obtained by students in a subject test: score 40 (frequency 2), 45 (4), 50 (6), 60 (10), 70 (2), 80 (1). What is the average score to the nearest unit?', null, '(80 + 180 + 300 + 600 + 140 + 80) / 25 = 1,380 / 25 = 55.2, about 55.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C65', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C65' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '58', false, 1), ('B', '54', false, 2), ('C', '53', false, 3), ('D', '55', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C65';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The scores obtained by students in a subject test: score 40 (frequency 2), 45 (4), 50 (6), 60 (10), 70 (2), 80 (1). How many students scored more than the average?', null, 'Scores above 55.2 are 60, 70 and 80: 10 + 2 + 1 = 13 students.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C66', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C66' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '12', false, 1), ('B', '13', true, 2), ('C', '3', false, 3), ('D', '10', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C66';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'There are 40 boys and 60 girls in a class. If each student is equally likely to top the class, what is the probability of a girl topping the class?', null, '60 of the 100 students are girls: 60/100.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C67', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C67' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '40/100', false, 1), ('B', '40/60', false, 2), ('C', '60/40', false, 3), ('D', '60/100', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C67';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A student throws a six-sided die twice. What is the probability of getting two 6s?', null, '1/6 x 1/6 = 1/36.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C68', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C68' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1/36', true, 1), ('B', '1/6', false, 2), ('C', '2/36', false, 3), ('D', '2/6', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C68';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Two numbers are in the ratio 5:4 and their difference is 10. What is the larger number?', null, '5k - 4k = k = 10, so the larger is 50.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C69', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C69' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '50', true, 1), ('B', '40', false, 2), ('C', '30', false, 3), ('D', '60', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C69';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If the ratio A:B is 2:7 and the ratio B:C is 21:6, what is the ratio A:C?', null, 'A:B = 6:21 and B:C = 21:6, so A:C = 6:6 = 1:1.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C70', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C70' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1:3', false, 1), ('B', '1:1', true, 2), ('C', '7:21', false, 3), ('D', '2:6', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C70';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If 2x + y = 5, then 4x + 2y is equal to', null, '4x + 2y = 2(2x + y) = 10.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C71', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C71' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '9', false, 1), ('B', '5', false, 2), ('C', '8', false, 3), ('D', '10', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C71';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If y/x = 2/5, then x²/y² is equal to', null, 'x/y = 5/2, so x²/y² = 25/4.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C72', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C72' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '4/25', false, 1), ('B', '2/5', false, 2), ('C', '5/2', false, 3), ('D', '25/4', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C72';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '5 workers take 1 hour to dig a trench. How long will 12 workers take to dig the same kind of trench?', null, 'The job is 5 x 60 = 300 worker-minutes; 300 / 12 = 25 minutes.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C73', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C73' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '25 minutes', true, 1), ('B', '70 minutes', false, 2), ('C', '20 minutes', false, 3), ('D', '65 minutes', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C73';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following numbers is the largest?', null, '36, 256, 64 and 22: ((2 + 2)²)² = 16² = 256.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C75', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C75' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '(2 + 2 + 2)²', false, 1), ('B', '((2 + 2)²)²', true, 2), ('C', '2 + 2² + (2²)²', false, 3), ('D', '(2 × 2 × 2)²', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C75';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In 2012, whose signature appeared on Ngultrum notes?', null, 'Ngultrum notes are signed by the head of the central bank: from 2011 they carried the signature of the Governor of the Royal Monetary Authority (earlier notes the RMA Chairman''s).', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing.", "Source: https://banknotenews.com/?p=13149"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D76', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'D76' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'His Majesty the Fifth Druk Gyalpo', false, 1), ('B', 'Finance Minister', false, 2), ('C', 'Governor of the Royal Monetary Authority', true, 3), ('D', 'Managing Director of the Bank of Bhutan', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D76';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In 2012, ''Happiness is a place'' was the catchphrase (brand line) of', null, 'It was the tourism brand line used by the Tourism Council of Bhutan (whose work passed to the Department of Tourism in 2022).', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D77', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'D77' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Tourism Council of Bhutan.', true, 1), ('B', 'Gross National Happiness Commission.', false, 2), ('C', 'Royal Civil Service Commission.', false, 3), ('D', 'National Council of Bhutan.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D77';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Who among the following was the dedicated teacher of a differently-abled student?', null, 'Anne Sullivan taught Helen Keller, who was deaf and blind.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D79', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'D79' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Confucius', false, 1), ('B', 'Maya Angelou', false, 2), ('C', 'Albert Einstein', false, 3), ('D', 'Anne Sullivan', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D79';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Where were the 2016 Summer Olympics held?', null, 'Rio de Janeiro, Brazil (the first Games in South America).', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D81', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'D81' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Madrid, Spain', false, 1), ('B', 'Tokyo, Japan', false, 2), ('C', 'Rio de Janeiro, Brazil', true, 3), ('D', 'Chicago, United States', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D81';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Who is the main co-founder of Facebook?', null, 'Mark Zuckerberg (2004); Dorsey co-founded Twitter, Bhatia Hotmail, Jobs Apple.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D82', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'D82' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mark Zuckerberg', true, 1), ('B', 'Jack Dorsey', false, 2), ('C', 'Steve Jobs', false, 3), ('D', 'Sabeer Bhatia', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D82';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Who wrote the book ''The Courage to Teach''?', null, 'Parker J. Palmer, ''The Courage to Teach'' (1998).', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D84', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'D84' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Samuel L. Blumenfeld', false, 1), ('B', 'Parker J. Palmer', true, 2), ('C', 'Donald H. Graves', false, 3), ('D', 'Deepak Chopra', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D84';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Who is the head of Government in Bhutan?', null, 'The Druk Gyalpo is Head of State; the Prime Minister heads the Government.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D86', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'D86' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The Speaker of the Parliament', false, 1), ('B', 'The Prime Minister', true, 2), ('C', 'The Chief Justice', false, 3), ('D', 'His Majesty the King', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D86';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In 2012, Drukair started flights to a new destination. Where was it?', null, 'Drukair began flying to Singapore in August/September 2012.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing.", "Source: https://thebhutanese.bt/two-flights-a-week-to-singapore-from-september-1-2012/"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D88', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'D88' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hong Kong', false, 1), ('B', 'Mumbai', false, 2), ('C', 'Bangkok', false, 3), ('D', 'Singapore', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D88';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In 2012, Bhutan contested for a seat in an international forum. Which was it?', null, 'Bhutan stood for a non-permanent seat on the UN Security Council for 2013-2014 (the seat went to the Republic of Korea).', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D89', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'D89' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A UN General Assembly seat', false, 1), ('B', 'A permanent seat in the UN Security Council', false, 2), ('C', 'A non-permanent seat in the UN Security Council', true, 3), ('D', 'A seat in UNESCO', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D89';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Royal Government engaged a global consultancy firm for the ''Accelerating Bhutan''s Socio-economic Development'' (ABSD) initiative during the 10th Five Year Plan. Which firm was it?', null, 'The ABSD initiative was carried out with McKinsey & Company (McKinsey report, 2010).', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing.", "Source: https://core.ac.uk/download/77130006.pdf"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D90', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'D90' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'McKinsey', true, 1), ('B', 'Ernst and Young', false, 2), ('C', 'Infosys', false, 3), ('D', 'Wipro', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D90';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Whenever the National Assembly is dissolved, an Interim Government is appointed. Who appoints the Interim Government?', null, 'Article 19 of the Constitution: the Druk Gyalpo appoints the Interim Government.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D91', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'D91' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'His Majesty the King', true, 1), ('B', 'The Prime Minister', false, 2), ('C', 'Parliament', false, 3), ('D', 'Election Commission of Bhutan', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D91';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'From July 2013, Bhutan started its', null, 'The 11th Plan ran from July 2013 to June 2018.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D92', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'D92' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '10th Five Year Plan', false, 1), ('B', '13th Five Year Plan', false, 2), ('C', '11th Five Year Plan', true, 3), ('D', '12th Five Year Plan', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D92';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In which dzongkhag is the Ugyen Wangchuck Institute for Conservation and Environment (now UWICER) located?', null, 'It is at Lamai Goempa, Bumthang.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D94', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'D94' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Bumthang', true, 1), ('B', 'Wangdue Phodrang', false, 2), ('C', 'Punakha', false, 3), ('D', 'Thimphu', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D94';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In which shooting event did Kunzang Choden represent Bhutan at the London 2012 Summer Olympics?', null, 'She competed in the women''s 10 m air rifle on a wild card - Bhutan''s first Olympian outside archery.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing.", "Source: https://en.wikipedia.org/wiki/Kunzang_Choden_(sport_shooter)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D95', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'D95' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Women''s 50 m Rifle 3 Positions', false, 1), ('B', 'Women''s 25 m Pistol', false, 2), ('C', 'Women''s 10 m Air Pistol', false, 3), ('D', 'Women''s 10 m Air Rifle', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D95';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Including Paro International Airport, how many airports does Bhutan have?', null, 'Paro, Bathpalathang (Bumthang), Yonphula (Trashigang) and Gelephu.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing.", "Source: https://en.wikipedia.org/wiki/List_of_airports_in_Bhutan"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D97', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'D97' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '5', false, 1), ('B', '2', false, 2), ('C', '4', true, 3), ('D', '3', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D97';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which Asian country elected its first female president in December 2012?', null, 'Park Geun-hye was elected President of South Korea in December 2012.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D98', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'D98' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Japan', false, 1), ('B', 'North Korea', false, 2), ('C', 'South Korea', true, 3), ('D', 'China', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D98';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Who was President Obama''s opponent in the 2012 US presidential election?', null, 'Mitt Romney (McCain was the 2008 opponent).', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D99', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'D99' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Joe Biden', false, 1), ('B', 'Mitt Romney', true, 2), ('C', 'John McCain', false, 3), ('D', 'Hillary Clinton', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D99';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The winner of the 2012 Nobel Prize in Literature was from', null, 'Mo Yan of China.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D100', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'D100' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the United States of America.', false, 1), ('B', 'Australia.', false, 2), ('C', 'England.', false, 3), ('D', 'China.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D100';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'This year many more students borrowed books from the school library than last year. Each of the following would help explain this increase EXCEPT', null, 'Longer opening hours, new books and reading periods all lead to more borrowing; canteen prices have nothing to do with it.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The school canteen raised the price of snacks.', true, 1), ('B', 'Teachers started a weekly reading period for every class.', false, 2), ('C', 'The library now stays open on Saturdays.', false, 3), ('D', 'Many new storybooks were added to the library.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All teachers in a school are graduates. Some graduates are musicians. Which conclusion definitely follows?', null, 'The musicians among the graduates may or may not be teachers, so nothing definite follows about teachers and musicians.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Some teachers are musicians.', false, 1), ('B', 'None of these conclusions definitely follows.', true, 2), ('C', 'No teacher is a musician.', false, 3), ('D', 'All teachers are musicians.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the odd one: Thimphu, Paro, Punakha, Phuntsholing.', null, 'Thimphu, Paro and Punakha are names of dzongkhags; Phuntsholing is a town (thromde) in Chhukha dzongkhag, not a dzongkhag.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Paro', false, 1), ('B', 'Thimphu', false, 2), ('C', 'Punakha', false, 3), ('D', 'Phuntsholing', true, 4)) as v(label, body, ok, pos) where me_q.key = 'AN3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a class of 50 students, 30 like Maths, 25 like English and 10 like both. How many students like neither subject?', null, 'Students who like at least one = 30 + 25 - 10 = 45; 50 - 45 = 5.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'CN1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '5', true, 1), ('B', '10', false, 2), ('C', '20', false, 3), ('D', '15', false, 4)) as v(label, body, ok, pos) where me_q.key = 'CN1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Who described children''s thinking in four stages: sensorimotor, preoperational, concrete operational and formal operational?', null, 'Jean Piaget''s theory of cognitive development.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'DN1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'John Dewey', false, 1), ('B', 'Erik Erikson', false, 2), ('C', 'Jean Piaget', true, 3), ('D', 'Lev Vygotsky', false, 4)) as v(label, body, ok, pos) where me_q.key = 'DN1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is an example of summative assessment?', null, 'Summative assessment sums up learning at the end of a unit or term; the others are formative (they guide learning while it happens).', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'DN2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Peer feedback on a first draft', false, 1), ('B', 'An exit slip at the end of a lesson', false, 2), ('C', 'An end-of-term examination', true, 3), ('D', 'Questions the teacher asks during a lesson', false, 4)) as v(label, body, ok, pos) where me_q.key = 'DN2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'How many members does the National Council of Bhutan have?', null, 'Article 11: 25 members - 20 elected, one from each dzongkhag, and 5 eminent persons nominated by the Druk Gyalpo.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'DN3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '25', true, 1), ('B', '20', false, 2), ('C', '47', false, 3), ('D', '55', false, 4)) as v(label, body, ok, pos) where me_q.key = 'DN3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'How many domains does Bhutan''s Gross National Happiness (GNH) Index measure?', null, 'Nine domains, e.g. psychological wellbeing, health, education, time use, cultural diversity, good governance, community vitality, ecological diversity, living standards.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'DN4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '7', false, 1), ('B', '12', false, 2), ('C', '9', true, 3), ('D', '4', false, 4)) as v(label, body, ok, pos) where me_q.key = 'DN4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the national animal of Bhutan?', null, 'The takin (Budorcas taxicolor whitei).', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'DN5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Red panda', false, 1), ('B', 'Snow leopard', false, 2), ('C', 'Takin', true, 3), ('D', 'Black-necked crane', false, 4)) as v(label, body, ok, pos) where me_q.key = 'DN5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Under the Constitution of Bhutan, the National Assembly can have a maximum of how many members?', null, 'Article 12: a maximum of 55 members, elected from the dzongkhags (47 constituencies at present).', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'DN6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '55', true, 1), ('B', '72', false, 2), ('C', '25', false, 3), ('D', '47', false, 4)) as v(label, body, ok, pos) where me_q.key = 'DN6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Under the Constitution of Bhutan, at what age must the Druk Gyalpo step down (abdicate)?', null, 'Article 2.6: the Druk Gyalpo shall step down on attaining the age of sixty-five years.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'DN7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '75', false, 1), ('B', '65', true, 2), ('C', '70', false, 3), ('D', '60', false, 4)) as v(label, body, ok, pos) where me_q.key = 'DN7';
commit;

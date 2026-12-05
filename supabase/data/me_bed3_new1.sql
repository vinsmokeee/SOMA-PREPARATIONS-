-- ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'teacher-aptitude'), 'basic-data-interpretation', 'Basic data interpretation' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'teacher-aptitude'), 'logical-reasoning', 'Logical reasoning' on conflict (subject_id, slug) do nothing;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Find the next number in the series: 5, 9, 13, 17, 21, ?', null, 'Each term is 4 more than the one before.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '25', true, 1), ('B', '26', false, 2), ('C', '27', false, 3), ('D', '24', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Find the next number in the series: 2, 6, 18, 54, 162, ?', null, 'Each term is 3 times the one before.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '486', true, 1), ('B', '324', false, 2), ('C', '648', false, 3), ('D', '468', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Find the next number in the series: 5, 10, 17, 26, 37, ?', null, 'Differences 5, 7, 9, 11 rise by 2 (the terms are n squared + 1 starting at 2 squared + 1 = 5): next difference 13.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '50', true, 1), ('B', '51', false, 2), ('C', '49', false, 3), ('D', '48', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Find the next number in the series: 1, 2, 4, 7, 11, 16, ?', null, 'Differences 1, 2, 3, 4, 5 grow by 1; next difference is 6.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '24', false, 1), ('B', '23', false, 2), ('C', '22', true, 3), ('D', '21', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Find the next number in the series: 3, 5, 8, 13, 21, 34, ?', null, 'Each term is the sum of the two terms before it.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '56', false, 1), ('B', '54', false, 2), ('C', '55', true, 3), ('D', '53', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Find the next number in the series: 2, 3, 5, 7, 11, 13, ?', null, 'These are the prime numbers in order.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '18', false, 1), ('B', '19', false, 2), ('C', '17', true, 3), ('D', '15', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Find the next number in the series: 1, 8, 27, 64, 125, ?', null, 'Cubes of 1, 2, 3, 4, 5; next is 6 cubed.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '206', false, 1), ('B', '216', true, 2), ('C', '196', false, 3), ('D', '236', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Find the next number in the series: 2, 5, 11, 23, 47, ?', null, 'Each term is double the previous term plus 1.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '96', false, 1), ('B', '94', false, 2), ('C', '93', false, 3), ('D', '95', true, 4)) as v(label, body, ok, pos) where me_q.key = 'AN8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Find the next number in the series: 100, 93, 86, 79, 72, ?', null, 'Each term is 7 less than the one before.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN9', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '65', true, 1), ('B', '63', false, 2), ('C', '64', false, 3), ('D', '66', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Find the next number in the series: 4, 9, 16, 25, 36, ?', null, 'Squares of 2, 3, 4, 5, 6; next is 7 squared.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN10', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '49', true, 1), ('B', '42', false, 2), ('C', '64', false, 3), ('D', '48', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Find the next number in the series: 5, 15, 45, 135, ?', null, 'Each term is 3 times the one before.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN11', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '365', false, 1), ('B', '270', false, 2), ('C', '415', false, 3), ('D', '405', true, 4)) as v(label, body, ok, pos) where me_q.key = 'AN11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Find the next number in the series: 1, 3, 6, 10, 15, ?', null, 'Triangular numbers: add 2, 3, 4, 5, then 6.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN12', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '20', false, 1), ('B', '25', false, 2), ('C', '21', true, 3), ('D', '22', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What number should replace the question mark? 6, 12, 11, 22, 21, 42, 41, ?', null, 'Terms alternate: double (6 to 12, 11 to 22, 21 to 42, 41 to 82) and subtract 1 (12 to 11, 22 to 21, 42 to 41).', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN13', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '80', false, 1), ('B', '81', false, 2), ('C', '84', false, 3), ('D', '82', true, 4)) as v(label, body, ok, pos) where me_q.key = 'AN13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Find the missing number: 7, 14, 28, ?, 112, 224', null, 'Each term doubles, so the missing term is 28 x 2 = 56.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN14', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '42', false, 1), ('B', '64', false, 2), ('C', '48', false, 3), ('D', '56', true, 4)) as v(label, body, ok, pos) where me_q.key = 'AN14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the series 10, 12, 9, 13, 8, 14, ? the terms follow two interleaved patterns. Find the next number.', null, 'Odd positions fall by 1 (10, 9, 8, 7); even positions rise by 1 (12, 13, 14).', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN15', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '6', false, 1), ('B', '8', false, 2), ('C', '15', false, 3), ('D', '7', true, 4)) as v(label, body, ok, pos) where me_q.key = 'AN15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Find the next number: 80, 40, 20, 10, 5, ?', null, 'Each term is half the one before.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN16', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2', false, 1), ('B', '1', false, 2), ('C', '2.5', true, 3), ('D', '0', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Find the next letter: B, D, G, K, ?', null, 'Gaps between letters are 2, 3, 4, so the next gap is 5: K (11) + 5 = P (16).', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN17', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'P', true, 1), ('B', 'O', false, 2), ('C', 'Q', false, 3), ('D', 'N', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Find the next group: AZ, BY, CX, DW, ?', null, 'The first letter moves forward and the second moves backward by one each step.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN18', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'EU', false, 1), ('B', 'FV', false, 2), ('C', 'DV', false, 3), ('D', 'EV', true, 4)) as v(label, body, ok, pos) where me_q.key = 'AN18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Find the next group: ACE, BDF, CEG, DFH, ?', null, 'Every letter in a group moves one place forward each time.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN19', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'EFI', false, 1), ('B', 'EGH', false, 2), ('C', 'FGI', false, 3), ('D', 'EGI', true, 4)) as v(label, body, ok, pos) where me_q.key = 'AN19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Find the next letter: Z, X, V, T, R, ?', null, 'Letters go back two places each time.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN20', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Q', false, 1), ('B', 'N', false, 2), ('C', 'P', true, 3), ('D', 'O', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Find the next letter: A, C, F, J, O, ?', null, 'Gaps 2, 3, 4, 5, then 6: O (15) + 6 = U (21).', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN21', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'T', false, 1), ('B', 'U', true, 2), ('C', 'V', false, 3), ('D', 'S', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Find the next group: AB, DE, GH, JK, ?', null, 'Each pair starts three letters after the previous pair starts.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN22', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'NO', false, 1), ('B', 'LM', false, 2), ('C', 'MO', false, 3), ('D', 'MN', true, 4)) as v(label, body, ok, pos) where me_q.key = 'AN22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Find the next group: ZA, YB, XC, WD, ?', null, 'The first letter goes back one place and the second goes forward one place each time.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN23', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'VD', false, 1), ('B', 'VF', false, 2), ('C', 'UE', false, 3), ('D', 'VE', true, 4)) as v(label, body, ok, pos) where me_q.key = 'AN23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Find the next group: CAT, DBU, ECV, FDW, ?', null, 'Every letter of the word moves one place forward at each step.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN24', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'GEY', false, 1), ('B', 'GFX', false, 2), ('C', 'GEX', true, 3), ('D', 'HEX', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a certain code, every letter is replaced by the letter 2 places after it in the alphabet. How is SCHOOL written in that code?', null, 'Move each letter 2 place(s) forward: SCHOOL becomes UEJQQN.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN25', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'TDIPPM', false, 1), ('B', 'UEJQQN', true, 2), ('C', 'NQQJEU', false, 3), ('D', 'VFKRRO', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a certain code, every letter is replaced by the letter 1 place after it in the alphabet. How is TEACHER written in that code?', null, 'Move each letter 1 place(s) forward: TEACHER becomes UFBDIFS.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN26', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'TEACHER', false, 1), ('B', 'SFIDBFU', false, 2), ('C', 'UFBDIFS', true, 3), ('D', 'VGCEJGT', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a certain code, every letter is replaced by the letter 3 places after it in the alphabet. How is BHUTAN written in that code?', null, 'Move each letter 3 place(s) forward: BHUTAN becomes EKXWDQ.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN27', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'FLYXER', false, 1), ('B', 'QDWXKE', false, 2), ('C', 'DJWVCP', false, 3), ('D', 'EKXWDQ', true, 4)) as v(label, body, ok, pos) where me_q.key = 'AN27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a certain code, every letter is replaced by the letter 2 places after it in the alphabet. How is MARKS written in that code?', null, 'Move each letter 2 place(s) forward: MARKS becomes OCTMU.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN28', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'NBSLT', false, 1), ('B', 'OCTMU', true, 2), ('C', 'UMTCO', false, 3), ('D', 'PDUNV', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a certain code, every letter is replaced by the letter 4 places after it in the alphabet. How is PAPER written in that code?', null, 'Move each letter 4 place(s) forward: PAPER becomes TETIV.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN29', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'VITET', false, 1), ('B', 'TETIV', true, 2), ('C', 'UFUJW', false, 3), ('D', 'SDSHU', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a certain code, every letter is replaced by the letter 1 place after it in the alphabet. How is LEARN written in that code?', null, 'Move each letter 1 place(s) forward: LEARN becomes MFBSO.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN30', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'NGCTP', false, 1), ('B', 'LEARN', false, 2), ('C', 'MFBSO', true, 3), ('D', 'OSBFM', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a code language, A is written as Z, B as Y, C as X and so on (the alphabet is reversed). How is BAG written in this code?', null, 'Each letter is replaced by its mirror letter: BAG becomes YZT.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN31', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'CBH', false, 1), ('B', 'TZY', false, 2), ('C', 'AZF', false, 3), ('D', 'YZT', true, 4)) as v(label, body, ok, pos) where me_q.key = 'AN31';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a code language, A is written as Z, B as Y, C as X and so on (the alphabet is reversed). How is TEN written in this code?', null, 'Each letter is replaced by its mirror letter: TEN becomes GVM.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN32', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'GVM', true, 1), ('B', 'SDM', false, 2), ('C', 'MVG', false, 3), ('D', 'UFO', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN32';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If A = 1, B = 2, C = 3 and so on up to Z = 26, what is the value of the word BAG (sum of its letter values)?', null, 'B + A + G = 2 + 1 + 7 = 10.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN33', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '9', false, 1), ('B', '12', false, 2), ('C', '10', true, 3), ('D', '11', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN33';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If A = 1, B = 2, C = 3 and so on, what is the sum of the letter values of the word LEARN?', null, 'L 12 + E 5 + A 1 + R 18 + N 14 = 50.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN34', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '47', false, 1), ('B', '50', true, 2), ('C', '55', false, 3), ('D', '52', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN34';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a code, ''MARK'' is written as ''NBSL''. In the same code, how is ''GRADE'' written?', null, 'Each letter moves one place forward, so GRADE becomes HSBEF.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN35', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'FQZCD', false, 1), ('B', 'ITCFG', false, 2), ('C', 'HSBEF', true, 3), ('D', 'HSBED', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN35';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a certain code ''tea is hot'' is written as ''ka lo mi'', ''hot milk'' as ''mi pu'' and ''milk is good'' as ''pu ka ra''. Which word stands for ''is''?', null, '''is'' is common to the first and third statements; ''ka'' is the only code word common to both.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN36', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ka', true, 1), ('B', 'lo', false, 2), ('C', 'pu', false, 3), ('D', 'mi', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN36';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Pema walks 8 m north, then turned right and walks 6 m. How far is Pema from the starting point (in a straight line)?', null, 'The two legs are at right angles, so distance = square root of 8 squared + 6 squared = 10 m.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN37', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '10', true, 1), ('B', '12', false, 2), ('C', '14', false, 3), ('D', '2', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN37';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Dorji walks 12 m east, then turned left and walks 5 m. How far is Dorji from the starting point (in a straight line)?', null, 'The two legs are at right angles, so distance = square root of 12 squared + 5 squared = 13 m.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN38', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '13', true, 1), ('B', '7', false, 2), ('C', '17', false, 3), ('D', '15', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN38';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Tshering walks 9 m south, then turned right and walks 12 m. How far is Tshering from the starting point (in a straight line)?', null, 'The two legs are at right angles, so distance = square root of 9 squared + 12 squared = 15 m.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN39', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '3', false, 1), ('B', '21', false, 2), ('C', '17', false, 3), ('D', '15', true, 4)) as v(label, body, ok, pos) where me_q.key = 'AN39';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Sonam walks 15 m west, then turned left and walks 8 m. How far is Sonam from the starting point (in a straight line)?', null, 'The two legs are at right angles, so distance = square root of 15 squared + 8 squared = 17 m.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN40', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '17', true, 1), ('B', '7', false, 2), ('C', '19', false, 3), ('D', '23', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN40';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Karma walks 20 m north, then turned left and walks 15 m. How far is Karma from the starting point (in a straight line)?', null, 'The two legs are at right angles, so distance = square root of 20 squared + 15 squared = 25 m.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN41', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '25', true, 1), ('B', '35', false, 2), ('C', '27', false, 3), ('D', '5', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN41';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Dechen walks 24 m east, then turned right and walks 7 m. How far is Dechen from the starting point (in a straight line)?', null, 'The two legs are at right angles, so distance = square root of 24 squared + 7 squared = 25 m.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN42', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '25', true, 1), ('B', '31', false, 2), ('C', '17', false, 3), ('D', '27', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN42';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Lhamo starts walking north for 10 m, turned right and walks 6 m, then turned right again and walks 10 m. In which direction is Lhamo now from the starting point?', null, 'Equal first and last legs cancel along the original line, leaving 6 m directly east of the start.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN43', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'east', true, 1), ('B', 'west', false, 2), ('C', 'north', false, 3), ('D', 'south', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN43';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Ugyen starts walking east for 12 m, turned left and walks 5 m, then turned left again and walks 12 m. In which direction is Ugyen now from the starting point?', null, 'Equal first and last legs cancel along the original line, leaving 5 m directly north of the start.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN44', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'south', false, 1), ('B', 'north', true, 2), ('C', 'west', false, 3), ('D', 'east', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN44';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Yeshey starts walking south for 8 m, turned right and walks 9 m, then turned right again and walks 8 m. In which direction is Yeshey now from the starting point?', null, 'Equal first and last legs cancel along the original line, leaving 9 m directly west of the start.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN45', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'north', false, 1), ('B', 'east', false, 2), ('C', 'west', true, 3), ('D', 'south', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN45';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Ngawang starts walking west for 14 m, turned left and walks 7 m, then turned left again and walks 14 m. In which direction is Ngawang now from the starting point?', null, 'Equal first and last legs cancel along the original line, leaving 7 m directly south of the start.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN46', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'north', false, 1), ('B', 'west', false, 2), ('C', 'south', true, 3), ('D', 'east', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN46';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A teacher faces east and turns 90 degrees clockwise, then turns 180 degrees anticlockwise. Which direction is the teacher facing now?', null, 'Clockwise from east gives south; 180 degrees turns it to north.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN47', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'East', false, 1), ('B', 'West', false, 2), ('C', 'North', true, 3), ('D', 'South', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN47';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the morning, Sonam stands facing the sun. In which direction is his shadow?', null, 'In the morning the sun is in the east, so Sonam faces east and the shadow falls behind him, to the west.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN48', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'East', false, 1), ('B', 'West', true, 2), ('C', 'North', false, 3), ('D', 'South', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN48';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a class, Choki ranks 7th from the top and 23th from the bottom. How many students are in the class?', null, 'Total = top rank + bottom rank - 1 = 7 + 23 - 1 = 29.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN49', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '28', false, 1), ('B', '30', false, 2), ('C', '29', true, 3), ('D', '31', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN49';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a class, Choki ranks 12th from the top and 19th from the bottom. How many students are in the class?', null, 'Total = top rank + bottom rank - 1 = 12 + 19 - 1 = 30.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN50', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '29', false, 1), ('B', '31', false, 2), ('C', '30', true, 3), ('D', '32', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN50';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a class, Choki ranks 5th from the top and 30th from the bottom. How many students are in the class?', null, 'Total = top rank + bottom rank - 1 = 5 + 30 - 1 = 34.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN51', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '36', false, 1), ('B', '33', false, 2), ('C', '35', false, 3), ('D', '34', true, 4)) as v(label, body, ok, pos) where me_q.key = 'AN51';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a class, Choki ranks 9th from the top and 16th from the bottom. How many students are in the class?', null, 'Total = top rank + bottom rank - 1 = 9 + 16 - 1 = 24.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN52', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '26', false, 1), ('B', '24', true, 2), ('C', '23', false, 3), ('D', '25', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN52';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a row of 40 students, Tashi is 15th from the left end. What is his position from the right end?', null, 'Position from right = 40 - 15 + 1 = 26.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN53', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '27', false, 1), ('B', '24', false, 2), ('C', '25', false, 3), ('D', '26', true, 4)) as v(label, body, ok, pos) where me_q.key = 'AN53';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a row, Nima is 12th from the left and Kezang is 9th from the right. They exchange places and Nima is now 18th from the left. How many students are in the row?', null, 'Nima now stands in Kezang''s old place, which is 18th from the left and 9th from the right: total = 18 + 9 - 1 = 26.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN54', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '27', false, 1), ('B', '25', false, 2), ('C', '30', false, 3), ('D', '26', true, 4)) as v(label, body, ok, pos) where me_q.key = 'AN54';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Among five friends, Wangmo is taller than Yangki but shorter than Zam. Zam is shorter than Rinzin, and Yangki is taller than Sherab. Who is the tallest?', null, 'Order: Rinzin > Zam > Wangmo > Yangki > Sherab.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN55', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Wangmo', false, 1), ('B', 'Yangki', false, 2), ('C', 'Zam', false, 3), ('D', 'Rinzin', true, 4)) as v(label, body, ok, pos) where me_q.key = 'AN55';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Five students scored different marks. Dawa scored more than Eden but less than Karma. Lobzang scored less than Eden. Pema scored more than Karma. Who scored the second lowest?', null, 'Order high to low: Pema, Karma, Dawa, Eden, Lobzang. Eden is second lowest.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN56', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Eden', true, 1), ('B', 'Karma', false, 2), ('C', 'Lobzang', false, 3), ('D', 'Dawa', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN56';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If 5 January 2026 is a Monday, what day of the week will it be after 46 days?', null, '46 days = 6 weeks and 4 extra day(s), so move 4 day(s) forward from Monday: Friday.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN57', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Friday', true, 1), ('B', 'Monday', false, 2), ('C', 'Sunday', false, 3), ('D', 'Saturday', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN57';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If 10 March 2026 is a Tuesday, what day of the week will it be after 30 days?', null, '30 days = 4 weeks and 2 extra day(s), so move 2 day(s) forward from Tuesday: Thursday.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN58', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Friday', false, 1), ('B', 'Thursday', true, 2), ('C', 'Sunday', false, 3), ('D', 'Saturday', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN58';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If 15 June 2026 is a Monday, what day of the week will it be after 100 days?', null, '100 days = 14 weeks and 2 extra day(s), so move 2 day(s) forward from Monday: Wednesday.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN59', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Friday', false, 1), ('B', 'Wednesday', true, 2), ('C', 'Saturday', false, 3), ('D', 'Thursday', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN59';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If 1 September 2026 is a Tuesday, what day of the week will it be after 75 days?', null, '75 days = 10 weeks and 5 extra day(s), so move 5 day(s) forward from Tuesday: Sunday.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN60', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Tuesday', false, 1), ('B', 'Wednesday', false, 2), ('C', 'Sunday', true, 3), ('D', 'Monday', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN60';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the smaller angle between the hour hand and the minute hand of a clock at 3:00?', null, 'Angle = |30 x 3 - 5.5 x 0| = 90 degrees; the smaller angle is 90 degrees.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN61', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '60 degrees', false, 1), ('B', '90 degrees', true, 2), ('C', '120 degrees', false, 3), ('D', '105 degrees', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN61';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the smaller angle between the hour hand and the minute hand of a clock at 6:30?', null, 'Angle = |30 x 6 - 5.5 x 30| = 15 degrees; the smaller angle is 15 degrees.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN62', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '45 degrees', false, 1), ('B', '15 degrees', true, 2), ('C', '345 degrees', false, 3), ('D', '30 degrees', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN62';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the smaller angle between the hour hand and the minute hand of a clock at 9:00?', null, 'Angle = |30 x 9 - 5.5 x 0| = 270 degrees; the smaller angle is 90 degrees.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN63', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '90 degrees', true, 1), ('B', '105 degrees', false, 2), ('C', '60 degrees', false, 3), ('D', '120 degrees', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN63';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the smaller angle between the hour hand and the minute hand of a clock at 4:00?', null, 'Angle = |30 x 4 - 5.5 x 0| = 120 degrees; the smaller angle is 120 degrees.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN64', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '120 degrees', true, 1), ('B', '150 degrees', false, 2), ('C', '90 degrees', false, 3), ('D', '135 degrees', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN64';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the smaller angle between the hour hand and the minute hand of a clock at 10:10?', null, 'Angle = |30 x 10 - 5.5 x 10| = 245 degrees; the smaller angle is 115 degrees.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN65', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '115 degrees', true, 1), ('B', '85 degrees', false, 2), ('C', '145 degrees', false, 3), ('D', '130 degrees', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN65';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The sum of the present ages of a mother and her daughter is 48 years. Six years ago the mother was five times as old as the daughter. What is the mother''s present age?', null, 'Let daughter be d now: (48 - d - 6) = 5(d - 6), so 42 - d = 5d - 30, d = 12; mother 36.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN66', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '30 years', false, 1), ('B', '40 years', false, 2), ('C', '36 years', true, 3), ('D', '42 years', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN66';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which word replaces the question mark so that both pairs show the same relationship?  Doctor : Hospital :: Teacher : ?', null, 'A doctor works in a hospital, a teacher works in a school.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN67', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'School', true, 1), ('B', 'Chalk', false, 2), ('C', 'Student', false, 3), ('D', 'Salary', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN67';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which word replaces the question mark so that both pairs show the same relationship?  Pen : Write :: Knife : ?', null, 'The pen is used to write; the knife is used to cut.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN68', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Steel', false, 1), ('B', 'Kitchen', false, 2), ('C', 'Sharp', false, 3), ('D', 'Cut', true, 4)) as v(label, body, ok, pos) where me_q.key = 'AN68';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which word replaces the question mark so that both pairs show the same relationship?  Fish : Water :: Bird : ?', null, 'A fish lives in water, a bird flies in the air.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN69', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Feather', false, 1), ('B', 'Nest', false, 2), ('C', 'Tree', false, 3), ('D', 'Air', true, 4)) as v(label, body, ok, pos) where me_q.key = 'AN69';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which word replaces the question mark so that both pairs show the same relationship?  Thermometer : Temperature :: Ruler : ?', null, 'Each instrument measures a quantity.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN70', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Length', true, 1), ('B', 'Weight', false, 2), ('C', 'Time', false, 3), ('D', 'Speed', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN70';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which word replaces the question mark so that both pairs show the same relationship?  Seed : Plant :: Egg : ?', null, 'A seed grows into a plant; an egg develops into a chick.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN71', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Shell', false, 1), ('B', 'Yolk', false, 2), ('C', 'Chick', true, 3), ('D', 'Nest', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN71';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which word replaces the question mark so that both pairs show the same relationship?  Eye : See :: Ear : ?', null, 'Each organ performs its sense function.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN72', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Speak', false, 1), ('B', 'Hear', true, 2), ('C', 'Sound', false, 3), ('D', 'Listen', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN72';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which word replaces the question mark so that both pairs show the same relationship?  Teacher : Lesson :: Author : ?', null, 'A teacher gives lessons; an author writes books.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN73', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Page', false, 1), ('B', 'Book', true, 2), ('C', 'Reader', false, 3), ('D', 'Library', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN73';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which word replaces the question mark so that both pairs show the same relationship?  Cold : Freeze :: Heat : ?', null, 'Cold makes water freeze; heat makes ice melt.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN74', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Burn', false, 1), ('B', 'Melt', true, 2), ('C', 'Sun', false, 3), ('D', 'Fire', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN74';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which word replaces the question mark so that both pairs show the same relationship?  Shoe : Foot :: Cap : ?', null, 'Both are worn on the named body part.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN75', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Head', true, 1), ('B', 'Hair', false, 2), ('C', 'Neck', false, 3), ('D', 'Hat', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN75';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which word replaces the question mark so that both pairs show the same relationship?  India : Rupee :: Bhutan : ?', null, 'Each is a country paired with its currency.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN76', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Taka', false, 1), ('B', 'Ngultrum', true, 2), ('C', 'Dollar', false, 3), ('D', 'Yen', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN76';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which word replaces the question mark so that both pairs show the same relationship?  Kilometre : Distance :: Kilogram : ?', null, 'A kilometre is a unit of distance, a kilogram a unit of mass.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN77', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Speed', false, 1), ('B', 'Height', false, 2), ('C', 'Volume', false, 3), ('D', 'Mass', true, 4)) as v(label, body, ok, pos) where me_q.key = 'AN77';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which word replaces the question mark so that both pairs show the same relationship?  Moon : Satellite :: Earth : ?', null, 'The Moon is a satellite of Earth; Earth is a planet of the Sun.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN78', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Star', false, 1), ('B', 'Comet', false, 2), ('C', 'Planet', true, 3), ('D', 'Galaxy', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN78';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Two statements are given followed by two conclusions. Decide which follows. Statements: All teachers are readers. All readers are thinkers. Conclusions: I. All teachers are thinkers. II. All thinkers are teachers.', null, 'Teachers sit inside readers, which sit inside thinkers, so I follows; the reverse (II) does not.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN79', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Only conclusion I follows', true, 1), ('B', 'Both I and II follow', false, 2), ('C', 'Only conclusion II follows', false, 3), ('D', 'Neither I nor II follows', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN79';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Two statements are given followed by two conclusions. Decide which follows. Statements: All pens are books. Some books are bags. Conclusions: I. Some pens are bags. II. Some bags are books.', null, '''Some books are bags'' reverses to ''some bags are books'' (II). Pens and bags are not linked, so I fails.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN80', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Only conclusion II follows', true, 1), ('B', 'Neither I nor II follows', false, 2), ('C', 'Both I and II follow', false, 3), ('D', 'Only conclusion I follows', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN80';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Two statements are given followed by two conclusions. Decide which follows. Statements: No flower is a stone. All stones are hard. Conclusions: I. No flower is hard. II. Some hard things are not flowers.', null, 'Stones are hard and no stone is a flower, so some hard things are not flowers (II). Flowers may be hard in other ways, so I fails.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN81', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Both I and II follow', false, 1), ('B', 'Neither I nor II follows', false, 2), ('C', 'Only conclusion II follows', true, 3), ('D', 'Only conclusion I follows', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN81';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Two statements are given followed by two conclusions. Decide which follows. Statements: Some students are athletes. All athletes are healthy. Conclusions: I. Some students are healthy. II. All students are healthy.', null, 'Those students who are athletes are healthy, so I follows; II claims too much.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN82', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Only conclusion I follows', true, 1), ('B', 'Neither I nor II follows', false, 2), ('C', 'Only conclusion II follows', false, 3), ('D', 'Both I and II follow', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN82';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Two statements are given followed by two conclusions. Decide which follows. Statements: All cats are dogs. All dogs are horses. Conclusions: I. All cats are horses. II. Some horses are dogs.', null, 'Cats are inside dogs inside horses, so I follows; all dogs are horses gives some horses are dogs (II).', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN83', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Neither I nor II follows', false, 1), ('B', 'Both I and II follow', true, 2), ('C', 'Only conclusion I follows', false, 3), ('D', 'Only conclusion II follows', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN83';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Two statements are given followed by two conclusions. Decide which follows. Statements: Some books are pens. Some pens are erasers. Conclusions: I. Some books are erasers. II. Some erasers are pens.', null, 'Some pens are erasers reverses to II. The two ''some'' statements do not connect books with erasers.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN84', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Only conclusion II follows', true, 1), ('B', 'Only conclusion I follows', false, 2), ('C', 'Both I and II follow', false, 3), ('D', 'Neither I nor II follows', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN84';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Two statements are given followed by two conclusions. Decide which follows. Statements: No teacher is lazy. Some lazy people are tall. Conclusions: I. Some tall people are not teachers. II. No tall person is a teacher.', null, 'The tall lazy people are not teachers, so I follows; other tall people may be teachers, so II does not.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN85', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Only conclusion I follows', true, 1), ('B', 'Only conclusion II follows', false, 2), ('C', 'Neither I nor II follows', false, 3), ('D', 'Both I and II follow', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN85';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Two statements are given followed by two conclusions. Decide which follows. Statements: All roses are flowers. No flower is a tree. Conclusions: I. No rose is a tree. II. Some trees are roses.', null, 'Roses are flowers and flowers are not trees, so I follows and II contradicts it.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN86', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Neither I nor II follows', false, 1), ('B', 'Only conclusion II follows', false, 2), ('C', 'Both I and II follow', false, 3), ('D', 'Only conclusion I follows', true, 4)) as v(label, body, ok, pos) where me_q.key = 'AN86';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Two statements are given followed by two conclusions. Decide which follows. Statements: Some mangoes are sweet. All sweet things are tasty. Conclusions: I. Some mangoes are tasty. II. All mangoes are tasty.', null, 'Sweet mangoes are tasty, so I follows; II claims all mangoes.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN87', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Neither I nor II follows', false, 1), ('B', 'Both I and II follow', false, 2), ('C', 'Only conclusion II follows', false, 3), ('D', 'Only conclusion I follows', true, 4)) as v(label, body, ok, pos) where me_q.key = 'AN87';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Two statements are given followed by two conclusions. Decide which follows. Statements: All lamps are bulbs. Some bulbs are red. Conclusions: I. Some lamps are red. II. Some red things are bulbs.', null, 'Some bulbs are red reverses to II. Red bulbs need not be lamps, so I fails.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN88', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Only conclusion I follows', false, 1), ('B', 'Only conclusion II follows', true, 2), ('C', 'Both I and II follow', false, 3), ('D', 'Neither I nor II follows', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN88';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Two statements are given followed by two conclusions. Decide which follows. Statements: All nurses are caring. All caring people are kind. Conclusions: I. All nurses are kind. II. Some kind people are nurses.', null, 'I follows by chaining; II follows because nurses are kind, so some kind people are nurses.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN89', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Only conclusion I follows', false, 1), ('B', 'Neither I nor II follows', false, 2), ('C', 'Only conclusion II follows', false, 3), ('D', 'Both I and II follow', true, 4)) as v(label, body, ok, pos) where me_q.key = 'AN89';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Two statements are given followed by two conclusions. Decide which follows. Statements: No bird is a fish. All sparrows are birds. Conclusions: I. No sparrow is a fish. II. Some fish are sparrows.', null, 'Sparrows are birds and birds are not fish, so I follows; II contradicts it.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN90', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Both I and II follow', false, 1), ('B', 'Neither I nor II follows', false, 2), ('C', 'Only conclusion I follows', true, 3), ('D', 'Only conclusion II follows', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN90';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Pointing to a photograph, Dorji said, ''She is the daughter of my father''s only son.'' How is the girl related to Dorji?', null, 'Father''s only son is Dorji himself, so she is his daughter.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN91', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mother', false, 1), ('B', 'Niece', false, 2), ('C', 'Daughter', true, 3), ('D', 'Sister', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN91';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Karma says, ''Tashi is the brother of my mother.'' How is Karma related to Tashi?', null, 'Karma''s mother''s brother is Karma''s maternal uncle, so Karma is his nephew or niece.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN92', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Brother', false, 1), ('B', 'Nephew or niece', true, 2), ('C', 'Son', false, 3), ('D', 'Uncle', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN92';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A is B''s sister. C is B''s mother. D is C''s father. E is D''s mother. How is A related to D?', null, 'A is C''s daughter; C is D''s daughter or son, so A is D''s granddaughter.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN93', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Grandmother', false, 1), ('B', 'Great granddaughter', false, 2), ('C', 'Granddaughter', true, 3), ('D', 'Daughter', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN93';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Pema introduces a man as ''the son of the only brother of my father''s wife''. How is the man related to Pema?', null, 'Father''s wife is Pema''s mother; her only brother is Pema''s uncle, and his son is Pema''s cousin.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN94', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Uncle', false, 1), ('B', 'Cousin', true, 2), ('C', 'Nephew', false, 3), ('D', 'Brother', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN94';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If P is the brother of Q, Q is the sister of R, and R is the father of S, how is P related to S?', null, 'P and Q are siblings of R, so P is S''s uncle.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN95', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Grandfather', false, 1), ('B', 'Brother', false, 2), ('C', 'Uncle', true, 3), ('D', 'Father', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN95';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Looking at a man, Lhamo said, ''His mother is the only daughter of my mother.'' How is Lhamo related to the man?', null, 'The only daughter of Lhamo''s mother is Lhamo, so she is the man''s mother.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN96', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Aunt', false, 1), ('B', 'Sister', false, 2), ('C', 'Grandmother', false, 3), ('D', 'Mother', true, 4)) as v(label, body, ok, pos) where me_q.key = 'AN96';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'X is the mother of Y, and Y is the father of Z. How is X related to Z?', null, 'X is Z''s father''s mother.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN97', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Sister', false, 1), ('B', 'Aunt', false, 2), ('C', 'Mother', false, 3), ('D', 'Grandmother', true, 4)) as v(label, body, ok, pos) where me_q.key = 'AN97';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Chimi says, ''My mother''s mother is Dema.'' How is Dema related to Chimi?', null, 'The mother''s mother is the maternal grandmother.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN98', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Paternal grandmother', false, 1), ('B', 'Aunt', false, 2), ('C', 'Maternal grandmother', true, 3), ('D', 'Mother', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN98';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'There are six members in a family: A, B, C, D, E, F. A and B are a married couple; A is the male. D is the only son of C, who is the brother of A. E is the sister of D. How is F related to B if F is the mother of A?', null, 'F is A''s mother, so she is the mother of B''s husband: B''s mother-in-law.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN99', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Aunt', false, 1), ('B', 'Mother', false, 2), ('C', 'Mother-in-law', true, 3), ('D', 'Grandmother', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN99';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Wangchuk''s mother''s only sister has a son named Tenzin. How is Tenzin related to Wangchuk?', null, 'Mother''s sister is an aunt; her son is a cousin.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN100', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Brother', false, 1), ('B', 'Cousin', true, 2), ('C', 'Uncle', false, 3), ('D', 'Nephew', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN100';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Five friends sit in a row facing north. Ang sits at the extreme left. Bola sits immediately to the right of Chimi. Eden sits next to Dema. Chimi sits in the fourth seat from the left. Who sits at the extreme right?', null, 'Using every condition, the only possible order from left to right is Ang, Dema, Eden, Chimi, Bola.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN101', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Dema', false, 1), ('B', 'Bola', true, 2), ('C', 'Ang', false, 3), ('D', 'Chimi', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN101';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Five teachers sit in a row. Eden is at the extreme right. Dema sits immediately to the right of Ang. Bola sits to the left of Ang. Chimi sits fourth from the left. Who sits at the extreme left?', null, 'Using every condition, the only possible order from left to right is Bola, Ang, Dema, Chimi, Eden.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN102', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ang', false, 1), ('B', 'Bola', true, 2), ('C', 'Chimi', false, 3), ('D', 'Dema', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN102';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Five students stand in a line. Chimi is first. Ang stands immediately to the right of Eden. Bola stands next to Chimi. Dema stands somewhere to the right of Ang. Who is last in the line?', null, 'Using every condition, the only possible order from left to right is Chimi, Bola, Eden, Ang, Dema.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN103', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Bola', false, 1), ('B', 'Chimi', false, 2), ('C', 'Dema', true, 3), ('D', 'Ang', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN103';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Six people sit in a row facing north. Pema is at the left end and Tashi at the right end. Yangki sits immediately to the right of Pema. Sonam and Wangmo sit together, and Zam sits to the left of Wangmo. Who sits third from the left?', null, 'Using every condition, the only possible order from left to right is Pema, Yangki, Zam, Sonam, Wangmo, Tashi.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN104', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Zam', true, 1), ('B', 'Sonam', false, 2), ('C', 'Pema', false, 3), ('D', 'Tashi', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN104';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Six colleagues sit in a row. Zam sits third from the left. Tashi sits next to Zam. Pema sits at the extreme right. Sonam sits to the left of Zam. Yangki and Wangmo sit together. Who sits second from the left?', null, 'Using every condition, the only possible order from left to right is Sonam, Tashi, Zam, Wangmo, Yangki, Pema.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN105', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Wangmo', false, 1), ('B', 'Tashi', true, 2), ('C', 'Sonam', false, 3), ('D', 'Pema', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN105';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Five girls sit in a row. Bola sits in the middle. Ang sits next to Bola. Eden sits at the extreme left. Chimi sits to the right of Bola. Dema sits at the extreme right. Who sits fourth from the left?', null, 'Using every condition, the only possible order from left to right is Eden, Ang, Bola, Chimi, Dema.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN106', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ang', false, 1), ('B', 'Dema', false, 2), ('C', 'Chimi', true, 3), ('D', 'Bola', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN106';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Statement: Schools that start the day with a reading period report better comprehension scores. Conclusion I: Every school should start with a reading period. Conclusion II: A reading period may help comprehension.', null, 'II is a cautious reading of the report; I is a strong recommendation the statement does not make.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN107', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Only conclusion I follows', false, 1), ('B', 'Both I and II follow', false, 2), ('C', 'Neither I nor II follows', false, 3), ('D', 'Only conclusion II follows', true, 4)) as v(label, body, ok, pos) where me_q.key = 'AN107';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Statement: All students who submitted the project on time received a certificate. Ugyen did not receive a certificate. Conclusion I: Ugyen did not submit on time. Conclusion II: Ugyen submitted late but got a certificate.', null, 'If he had submitted on time he would have received one, so I follows; II contradicts the statement.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN108', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Only conclusion II follows', false, 1), ('B', 'Neither I nor II follows', false, 2), ('C', 'Only conclusion I follows', true, 3), ('D', 'Both I and II follow', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN108';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Statement: The school library will stay open until 6 pm during the exam month. Conclusion I: Students will have more time to study in the library. Conclusion II: All students will study there.', null, 'Longer hours give more time (I), but nobody is forced to attend (II).', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN109', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Neither I nor II follows', false, 1), ('B', 'Only conclusion I follows', true, 2), ('C', 'Both I and II follow', false, 3), ('D', 'Only conclusion II follows', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN109';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Statement: Dechen scored below 40 in each mock test, and she attended every revision class. Conclusion I: Revision classes always fail. Conclusion II: Dechen may need a different kind of support.', null, 'The facts do not show that classes always fail, but they suggest she may need other help.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN110', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Only conclusion I follows', false, 1), ('B', 'Both I and II follow', false, 2), ('C', 'Neither I nor II follows', false, 3), ('D', 'Only conclusion II follows', true, 4)) as v(label, body, ok, pos) where me_q.key = 'AN110';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Statement: A survey found that 90% of the teachers in a district use group work. Conclusion I: Some teachers in the district do not use group work. Conclusion II: Group work is the best method.', null, '10% do not use it, so I follows; ''best'' is a judgement not given.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN111', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Only conclusion I follows', true, 1), ('B', 'Both I and II follow', false, 2), ('C', 'Neither I nor II follows', false, 3), ('D', 'Only conclusion II follows', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN111';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Statement: If it rains, the sports day will be postponed. The sports day was not postponed. Conclusion I: It did not rain. Conclusion II: It rained but the plan was ignored.', null, 'If it had rained the sports day would have been postponed, so it did not rain (I).', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN112', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Both I and II follow', false, 1), ('B', 'Only conclusion II follows', false, 2), ('C', 'Neither I nor II follows', false, 3), ('D', 'Only conclusion I follows', true, 4)) as v(label, body, ok, pos) where me_q.key = 'AN112';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Statement: The principal said, ''No student will be allowed in the exam hall without an admit card.'' Conclusion I: Students with admit cards will be allowed in. Conclusion II: Students without admit cards will be allowed in if they are early.', null, 'The statement only bars students without admit cards; it does not promise entry to all with cards (I), and II contradicts it.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN113', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Neither I nor II follows', true, 1), ('B', 'Only conclusion II follows', false, 2), ('C', 'Only conclusion I follows', false, 3), ('D', 'Both I and II follow', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN113';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Statement: Enrolment in the village school has doubled in five years. Conclusion I: The village has more school-age children now. Conclusion II: The school has improved in quality.', null, 'Enrolment could rise for many reasons (children moving in, a closed nearby school, awareness); neither is certain.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN114', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Neither I nor II follows', true, 1), ('B', 'Both I and II follow', false, 2), ('C', 'Only conclusion I follows', false, 3), ('D', 'Only conclusion II follows', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN114';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Statement: Only students with at least 75% attendance can sit the final test. Tshomo sat the final test. Conclusion I: Tshomo has at least 75% attendance. Conclusion II: Tshomo has 100% attendance.', null, 'Sitting the test means the condition was met (I); more than 75% is not stated (II).', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN115', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Only conclusion II follows', false, 1), ('B', 'Neither I nor II follows', false, 2), ('C', 'Only conclusion I follows', true, 3), ('D', 'Both I and II follow', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN115';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Find the odd one out: Mathematics, Physics, Chemistry, Hockey', null, 'The other three are school subjects of science; hockey is a sport.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN116', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hockey', true, 1), ('B', 'Physics', false, 2), ('C', 'Mathematics', false, 3), ('D', 'Chemistry', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN116';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Find the odd one out: 16, 25, 36, 48', null, '16, 25 and 36 are perfect squares; 48 is not.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN117', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '16', false, 1), ('B', '36', false, 2), ('C', '48', true, 3), ('D', '25', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN117';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Find the odd one out: Paro, Haa, Wangdue, Gelephu', null, 'Paro, Haa and Wangdue are dzongkhag names; Gelephu is a town in Sarpang.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN118', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Gelephu', true, 1), ('B', 'Wangdue', false, 2), ('C', 'Paro', false, 3), ('D', 'Haa', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN118';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Find the odd one out: Triangle, Square, Sphere, Pentagon', null, 'The others are flat (2-D) shapes; a sphere is solid.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN119', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Pentagon', false, 1), ('B', 'Square', false, 2), ('C', 'Sphere', true, 3), ('D', 'Triangle', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN119';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Find the odd one out: 3, 5, 7, 9, 11', null, 'All others are prime; 9 is divisible by 3.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN120', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '7', false, 1), ('B', '3', false, 2), ('C', '5', false, 3), ('D', '9', true, 4)) as v(label, body, ok, pos) where me_q.key = 'AN120';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Find the odd one out: Whale, Dolphin, Seal, Shark', null, 'Whales, dolphins and seals are mammals; a shark is a fish.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN121', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Dolphin', false, 1), ('B', 'Whale', false, 2), ('C', 'Seal', false, 3), ('D', 'Shark', true, 4)) as v(label, body, ok, pos) where me_q.key = 'AN121';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Find the odd one out: Pen, Pencil, Marker, Eraser', null, 'The others make marks; an eraser removes them.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN122', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Pen', false, 1), ('B', 'Marker', false, 2), ('C', 'Eraser', true, 3), ('D', 'Pencil', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN122';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Find the odd one out: JKL, MNO, PQR, STW', null, 'The others are three consecutive letters; STW skips U-V.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN123', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'JKL', false, 1), ('B', 'PQR', false, 2), ('C', 'STW', true, 3), ('D', 'MNO', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN123';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Find the odd one out: Teacher, Principal, Student, Lecturer', null, 'The others teach or lead a school; a student learns.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN124', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Principal', false, 1), ('B', 'Student', true, 2), ('C', 'Lecturer', false, 3), ('D', 'Teacher', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN124';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Find the odd one out: 2, 6, 12, 20, 31', null, 'The terms follow n(n+1): 2, 6, 12, 20, 30; 31 breaks it.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN125', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2', false, 1), ('B', '31', true, 2), ('C', '12', false, 3), ('D', '6', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN125';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table gives yearly enrolment at Bumthang Higher Secondary School.
Year | Students enrolled
2020 | 840
2021 | 880
2022 | 950
2023 | 1060
2024 | 1000
What is the total enrolment over the five years?', null, 'Add the five values: 840 + 880 + 950 + 1060 + 1000 = 4730.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '4630', false, 1), ('B', '4850', false, 2), ('C', '4730', true, 3), ('D', '4780', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table gives yearly enrolment at Tsirang Higher Secondary School.
Year | Students enrolled
2018 | 730
2019 | 800
2020 | 820
2021 | 840
2022 | 930
What is the total enrolment over the five years?', null, 'Add the five values: 730 + 800 + 820 + 840 + 930 = 4120.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '4020', false, 1), ('B', '4240', false, 2), ('C', '4170', false, 3), ('D', '4120', true, 4)) as v(label, body, ok, pos) where me_q.key = 'BN2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table gives yearly enrolment at Chukha Middle Secondary School.
Year | Students enrolled
2020 | 590
2021 | 630
2022 | 600
2023 | 570
2024 | 660
What is the total enrolment over the five years?', null, 'Add the five values: 590 + 630 + 600 + 570 + 660 = 3050.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '3170', false, 1), ('B', '3100', false, 2), ('C', '3050', true, 3), ('D', '2950', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table gives yearly enrolment at Paro Higher Secondary School.
Year | Students enrolled
2018 | 850
2019 | 890
2020 | 930
2021 | 1020
2022 | 1090
What is the total enrolment over the five years?', null, 'Add the five values: 850 + 890 + 930 + 1020 + 1090 = 4780.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '4900', false, 1), ('B', '4830', false, 2), ('C', '4780', true, 3), ('D', '4680', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table gives yearly enrolment at Dagana Higher Secondary School.
Year | Students enrolled
2018 | 750
2019 | 820
2020 | 910
2021 | 850
2022 | 900
What is the average yearly enrolment over the five years?', null, 'Total 4230 divided by 5 = 846.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '846', true, 1), ('B', '871', false, 2), ('C', '858', false, 3), ('D', '838', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table gives yearly enrolment at Pemagatshel Central School.
Year | Students enrolled
2019 | 710
2020 | 820
2021 | 910
2022 | 950
2023 | 990
What is the average yearly enrolment over the five years?', null, 'Total 4380 divided by 5 = 876.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '888', false, 1), ('B', '876', true, 2), ('C', '868', false, 3), ('D', '901', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table gives yearly enrolment at Zhemgang Higher Secondary School.
Year | Students enrolled
2018 | 320
2019 | 430
2020 | 470
2021 | 410
2022 | 460
What is the average yearly enrolment over the five years?', null, 'Total 2090 divided by 5 = 418.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '443', false, 1), ('B', '410', false, 2), ('C', '418', true, 3), ('D', '430', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table gives yearly enrolment at Gasa Middle Secondary School.
Year | Students enrolled
2019 | 850
2020 | 820
2021 | 860
2022 | 880
2023 | 970
What is the average yearly enrolment over the five years?', null, 'Total 4380 divided by 5 = 876.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '888', false, 1), ('B', '876', true, 2), ('C', '901', false, 3), ('D', '868', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table gives yearly enrolment at Pemagatshel Middle Secondary School.
Year | Students enrolled
2020 | 640
2021 | 730
2022 | 840
2023 | 880
2024 | 820
In which period was the increase in enrolment greatest?', null, 'Year-to-year changes are 90, 110, 40, -60; the largest, 110, is from 2021 to 2022.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN9', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2020 to 2021', false, 1), ('B', '2023 to 2024', false, 2), ('C', '2022 to 2023', false, 3), ('D', '2021 to 2022', true, 4)) as v(label, body, ok, pos) where me_q.key = 'BN9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table gives yearly enrolment at Punakha Middle Secondary School.
Year | Students enrolled
2018 | 450
2019 | 490
2020 | 460
2021 | 510
2022 | 600
In which period was the increase in enrolment greatest?', null, 'Year-to-year changes are 40, -30, 50, 90; the largest, 90, is from 2021 to 2022.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN10', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2019 to 2020', false, 1), ('B', '2020 to 2021', false, 2), ('C', '2021 to 2022', true, 3), ('D', '2018 to 2019', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table gives yearly enrolment at Tsirang Central School.
Year | Students enrolled
2018 | 430
2019 | 520
2020 | 630
2021 | 570
2022 | 610
In which period was the increase in enrolment greatest?', null, 'Year-to-year changes are 90, 110, -60, 40; the largest, 110, is from 2019 to 2020.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN11', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2019 to 2020', true, 1), ('B', '2020 to 2021', false, 2), ('C', '2021 to 2022', false, 3), ('D', '2018 to 2019', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table gives yearly enrolment at Punakha Middle Secondary School.
Year | Students enrolled
2018 | 660
2019 | 750
2020 | 800
2021 | 820
2022 | 840
In which period was the increase in enrolment greatest?', null, 'Year-to-year changes are 90, 50, 20, 20; the largest, 90, is from 2018 to 2019.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN12', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2019 to 2020', false, 1), ('B', '2020 to 2021', false, 2), ('C', '2021 to 2022', false, 3), ('D', '2018 to 2019', true, 4)) as v(label, body, ok, pos) where me_q.key = 'BN12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table gives yearly enrolment at Chukha Higher Secondary School.
Year | Students enrolled
2020 | 820
2021 | 790
2022 | 840
2023 | 930
2024 | 1000
By what percentage did enrolment change from 2020 to 2024?', null, '(1000 - 820) / 820 x 100 = 22%.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN13', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '27%', false, 1), ('B', '22%', true, 2), ('C', '18%', false, 3), ('D', '-22%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table gives yearly enrolment at Samtse Middle Secondary School.
Year | Students enrolled
2019 | 840
2020 | 910
2021 | 950
2022 | 1000
2023 | 1050
By what percentage did enrolment change from 2019 to 2023?', null, '(1050 - 840) / 840 x 100 = 25%.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN14', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '-25%', false, 1), ('B', '21%', false, 2), ('C', '30%', false, 3), ('D', '25%', true, 4)) as v(label, body, ok, pos) where me_q.key = 'BN14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table gives yearly enrolment at Chukha Higher Secondary School.
Year | Students enrolled
2019 | 400
2020 | 490
2021 | 530
2022 | 600
2023 | 640
By what percentage did enrolment change from 2019 to 2023?', null, '(640 - 400) / 400 x 100 = 60%.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN15', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '60%', true, 1), ('B', '56%', false, 2), ('C', '-60%', false, 3), ('D', '65%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table gives yearly enrolment at Zhemgang Higher Secondary School.
Year | Students enrolled
2019 | 350
2020 | 370
2021 | 440
2022 | 380
2023 | 420
By what percentage did enrolment change from 2019 to 2023?', null, '(420 - 350) / 350 x 100 = 20%.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN16', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '-20%', false, 1), ('B', '16%', false, 2), ('C', '25%', false, 3), ('D', '20%', true, 4)) as v(label, body, ok, pos) where me_q.key = 'BN16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table gives yearly enrolment at Chukha Central School.
Year | Students enrolled
2018 | 550
2019 | 660
2020 | 750
2021 | 840
2022 | 880
By what percentage did enrolment change from 2018 to 2022?', null, '(880 - 550) / 550 x 100 = 60%.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN17', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '-60%', false, 1), ('B', '56%', false, 2), ('C', '65%', false, 3), ('D', '60%', true, 4)) as v(label, body, ok, pos) where me_q.key = 'BN17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table gives yearly enrolment at Sarpang Middle Secondary School.
Year | Students enrolled
2020 | 500
2021 | 470
2022 | 560
2023 | 580
2024 | 550
By what percentage did enrolment change from 2020 to 2024?', null, '(550 - 500) / 500 x 100 = 10%.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN18', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '10%', true, 1), ('B', '-10%', false, 2), ('C', '15%', false, 3), ('D', '6%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table gives yearly enrolment at Wangdue Central School.
Year | Students enrolled
2020 | 480
2021 | 550
2022 | 590
2023 | 660
2024 | 730
What is the difference between enrolment in 2023 and in 2021?', null, '660 - 550 = 110.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN19', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '110', true, 1), ('B', '150', false, 2), ('C', '130', false, 3), ('D', '170', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table gives yearly enrolment at Haa Higher Secondary School.
Year | Students enrolled
2020 | 530
2021 | 550
2022 | 620
2023 | 640
2024 | 730
What is the difference between enrolment in 2023 and in 2021?', null, '640 - 550 = 90.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN20', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '110', false, 1), ('B', '90', true, 2), ('C', '130', false, 3), ('D', '150', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table gives yearly enrolment at Mongar Higher Secondary School.
Year | Students enrolled
2018 | 390
2019 | 460
2020 | 500
2021 | 590
2022 | 640
What is the difference between enrolment in 2021 and in 2019?', null, '590 - 460 = 130.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN21', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '130', true, 1), ('B', '150', false, 2), ('C', '170', false, 3), ('D', '190', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table gives yearly enrolment at Gasa Central School.
Year | Students enrolled
2018 | 730
2019 | 670
2020 | 640
2021 | 750
2022 | 840
What is the difference between the highest and the lowest yearly enrolment?', null, 'Highest 840 minus lowest 640 = 200.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN22', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '260', false, 1), ('B', '230', false, 2), ('C', '180', false, 3), ('D', '200', true, 4)) as v(label, body, ok, pos) where me_q.key = 'BN22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table gives yearly enrolment at Pemagatshel Central School.
Year | Students enrolled
2019 | 410
2020 | 480
2021 | 530
2022 | 640
2023 | 750
What is the difference between the highest and the lowest yearly enrolment?', null, 'Highest 750 minus lowest 410 = 340.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN23', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '400', false, 1), ('B', '370', false, 2), ('C', '320', false, 3), ('D', '340', true, 4)) as v(label, body, ok, pos) where me_q.key = 'BN23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table shows the number of students in four classes of Haa HSS.
Class | Boys | Girls
Class XII | 54 | 26
Class IX | 34 | 56
Class X | 34 | 54
Class VII | 54 | 50
What percentage of Class XII are girls?', null, 'Girls 26 out of 80 students: 26/80 x 100 = 32.5%.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN24', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '37.5%', false, 1), ('B', '67.5%', false, 2), ('C', '25.5%', false, 3), ('D', '32.5%', true, 4)) as v(label, body, ok, pos) where me_q.key = 'BN24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table shows the number of students in four classes of Zhemgang HSS.
Class | Boys | Girls
Class VII | 46 | 34
Class IX | 40 | 24
Class VIII | 20 | 26
Class X | 44 | 52
What percentage of Class VII are girls?', null, 'Girls 34 out of 80 students: 34/80 x 100 = 42.5%.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN25', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '57.5%', false, 1), ('B', '35.5%', false, 2), ('C', '47.5%', false, 3), ('D', '42.5%', true, 4)) as v(label, body, ok, pos) where me_q.key = 'BN25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table shows the number of students in four classes of Pemagatshel HSS.
Class | Boys | Girls
Class VII | 58 | 42
Class IX | 44 | 46
Class XI | 58 | 32
Class XII | 34 | 40
What percentage of Class VII are girls?', null, 'Girls 42 out of 100 students: 42/100 x 100 = 42%.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN26', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '58%', false, 1), ('B', '47%', false, 2), ('C', '42%', true, 3), ('D', '35%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table shows the number of students in four classes of Sarpang HSS.
Class | Boys | Girls
Class X | 48 | 32
Class XI | 54 | 38
Class XII | 40 | 22
Class IX | 46 | 38
What percentage of Class X are girls?', null, 'Girls 32 out of 80 students: 32/80 x 100 = 40%.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN27', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '33%', false, 1), ('B', '45%', false, 2), ('C', '40%', true, 3), ('D', '60%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table shows the number of students in four classes of Sarpang HSS.
Class | Boys | Girls
Class XII | 48 | 32
Class VIII | 24 | 48
Class VII | 22 | 50
Class IX | 48 | 58
What percentage of Class XII are girls?', null, 'Girls 32 out of 80 students: 32/80 x 100 = 40%.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN28', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '60%', false, 1), ('B', '40%', true, 2), ('C', '45%', false, 3), ('D', '33%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table shows the number of students in four classes of Bumthang HSS.
Class | Boys | Girls
Class VII | 26 | 50
Class VIII | 58 | 50
Class IX | 28 | 24
Class XII | 52 | 40
How many boys are there in all four classes together?', null, 'Add the boys: 26 + 58 + 28 + 52 = 164.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN29', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '164', true, 1), ('B', '156', false, 2), ('C', '170', false, 3), ('D', '176', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table shows the number of students in four classes of Punakha HSS.
Class | Boys | Girls
Class XI | 30 | 38
Class VIII | 50 | 42
Class IX | 24 | 44
Class XII | 50 | 54
How many boys are there in all four classes together?', null, 'Add the boys: 30 + 50 + 24 + 50 = 154.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN30', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '160', false, 1), ('B', '146', false, 2), ('C', '166', false, 3), ('D', '154', true, 4)) as v(label, body, ok, pos) where me_q.key = 'BN30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table shows the number of students in four classes of Mongar HSS.
Class | Boys | Girls
Class VII | 26 | 46
Class VIII | 28 | 34
Class X | 34 | 34
Class IX | 56 | 58
How many boys are there in all four classes together?', null, 'Add the boys: 26 + 28 + 34 + 56 = 144.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN31', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '150', false, 1), ('B', '156', false, 2), ('C', '136', false, 3), ('D', '144', true, 4)) as v(label, body, ok, pos) where me_q.key = 'BN31';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table shows the number of students in four classes of Wangdue HSS.
Class | Boys | Girls
Class X | 24 | 20
Class XII | 30 | 34
Class VII | 22 | 42
Class VIII | 40 | 58
How many boys are there in all four classes together?', null, 'Add the boys: 24 + 30 + 22 + 40 = 116.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN32', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '128', false, 1), ('B', '108', false, 2), ('C', '116', true, 3), ('D', '122', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN32';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table shows the number of students in four classes of Lhuentse HSS.
Class | Boys | Girls
Class X | 22 | 36
Class VIII | 48 | 48
Class VII | 40 | 56
Class IX | 50 | 48
How many boys are there in all four classes together?', null, 'Add the boys: 22 + 48 + 40 + 50 = 160.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN33', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '160', true, 1), ('B', '166', false, 2), ('C', '152', false, 3), ('D', '172', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN33';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table shows the number of students in four classes of Chukha HSS.
Class | Boys | Girls
Class X | 44 | 28
Class IX | 36 | 50
Class VII | 50 | 40
Class XI | 46 | 44
What is the ratio of girls to boys in Class IX in its simplest form?', null, '50:36 divided by 2 gives 25:18.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN34', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '25:19', false, 1), ('B', '25:18', true, 2), ('C', '18:25', false, 3), ('D', '26:18', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN34';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table shows the number of students in four classes of Tsirang HSS.
Class | Boys | Girls
Class IX | 28 | 56
Class X | 56 | 54
Class XI | 52 | 32
Class VII | 52 | 28
What is the ratio of girls to boys in Class X in its simplest form?', null, '54:56 divided by 2 gives 27:28.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN35', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '27:29', false, 1), ('B', '28:28', false, 2), ('C', '27:28', true, 3), ('D', '28:27', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN35';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table shows the number of students in four classes of Samtse HSS.
Class | Boys | Girls
Class XII | 58 | 44
Class XI | 46 | 22
Class IX | 52 | 50
Class X | 50 | 22
What is the ratio of girls to boys in Class XI in its simplest form?', null, '22:46 divided by 2 gives 11:23.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN36', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '23:11', false, 1), ('B', '11:24', false, 2), ('C', '11:23', true, 3), ('D', '12:23', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN36';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table shows the number of students in four classes of Pemagatshel HSS.
Class | Boys | Girls
Class XII | 58 | 50
Class IX | 28 | 20
Class XI | 28 | 44
Class X | 22 | 56
What is the ratio of girls to boys in Class IX in its simplest form?', null, '20:28 divided by 4 gives 5:7.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN37', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '5:7', true, 1), ('B', '7:5', false, 2), ('C', '5:8', false, 3), ('D', '6:7', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN37';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table shows the number of students in four classes of Haa HSS.
Class | Boys | Girls
Class VII | 30 | 44
Class VIII | 42 | 46
Class XII | 44 | 56
Class IX | 32 | 56
In which class is the share of girls highest?', null, 'Girls'' shares: Class VII 59.5%, Class VIII 52.3%, Class XII 56.0%, Class IX 63.6%; the highest is Class IX.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN38', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Class VII', false, 1), ('B', 'Class VIII', false, 2), ('C', 'Class IX', true, 3), ('D', 'Class XII', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN38';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table shows the number of students in four classes of Sarpang HSS.
Class | Boys | Girls
Class XI | 28 | 28
Class XII | 50 | 36
Class X | 56 | 28
Class VII | 24 | 58
In which class is the share of girls highest?', null, 'Girls'' shares: Class XI 50.0%, Class XII 41.9%, Class X 33.3%, Class VII 70.7%; the highest is Class VII.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN39', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Class VII', true, 1), ('B', 'Class XII', false, 2), ('C', 'Class X', false, 3), ('D', 'Class XI', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN39';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table shows the number of students in four classes of Gasa HSS.
Class | Boys | Girls
Class X | 48 | 48
Class XI | 48 | 54
Class IX | 20 | 44
Class VII | 24 | 40
In which class is the share of girls highest?', null, 'Girls'' shares: Class X 50.0%, Class XI 52.9%, Class IX 68.8%, Class VII 62.5%; the highest is Class IX.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN40', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Class VII', false, 1), ('B', 'Class IX', true, 2), ('C', 'Class XI', false, 3), ('D', 'Class X', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN40';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table shows the number of students in four classes of Wangdue HSS.
Class | Boys | Girls
Class X | 42 | 38
Class XII | 30 | 54
Class XI | 26 | 50
Class IX | 40 | 56
In which class is the share of girls highest?', null, 'Girls'' shares: Class X 47.5%, Class XII 64.3%, Class XI 65.8%, Class IX 58.3%; the highest is Class XI.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN41', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Class X', false, 1), ('B', 'Class IX', false, 2), ('C', 'Class XI', true, 3), ('D', 'Class XII', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN41';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. A pie chart shows how 500 students in a survey of favourite subjects (total) is shared: Mathematics 24%, English 26%, Science 12%, Dzongkha 18%, Social studies 20%. How many students does the Social studies share represent?', null, '20% of 500 = 100.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN42', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '87', false, 1), ('B', '110', false, 2), ('C', '125', false, 3), ('D', '100', true, 4)) as v(label, body, ok, pos) where me_q.key = 'BN42';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. A pie chart shows how 5000 Nu of a family''s monthly spending (in Nu) is shared: Food 20%, Books 5%, Uniform 15%, Transport 25%, Savings 35%. How many Nu does the Uniform share represent?', null, '15% of 5000 = 750.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN43', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '850', false, 1), ('B', '750', true, 2), ('C', '625', false, 3), ('D', '1000', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN43';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. A pie chart shows how 400 students in a survey of favourite subjects (total) is shared: Mathematics 26%, English 12%, Science 20%, Dzongkha 18%, Social studies 24%. How many students does the English share represent?', null, '12% of 400 = 48.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN44', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '38', false, 1), ('B', '68', false, 2), ('C', '56', false, 3), ('D', '48', true, 4)) as v(label, body, ok, pos) where me_q.key = 'BN44';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. A pie chart shows how 800 students in a survey of favourite subjects (total) is shared: Mathematics 30%, English 30%, Science 10%, Dzongkha 20%, Social studies 10%. How many students does the Science share represent?', null, '10% of 800 = 80.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN45', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '80', true, 1), ('B', '96', false, 2), ('C', '60', false, 3), ('D', '120', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN45';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. A pie chart shows how 5000 Nu of a family''s monthly spending (in Nu) is shared: Food 15%, Books 30%, Uniform 25%, Transport 10%, Savings 20%. How many Nu does the Savings share represent?', null, '20% of 5000 = 1000.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN46', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1000', true, 1), ('B', '1100', false, 2), ('C', '1250', false, 3), ('D', '875', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN46';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. A pie chart shows how 500 students in a survey of favourite subjects (total) is shared: Mathematics 10%, English 20%, Science 30%, Dzongkha 30%, Social studies 10%. How many students does the Mathematics share represent?', null, '10% of 500 = 50.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN47', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '37', false, 1), ('B', '60', false, 2), ('C', '75', false, 3), ('D', '50', true, 4)) as v(label, body, ok, pos) where me_q.key = 'BN47';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. A pie chart shows how 8000 Nu of a family''s monthly spending (in Nu) is shared: Food 15%, Books 5%, Uniform 35%, Transport 20%, Savings 25%. How many Nu does the Food share represent?', null, '15% of 8000 = 1200.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN48', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1000', false, 1), ('B', '1200', true, 2), ('C', '1360', false, 3), ('D', '1600', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN48';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. A pie chart shows how 600 students in a survey of favourite subjects (total) is shared: Mathematics 20%, English 15%, Science 15%, Dzongkha 20%, Social studies 30%. How many students does the Mathematics share represent?', null, '20% of 600 = 120.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN49', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '105', false, 1), ('B', '120', true, 2), ('C', '132', false, 3), ('D', '150', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN49';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. A pie chart shows how 500 students in a survey of favourite subjects (total) is shared: Mathematics 18%, English 24%, Science 20%, Dzongkha 26%, Social studies 12%. How many students does the Science share represent?', null, '20% of 500 = 100.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN50', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '125', false, 1), ('B', '100', true, 2), ('C', '87', false, 3), ('D', '110', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN50';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. A pie chart of a school''s time allocation shows: Mathematics 20%, English 10%, Science 30%, Dzongkha 30%, Social studies 10%. What is the central angle of the sector for Dzongkha?', null, '30% of 360 degrees = 108 degrees.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN51', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '90 degrees', false, 1), ('B', '120 degrees', false, 2), ('C', '108 degrees', true, 3), ('D', '126 degrees', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN51';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. A pie chart of a school''s time allocation shows: Mathematics 20%, English 26%, Science 12%, Dzongkha 18%, Social studies 24%. What is the central angle of the sector for Science?', null, '12% of 360 degrees = 43.2 degrees.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN52', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '36 degrees', false, 1), ('B', '43.2 degrees', true, 2), ('C', '48 degrees', false, 3), ('D', '61.2 degrees', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN52';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. A pie chart of a school''s time allocation shows: Food 5%, Books 25%, Uniform 35%, Transport 15%, Savings 20%. What is the central angle of the sector for Uniform?', null, '35% of 360 degrees = 126 degrees.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN53', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '144 degrees', false, 1), ('B', '105 degrees', false, 2), ('C', '140 degrees', false, 3), ('D', '126 degrees', true, 4)) as v(label, body, ok, pos) where me_q.key = 'BN53';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. A pie chart of a school''s time allocation shows: Mathematics 24%, English 18%, Science 12%, Dzongkha 20%, Social studies 26%. What is the central angle of the sector for Mathematics?', null, '24% of 360 degrees = 86.4 degrees.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN54', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '72 degrees', false, 1), ('B', '86.4 degrees', true, 2), ('C', '104.4 degrees', false, 3), ('D', '96 degrees', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN54';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. A pie chart of a school''s time allocation shows: Food 20%, Books 15%, Uniform 15%, Transport 30%, Savings 20%. What is the central angle of the sector for Transport?', null, '30% of 360 degrees = 108 degrees.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN55', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '90 degrees', false, 1), ('B', '120 degrees', false, 2), ('C', '126 degrees', false, 3), ('D', '108 degrees', true, 4)) as v(label, body, ok, pos) where me_q.key = 'BN55';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. Out of 2000 Grade X students, a pie chart shows the choice of elective: Food 26%, Books 18%, Uniform 24%, Transport 12%, Savings 20%. How many more students chose Food than Transport?', null, 'Difference of shares 14% of 2000 = 280.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN56', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '360', false, 1), ('B', '280', true, 2), ('C', '320', false, 3), ('D', '240', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN56';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. Out of 500 Grade X students, a pie chart shows the choice of elective: Food 20%, Books 10%, Uniform 15%, Transport 25%, Savings 30%. How many more students chose Savings than Transport?', null, 'Difference of shares 5% of 500 = 25.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN57', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '15', false, 1), ('B', '25', true, 2), ('C', '35', false, 3), ('D', '45', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN57';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. Out of 500 Grade X students, a pie chart shows the choice of elective: Mathematics 12%, English 8%, Science 28%, Dzongkha 20%, Social studies 32%. How many more students chose Mathematics than English?', null, 'Difference of shares 4% of 500 = 20.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN58', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '20', true, 1), ('B', '30', false, 2), ('C', '40', false, 3), ('D', '10', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN58';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. Out of 1000 Grade X students, a pie chart shows the choice of elective: Mathematics 32%, English 12%, Science 20%, Dzongkha 28%, Social studies 8%. How many more students chose Mathematics than Science?', null, 'Difference of shares 12% of 1000 = 120.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN59', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '120', true, 1), ('B', '160', false, 2), ('C', '140', false, 3), ('D', '100', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN59';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. Out of 1000 Grade X students, a pie chart shows the choice of elective: Mathematics 12%, English 26%, Science 18%, Dzongkha 24%, Social studies 20%. How many more students chose Social studies than Mathematics?', null, 'Difference of shares 8% of 1000 = 80.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN60', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '80', true, 1), ('B', '60', false, 2), ('C', '100', false, 3), ('D', '120', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN60';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table shows the Class XII results of three schools.
School | Students appeared | Pass percentage
Paro HSS | 120 | 50
Lhuentse HSS | 100 | 90
Gasa HSS | 100 | 70
How many students passed at Gasa HSS?', null, '70% of 100 = 70.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN61', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '64', false, 1), ('B', '80', false, 2), ('C', '74', false, 3), ('D', '70', true, 4)) as v(label, body, ok, pos) where me_q.key = 'BN61';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table shows the Class XII results of three schools.
School | Students appeared | Pass percentage
Trashigang HSS | 100 | 90
Samtse HSS | 60 | 65
Haa HSS | 80 | 65
How many students passed at Samtse HSS?', null, '65% of 60 = 39.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN62', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '43', false, 1), ('B', '33', false, 2), ('C', '49', false, 3), ('D', '39', true, 4)) as v(label, body, ok, pos) where me_q.key = 'BN62';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table shows the Class XII results of three schools.
School | Students appeared | Pass percentage
Sarpang HSS | 80 | 65
Gasa HSS | 80 | 70
Trashigang HSS | 120 | 85
How many students passed at Gasa HSS?', null, '70% of 80 = 56.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN63', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '60', false, 1), ('B', '56', true, 2), ('C', '50', false, 3), ('D', '66', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN63';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table shows the Class XII results of three schools.
School | Students appeared | Pass percentage
Punakha HSS | 200 | 85
Lhuentse HSS | 200 | 60
Dagana HSS | 120 | 60
How many students passed at Dagana HSS?', null, '60% of 120 = 72.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN64', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '66', false, 1), ('B', '72', true, 2), ('C', '76', false, 3), ('D', '82', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN64';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table shows the Class XII results of three schools.
School | Students appeared | Pass percentage
Samtse HSS | 50 | 70
Wangdue HSS | 150 | 50
Zhemgang HSS | 50 | 90
How many students passed at Wangdue HSS?', null, '50% of 150 = 75.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN65', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '79', false, 1), ('B', '75', true, 2), ('C', '69', false, 3), ('D', '85', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN65';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table shows the Class XII results of three schools.
School | Students appeared | Pass percentage
Chukha HSS | 60 | 60
Gasa HSS | 200 | 80
Samtse HSS | 80 | 95
Which school has the highest pass percentage?', null, 'The highest pass percentage is 95% at Samtse HSS.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN66', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Chukha HSS', false, 1), ('B', 'Gasa HSS', false, 2), ('C', 'Samtse HSS', true, 3), ('D', 'All have the same', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN66';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table shows the Class XII results of three schools.
School | Students appeared | Pass percentage
Sarpang HSS | 60 | 95
Lhuentse HSS | 200 | 80
Pemagatshel HSS | 150 | 50
Which school has the highest pass percentage?', null, 'The highest pass percentage is 95% at Sarpang HSS.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN67', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Sarpang HSS', true, 1), ('B', 'All have the same', false, 2), ('C', 'Lhuentse HSS', false, 3), ('D', 'Pemagatshel HSS', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN67';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table shows the Class XII results of three schools.
School | Students appeared | Pass percentage
Trashigang HSS | 200 | 50
Dagana HSS | 120 | 65
Haa HSS | 120 | 85
Which school has the highest pass percentage?', null, 'The highest pass percentage is 85% at Haa HSS.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN68', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Dagana HSS', false, 1), ('B', 'Trashigang HSS', false, 2), ('C', 'All have the same', false, 3), ('D', 'Haa HSS', true, 4)) as v(label, body, ok, pos) where me_q.key = 'BN68';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table shows the Class XII results of three schools.
School | Students appeared | Pass percentage
Punakha HSS | 40 | 60
Zhemgang HSS | 80 | 80
Tsirang HSS | 150 | 50
Which school has the highest pass percentage?', null, 'The highest pass percentage is 80% at Zhemgang HSS.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN69', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'All have the same', false, 1), ('B', 'Punakha HSS', false, 2), ('C', 'Zhemgang HSS', true, 3), ('D', 'Tsirang HSS', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN69';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table shows the Class XII results of three schools.
School | Students appeared | Pass percentage
Haa HSS | 60 | 85
Wangdue HSS | 80 | 75
Bumthang HSS | 40 | 90
Which school has the highest pass percentage?', null, 'The highest pass percentage is 90% at Bumthang HSS.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN70', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Wangdue HSS', false, 1), ('B', 'All have the same', false, 2), ('C', 'Haa HSS', false, 3), ('D', 'Bumthang HSS', true, 4)) as v(label, body, ok, pos) where me_q.key = 'BN70';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table shows the Class XII results of three schools.
School | Students appeared | Pass percentage
Haa HSS | 40 | 80
Dagana HSS | 80 | 65
Bumthang HSS | 120 | 65
What is the overall pass percentage of the three schools together (to one decimal place)?', null, 'Passed 162 of 240 students: 162/240 x 100 = 67.5%.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN71', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '70.5%', false, 1), ('B', '63.5%', false, 2), ('C', '67.5%', true, 3), ('D', '70%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN71';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table shows the Class XII results of three schools.
School | Students appeared | Pass percentage
Mongar HSS | 60 | 95
Zhemgang HSS | 150 | 50
Pemagatshel HSS | 40 | 75
What is the overall pass percentage of the three schools together (to one decimal place)?', null, 'Passed 162 of 250 students: 162/250 x 100 = 64.8%.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN72', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '60.8%', false, 1), ('B', '67.8%', false, 2), ('C', '73.3%', false, 3), ('D', '64.8%', true, 4)) as v(label, body, ok, pos) where me_q.key = 'BN72';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table shows the Class XII results of three schools.
School | Students appeared | Pass percentage
Punakha HSS | 100 | 50
Dagana HSS | 40 | 95
Chukha HSS | 60 | 80
What is the overall pass percentage of the three schools together (to one decimal place)?', null, 'Passed 136 of 200 students: 136/200 x 100 = 68%.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN73', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '71%', false, 1), ('B', '68%', true, 2), ('C', '75%', false, 3), ('D', '64%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN73';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table shows the Class XII results of three schools.
School | Students appeared | Pass percentage
Trashigang HSS | 100 | 70
Tsirang HSS | 200 | 90
Pemagatshel HSS | 100 | 60
What is the overall pass percentage of the three schools together (to one decimal place)?', null, 'Passed 310 of 400 students: 310/400 x 100 = 77.5%.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN74', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '77.5%', true, 1), ('B', '73.5%', false, 2), ('C', '73.3%', false, 3), ('D', '80.5%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN74';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table shows average daily attendance of a class.
Month | Attendance (%)
January | 95
February | 92
March | 94
April | 95
May | 83
June | 87
What is the average attendance over the six months?', null, 'Sum 546 / 6 = 91%.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN75', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '92.5%', false, 1), ('B', '94%', false, 2), ('C', '89%', false, 3), ('D', '91%', true, 4)) as v(label, body, ok, pos) where me_q.key = 'BN75';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table shows average daily attendance of a class.
Month | Attendance (%)
January | 96
February | 87
March | 83
April | 93
May | 84
June | 85
What is the average attendance over the six months?', null, 'Sum 528 / 6 = 88%.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN76', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '86%', false, 1), ('B', '88%', true, 2), ('C', '91%', false, 3), ('D', '89.5%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN76';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table shows average daily attendance of a class.
Month | Attendance (%)
January | 85
February | 83
March | 80
April | 96
May | 82
June | 84
What is the average attendance over the six months?', null, 'Sum 510 / 6 = 85%.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN77', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '83%', false, 1), ('B', '88%', false, 2), ('C', '86.5%', false, 3), ('D', '85%', true, 4)) as v(label, body, ok, pos) where me_q.key = 'BN77';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table shows average daily attendance of a class.
Month | Attendance (%)
January | 92
February | 81
March | 96
April | 84
May | 97
June | 93
What is the average attendance over the six months?', null, 'Sum 543 / 6 = 90.5%.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN78', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '88.5%', false, 1), ('B', '92%', false, 2), ('C', '90.5%', true, 3), ('D', '93.5%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN78';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table shows average daily attendance of a class.
Month | Attendance (%)
January | 83
February | 88
March | 80
April | 89
May | 92
June | 82
Between which two consecutive months was the fall in attendance greatest?', null, 'Changes are 5, -8, 9, 3, -10 points; the biggest fall is 10 points, May to June.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN79', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'March to April', false, 1), ('B', 'May to June', true, 2), ('C', 'January to February', false, 3), ('D', 'February to March', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN79';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table shows average daily attendance of a class.
Month | Attendance (%)
January | 97
February | 92
March | 92
April | 96
May | 94
June | 88
Between which two consecutive months was the fall in attendance greatest?', null, 'Changes are -5, 0, 4, -2, -6 points; the biggest fall is 6 points, May to June.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN80', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'May to June', true, 1), ('B', 'January to February', false, 2), ('C', 'February to March', false, 3), ('D', 'March to April', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN80';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table shows average daily attendance of a class.
Month | Attendance (%)
January | 96
February | 89
March | 97
April | 92
May | 82
June | 84
Between which two consecutive months was the fall in attendance greatest?', null, 'Changes are -7, 8, -5, -10, 2 points; the biggest fall is 10 points, April to May.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN81', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'April to May', true, 1), ('B', 'February to March', false, 2), ('C', 'January to February', false, 3), ('D', 'March to April', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN81';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table shows average daily attendance of a class.
Month | Attendance (%)
January | 89
February | 91
March | 84
April | 87
May | 88
June | 95
Between which two consecutive months was the fall in attendance greatest?', null, 'Changes are 2, -7, 3, 1, 7 points; the biggest fall is 7 points, February to March.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN82', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'February to March', true, 1), ('B', 'March to April', false, 2), ('C', 'April to May', false, 3), ('D', 'January to February', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN82';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table shows average daily attendance of a class.
Month | Attendance (%)
January | 96
February | 83
March | 90
April | 94
May | 96
June | 91
By how many percentage points did attendance change from January to June?', null, '91 - 96 = -5 percentage points, so June is 5 points lower than January.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN83', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '7 points lower', false, 1), ('B', '5 points higher', false, 2), ('C', '5 points lower', true, 3), ('D', '10 points lower', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN83';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table shows average daily attendance of a class.
Month | Attendance (%)
January | 80
February | 81
March | 95
April | 96
May | 95
June | 86
By how many percentage points did attendance change from January to June?', null, '86 - 80 = 6 percentage points, so June is 6 points higher than January.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN84', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '11 points higher', false, 1), ('B', '6 points lower', false, 2), ('C', '6 points higher', true, 3), ('D', '8 points higher', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN84';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. The table shows average daily attendance of a class.
Month | Attendance (%)
January | 85
February | 89
March | 85
April | 80
May | 94
June | 80
By how many percentage points did attendance change from January to June?', null, '80 - 85 = -5 percentage points, so June is 5 points lower than January.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN85', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '10 points lower', false, 1), ('B', '5 points lower', true, 2), ('C', '7 points lower', false, 3), ('D', '5 points higher', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN85';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. Paro Middle Secondary School has 465 students and 31 teachers. What is the student-teacher ratio?', null, '465 / 31 = 15, so the ratio is 15:1.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN86', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '25:1', false, 1), ('B', '20:1', false, 2), ('C', '10:1', false, 3), ('D', '15:1', true, 4)) as v(label, body, ok, pos) where me_q.key = 'BN86';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. Paro Middle Secondary School has 980 students and 28 teachers. What is the student-teacher ratio?', null, '980 / 28 = 35, so the ratio is 35:1.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN87', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '35:1', true, 1), ('B', '30:1', false, 2), ('C', '45:1', false, 3), ('D', '40:1', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN87';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. Trashigang Middle Secondary School has 550 students and 22 teachers. What is the student-teacher ratio?', null, '550 / 22 = 25, so the ratio is 25:1.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN88', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '20:1', false, 1), ('B', '35:1', false, 2), ('C', '30:1', false, 3), ('D', '25:1', true, 4)) as v(label, body, ok, pos) where me_q.key = 'BN88';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. Paro Middle Secondary School has 525 students and 21 teachers. What is the student-teacher ratio?', null, '525 / 21 = 25, so the ratio is 25:1.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN89', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '35:1', false, 1), ('B', '25:1', true, 2), ('C', '30:1', false, 3), ('D', '20:1', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN89';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. Chukha Middle Secondary School has 120 students and 8 teachers. What is the student-teacher ratio?', null, '120 / 8 = 15, so the ratio is 15:1.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN90', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '10:1', false, 1), ('B', '25:1', false, 2), ('C', '15:1', true, 3), ('D', '20:1', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN90';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. Pemagatshel Middle Secondary School has 180 students and 12 teachers. What is the student-teacher ratio?', null, '180 / 12 = 15, so the ratio is 15:1.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN91', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '20:1', false, 1), ('B', '15:1', true, 2), ('C', '25:1', false, 3), ('D', '10:1', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN91';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. A school has 720 students. The target is one teacher for every 40 students and the school has 13 teachers. How many more teachers are needed?', null, 'Teachers needed = 720/40 = 18; 18 - 13 = 5.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN92', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '4', false, 1), ('B', '5', true, 2), ('C', '7', false, 3), ('D', '6', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN92';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. A school has 480 students. The target is one teacher for every 40 students and the school has 9 teachers. How many more teachers are needed?', null, 'Teachers needed = 480/40 = 12; 12 - 9 = 3.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN93', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '3', true, 1), ('B', '4', false, 2), ('C', '2', false, 3), ('D', '5', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN93';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. A school has 360 students. The target is one teacher for every 40 students and the school has 4 teachers. How many more teachers are needed?', null, 'Teachers needed = 360/40 = 9; 9 - 4 = 5.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN94', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '7', false, 1), ('B', '4', false, 2), ('C', '6', false, 3), ('D', '5', true, 4)) as v(label, body, ok, pos) where me_q.key = 'BN94';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. A school has 360 students. The target is one teacher for every 40 students and the school has 5 teachers. How many more teachers are needed?', null, 'Teachers needed = 360/40 = 9; 9 - 5 = 4.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN95', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '5', false, 1), ('B', '6', false, 2), ('C', '3', false, 3), ('D', '4', true, 4)) as v(label, body, ok, pos) where me_q.key = 'BN95';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. A district has 50 teachers by qualification: B.Ed. 60%, PGDE 25%, M.Ed. 10%, others 5%. How many teachers hold the B.Ed. qualification?', null, '60% of 50 = 30.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN96', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '32', false, 1), ('B', '35', false, 2), ('C', '27', false, 3), ('D', '30', true, 4)) as v(label, body, ok, pos) where me_q.key = 'BN96';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. A district has 40 teachers by qualification: B.Ed. 50%, PGDE 25%, M.Ed. 10%, others 15%. How many teachers hold the B.Ed. qualification?', null, '50% of 40 = 20.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN97', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '22', false, 1), ('B', '20', true, 2), ('C', '18', false, 3), ('D', '24', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN97';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. A district has 120 teachers by qualification: B.Ed. 65%, PGDE 20%, M.Ed. 5%, others 10%. How many teachers hold the B.Ed. qualification?', null, '65% of 120 = 78.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN98', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '84', false, 1), ('B', '78', true, 2), ('C', '72', false, 3), ('D', '90', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN98';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. A district has 40 teachers by qualification: B.Ed. 50%, PGDE 20%, M.Ed. 10%, others 20%. How many teachers hold the PGDE qualification?', null, '20% of 40 = 8.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN99', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '6', false, 1), ('B', '12', false, 2), ('C', '10', false, 3), ('D', '8', true, 4)) as v(label, body, ok, pos) where me_q.key = 'BN99';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. 5 students scored these marks in a test: 37, 71, 66, 78, 61. What is the mean mark?', null, 'Sum 313 / 5 = 62.6.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN100', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '62.6', true, 1), ('B', '59.6', false, 2), ('C', '64.6', false, 3), ('D', '67.1', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN100';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. 5 students scored these marks in a test: 37, 65, 41, 81, 69. What is the mean mark?', null, 'Sum 293 / 5 = 58.6.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN101', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '55.6', false, 1), ('B', '58.6', true, 2), ('C', '60.6', false, 3), ('D', '63.1', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN101';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. 5 students scored these marks in a test: 79, 65, 86, 36, 41. What is the mean mark?', null, 'Sum 307 / 5 = 61.4.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN102', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '61.4', true, 1), ('B', '58.4', false, 2), ('C', '63.4', false, 3), ('D', '65.9', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN102';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. 7 students scored these marks in a test: 91, 73, 82, 68, 94, 81, 71. What is the mean mark?', null, 'Sum 560 / 7 = 80.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN103', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '80', true, 1), ('B', '84.5', false, 2), ('C', '77', false, 3), ('D', '82', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN103';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. A teacher records these marks: 56, 57, 83, 84, 92. What is the median mark?', null, 'Arranged in order: 56, 57, 83, 84, 92; the middle value is 83.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN104', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '84', false, 1), ('B', '57', false, 2), ('C', '83', true, 3), ('D', '74', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN104';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. A teacher records these marks: 65, 93, 73, 69, 91. What is the median mark?', null, 'Arranged in order: 65, 69, 73, 91, 93; the middle value is 73.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN105', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '73', true, 1), ('B', '78', false, 2), ('C', '91', false, 3), ('D', '69', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN105';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. A teacher records these marks: 93, 42, 48, 43, 57. What is the median mark?', null, 'Arranged in order: 42, 43, 48, 57, 93; the middle value is 48.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN106', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '56', false, 1), ('B', '48', true, 2), ('C', '57', false, 3), ('D', '43', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN106';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. A teacher records these marks: 40, 31, 30, 36, 70, 72, 87. What is the median mark?', null, 'Arranged in order: 30, 31, 36, 40, 70, 72, 87; the middle value is 40.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN107', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '70', false, 1), ('B', '52', false, 2), ('C', '40', true, 3), ('D', '36', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN107';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. Marks scored by a group of students: 70, 44, 37, 32, 45, 45. What is the mode?', null, '45 appears twice; every other mark appears once.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN108', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '44', false, 1), ('B', '37', false, 2), ('C', '45', true, 3), ('D', '70', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN108';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. Marks scored by a group of students: 41, 38, 86, 86, 76, 62. What is the mode?', null, '86 appears twice; every other mark appears once.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN109', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '86', true, 1), ('B', '38', false, 2), ('C', '41', false, 3), ('D', '76', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN109';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. Marks scored by a group of students: 33, 34, 94, 52, 63, 92, 48, 34. What is the mode?', null, '34 appears twice; every other mark appears once.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN110', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '33', false, 1), ('B', '34', true, 2), ('C', '94', false, 3), ('D', '52', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN110';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. Marks scored by a group of students: 77, 85, 50, 80, 55. What is the range of the marks?', null, 'Highest 85 minus lowest 50 = 35.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN111', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '35', true, 1), ('B', '40', false, 2), ('C', '45', false, 3), ('D', '29', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN111';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. Marks scored by a group of students: 68, 85, 93, 40, 65. What is the range of the marks?', null, 'Highest 93 minus lowest 40 = 53.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN112', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '58', false, 1), ('B', '53', true, 2), ('C', '63', false, 3), ('D', '47', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN112';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. Marks scored by a group of students: 65, 86, 35, 83, 60, 38, 61. What is the range of the marks?', null, 'Highest 86 minus lowest 35 = 51.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN113', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '61', false, 1), ('B', '51', true, 2), ('C', '45', false, 3), ('D', '56', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN113';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. A school''s annual budget is Nu 8,000,000. It is spent as: salaries 60%, books and materials 10%, repairs 10%; the rest is kept as reserve. How much is spent on repairs?', null, '10% of 8,000,000 = 800,000.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN114', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Nu 640,000', false, 1), ('B', 'Nu 400,000', false, 2), ('C', 'Nu 800,000', true, 3), ('D', 'Nu 1,200,000', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN114';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. A school''s annual budget is Nu 5,000,000. It is spent as: salaries 50%, books and materials 15%, repairs 10%; the rest is kept as reserve. How much is spent on books and materials?', null, '15% of 5,000,000 = 750,000.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN115', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Nu 750,000', true, 1), ('B', 'Nu 650,000', false, 2), ('C', 'Nu 375,000', false, 3), ('D', 'Nu 1,000,000', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN115';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. A school''s annual budget is Nu 8,000,000. It is spent as: salaries 50%, books and materials 15%, repairs 5%; the rest is kept as reserve. How much is spent on salaries?', null, '50% of 8,000,000 = 4,000,000.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN116', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Nu 3,840,000', false, 1), ('B', 'Nu 2,000,000', false, 2), ('C', 'Nu 4,000,000', true, 3), ('D', 'Nu 4,400,000', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN116';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. A school''s annual budget is Nu 1,200,000. It is spent as: salaries 60%, books and materials 10%, repairs 10%; the rest is kept as reserve. How much is spent on repairs?', null, '10% of 1,200,000 = 120,000.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN117', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Nu 60,000', false, 1), ('B', 'Nu 120,000', true, 2), ('C', 'Nu 180,000', false, 3), ('D', 'Nu 96,000', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN117';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. A school''s annual budget is Nu 4,000,000. Salaries take 50%, books 20% and repairs 10%; the rest is reserve. What is the reserve in Nu?', null, 'Reserve share = 100 - 80 = 20%; 20% of 4,000,000 = 800,000.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN118', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Nu 1,000,000', false, 1), ('B', 'Nu 3,200,000', false, 2), ('C', 'Nu 600,000', false, 3), ('D', 'Nu 800,000', true, 4)) as v(label, body, ok, pos) where me_q.key = 'BN118';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. A school''s annual budget is Nu 2,000,000. Salaries take 40%, books 20% and repairs 15%; the rest is reserve. What is the reserve in Nu?', null, 'Reserve share = 100 - 75 = 25%; 25% of 2,000,000 = 500,000.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN119', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Nu 400,000', false, 1), ('B', 'Nu 600,000', false, 2), ('C', 'Nu 1,500,000', false, 3), ('D', 'Nu 500,000', true, 4)) as v(label, body, ok, pos) where me_q.key = 'BN119';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. A school''s annual budget is Nu 2,000,000. Salaries take 55%, books 10% and repairs 15%; the rest is reserve. What is the reserve in Nu?', null, 'Reserve share = 100 - 80 = 20%; 20% of 2,000,000 = 400,000.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN120', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Nu 1,600,000', false, 1), ('B', 'Nu 500,000', false, 2), ('C', 'Nu 400,000', true, 3), ('D', 'Nu 300,000', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN120';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. Enrolment in a school (illustrative): 2020 - 300, 2021 - 330, 2022 - 363, 2023 - 399. Which statement describes the trend best?', null, '330/300 = 1.1, 363/330 = 1.1: each year is about 10% higher; the rise is not a constant 30.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN121', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Enrolment stayed constant.', false, 1), ('B', 'Enrolment fell every year.', false, 2), ('C', 'Enrolment rose each year by about 10%.', true, 3), ('D', 'Enrolment doubled in two years.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN121';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. Test results in two classes (illustrative): Class A mean 62, range 20; Class B mean 62, range 45. Which statement is correct?', null, 'The means are equal; the larger range of B shows more spread.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN122', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Class B''s marks are more spread out than Class A''s.', true, 1), ('B', 'Class A''s marks are more spread out.', false, 2), ('C', 'Class B did better on average.', false, 3), ('D', 'Class A did better on average.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN122';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. Number of library books borrowed in a week (illustrative): Mon 40, Tue 52, Wed 38, Thu 70, Fri 25. On which day was borrowing highest?', null, '70 is the largest value, on Thursday.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN123', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Tuesday', false, 1), ('B', 'Wednesday', false, 2), ('C', 'Monday', false, 3), ('D', 'Thursday', true, 4)) as v(label, body, ok, pos) where me_q.key = 'BN123';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. A school''s students: 55% walk, 25% take a bus, 20% are boarders (illustrative). Which statement is true?', null, '55% is more than half.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN124', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Walkers are fewer than bus users.', false, 1), ('B', 'More than half of the students walk.', true, 2), ('C', 'Boarders are the largest group.', false, 3), ('D', 'Nobody takes a bus.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN124';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative data. Girls'' share in Class XII over four years (illustrative): 2021 - 44%, 2022 - 47%, 2023 - 51%, 2024 - 54%. What does the data show?', null, 'Each value is higher than the one before.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'BN125', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The share of girls has fallen every year.', false, 1), ('B', 'The share of girls has risen every year.', true, 2), ('C', 'The share stayed the same.', false, 3), ('D', 'Girls were the majority in 2021.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'BN125';
commit;

-- ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'teacher-aptitude'), 'general-awareness', 'General awareness' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'teacher-aptitude'), 'problem-solving', 'Problem solving' on conflict (subject_id, slug) do nothing;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A school has 640 students and 35% of them are in the primary classes. How many students are not in the primary classes?', null, '35% of 640 = 224 are primary; 640 - 224 = 416 are not.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C001', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '444', false, 1), ('B', '432', false, 2), ('C', '224', false, 3), ('D', '416', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C001';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The price of a school bag went up from Nu 800 to Nu 920. What is the percentage increase?', null, 'Increase 120; 120/800 = 15%.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C002', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '12%', false, 1), ('B', '16%', false, 2), ('C', '15%', true, 3), ('D', '14.5%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C002';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'After a 12% discount a calculator costs Nu 1,320. What was the marked price?', null, '88% of the marked price = 1,320, so marked price = 1,320/0.88 = 1,500.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C003', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Nu 1,478', false, 1), ('B', 'Nu 1,560', false, 2), ('C', 'Nu 1,500', true, 3), ('D', 'Nu 1,452', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C003';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In an election for school captain, Dechen got 45% of the votes and Tashi got 35%. The remaining 80 votes were cast for Kinga. How many votes were cast in all?', null, 'Kinga got 100 - 45 - 35 = 20%; 20% of total = 80, so total = 400.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C004', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '400', true, 1), ('B', '450', false, 2), ('C', '320', false, 3), ('D', '360', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C004';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A town''s population rose by 10% in one year and by 20% in the next year. The total rise over the two years is', null, '1.10 x 1.20 = 1.32, a 32% rise.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C005', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '32%', true, 1), ('B', '34%', false, 2), ('C', '31%', false, 3), ('D', '30%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C005';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A student scored 72 out of 90 in Mathematics. What percentage is this?', null, '72/90 = 0.8 = 80%.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C006', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '72%', false, 1), ('B', '80%', true, 2), ('C', '75%', false, 3), ('D', '82%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C006';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If 25% of a number is 18 more than 10% of the same number, what is the number?', null, '0.25x - 0.10x = 18, 0.15x = 18, x = 120.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C007', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '72', false, 1), ('B', '90', false, 2), ('C', '120', true, 3), ('D', '180', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C007';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The length of a rectangle is increased by 20% and its breadth is decreased by 20%. The area of the rectangle', null, '1.2 x 0.8 = 0.96 of the old area, a 4% decrease.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C008', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'decreases by 2%', false, 1), ('B', 'decreases by 4%', true, 2), ('C', 'increases by 4%', false, 3), ('D', 'stays the same', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C008';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A teacher marks a test out of 50. Pema got 80% of the marks and Sonam got 6 marks fewer than Pema. What percentage did Sonam get?', null, 'Pema 40; Sonam 34; 34/50 = 68%.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C009', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '68%', true, 1), ('B', '62%', false, 2), ('C', '70%', false, 3), ('D', '74%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C009';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a school of 500 students, 60% walk to school and 15% of the remaining students come by bus. How many students come by bus?', null, 'Walking 300; remaining 200; 15% of 200 = 30.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C010', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '45', false, 1), ('B', '75', false, 2), ('C', '60', false, 3), ('D', '30', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C010';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Nu 4,500 is shared between Karma and Lhamo in the ratio 7:8. How much does Lhamo get?', null, '8/15 of 4,500 = 2,400.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C011', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Nu 2,400', true, 1), ('B', 'Nu 2,250', false, 2), ('C', 'Nu 2,700', false, 3), ('D', 'Nu 2,100', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C011';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The ratio of boys to girls in a hostel is 5:3. If there are 48 more boys than girls, how many students live in the hostel?', null, '2 parts = 48, so 1 part = 24; 8 parts = 192.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C012', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '192', true, 1), ('B', '144', false, 2), ('C', '96', false, 3), ('D', '240', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C012';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A 40-litre mixture has milk and water in the ratio 3:1. How much water must be added to make the ratio 3:2?', null, 'Milk 30 L, water 10 L. For 3:2 water must be 20 L, so 10 L is added.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C013', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '8 litres', false, 1), ('B', '15 litres', false, 2), ('C', '10 litres', true, 3), ('D', '5 litres', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C013';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If a : b = 3 : 4 and b : c = 6 : 5, what is a : c?', null, 'a:b:c = 9:12:10 (make b equal to 12), so a:c = 9:10.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C014', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '9 : 10', true, 1), ('B', '18 : 20 : 5', false, 2), ('C', '4 : 5', false, 3), ('D', '3 : 5', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C014';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The cost of 12 notebooks is Nu 288. What is the cost of 20 such notebooks?', null, 'One notebook costs 24; 20 x 24 = 480.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C015', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Nu 576', false, 1), ('B', 'Nu 480', true, 2), ('C', 'Nu 460', false, 3), ('D', 'Nu 384', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C015';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Nu 150 is divided among three students so that their shares are in the proportion 2:3:5. How many ngultrum does the student with the biggest share receive?', null, 'One part = 15; 5 x 15 = 75 (ngultrum).', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C016', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '50', false, 1), ('B', '45', false, 2), ('C', '75', true, 3), ('D', '30', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C016';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A map uses a scale of 1 cm : 5 km. Two towns are 7.5 cm apart on the map. What is the real distance between them?', null, '7.5 x 5 = 37.5 km.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C017', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '12.5 km', false, 1), ('B', '35 km', false, 2), ('C', '37.5 km', true, 3), ('D', '75 km', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C017';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The salaries of two teachers are in the ratio 4:5. If each gets an increase of Nu 2,000, the ratio becomes 5:6. What is the first teacher''s original salary?', null, '(4k+2000)/(5k+2000) = 5/6 gives 24k + 12000 = 25k + 10000, so k = 2000 and the first salary is 8,000.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C018', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Nu 12,000', false, 1), ('B', 'Nu 8,000', true, 2), ('C', 'Nu 10,000', false, 3), ('D', 'Nu 6,000', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C018';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A recipe for 6 people needs 450 g of rice. How much rice is needed for 10 people?', null, '450/6 = 75 g each; 75 x 10 = 750 g.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C019', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '600 g', false, 1), ('B', '675 g', false, 2), ('C', '900 g', false, 3), ('D', '750 g', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C019';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A can finish a job in 15 days and B in 10 days. Working together, in how many days can they finish it?', null, '1/15 + 1/10 = 1/6 of the job a day.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C020', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '5 days', false, 1), ('B', '7.5 days', false, 2), ('C', '6 days', true, 3), ('D', '12.5 days', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C020';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '8 workers can build a wall in 15 days. How many days will 10 workers take to build the same wall?', null, '8 x 15 = 120 worker-days; 120/10 = 12.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C021', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '12 days', true, 1), ('B', '18.75 days', false, 2), ('C', '14 days', false, 3), ('D', '10 days', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C021';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A tank is filled by one pipe in 6 hours and emptied by another in 12 hours. If both are opened together, how long will the empty tank take to fill?', null, '1/6 - 1/12 = 1/12 per hour.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C022', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '12 hours', true, 1), ('B', '18 hours', false, 2), ('C', '9 hours', false, 3), ('D', '8 hours', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C022';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A can do a piece of work in 12 days. After working for 4 days he leaves, and B finishes the rest in 10 days. How long would B take to do the whole work alone?', null, 'A did 4/12 = 1/3; B did 2/3 in 10 days, so the whole takes 15 days.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C023', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '15 days', true, 1), ('B', '12 days', false, 2), ('C', '20 days', false, 3), ('D', '18 days', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C023';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Two typists can type a report in 6 hours when working together. The first alone can type it in 10 hours. How long will the second take alone?', null, '1/6 - 1/10 = 1/15.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C024', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '4 hours', false, 1), ('B', '16 hours', false, 2), ('C', '12 hours', false, 3), ('D', '15 hours', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C024';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If 6 teachers can mark 360 answer scripts in 5 days, how many scripts can 9 teachers mark in 4 days at the same rate?', null, 'One teacher marks 12 a day; 9 x 4 x 12 = 432.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C025', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '480', false, 1), ('B', '432', true, 2), ('C', '540', false, 3), ('D', '300', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C025';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A can do a job in 20 days and B in 30 days. They work together for 6 days and then A leaves. How many more days does B need to finish the job?', null, 'In 6 days they finish 6 x (1/20 + 1/30) = 1/2 of the job; B takes 15 days for the other half.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C026', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '15 days', true, 1), ('B', '12 days', false, 2), ('C', '9 days', false, 3), ('D', '10 days', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C026';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A school hall can be cleaned by 5 students in 3 hours. How many students are needed to clean it in 1 hour 30 minutes?', null, 'Inverse proportion: 5 x 3 = 15 student-hours; 15/1.5 = 10.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C027', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '10', true, 1), ('B', '7.5', false, 2), ('C', '15', false, 3), ('D', '8', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C027';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A cistern has two taps that fill it in 20 minutes and 30 minutes. Both are opened, but after 6 minutes the first tap is closed. How many more minutes does the second tap need to fill the cistern?', null, 'In 6 min: 6(1/20 + 1/30) = 1/2 filled; the second tap needs 15 min for the other half.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C028', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '18 minutes', false, 1), ('B', '10 minutes', false, 2), ('C', '12 minutes', false, 3), ('D', '15 minutes', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C028';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A mason builds 3/5 of a boundary wall in 12 days. At this rate, how many more days does he need to finish the wall?', null, '3/5 takes 12 days, so 1/5 takes 4 days; the remaining 2/5 takes 8 days.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C029', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '7.2 days', false, 1), ('B', '8 days', true, 2), ('C', '10 days', false, 3), ('D', '6 days', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C029';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A bus travels 150 km in 2.5 hours. At the same speed, how far will it travel in 4 hours?', null, 'Speed 60 km/h; 60 x 4 = 240.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C030', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '240 km', true, 1), ('B', '250 km', false, 2), ('C', '225 km', false, 3), ('D', '200 km', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C030';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A student walks to school at 4 km/h and returns at 6 km/h by the same route. What is the average speed for the round trip?', null, '2 x 4 x 6/(4 + 6) = 4.8.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C031', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '5.2 km/h', false, 1), ('B', '4.5 km/h', false, 2), ('C', '4.8 km/h', true, 3), ('D', '5 km/h', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C031';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A train 180 m long passes a platform 270 m long in 30 seconds. What is the speed of the train in km/h?', null, '450 m in 30 s = 15 m/s = 54 km/h.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C032', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '60 km/h', false, 1), ('B', '54 km/h', true, 2), ('C', '48 km/h', false, 3), ('D', '45 km/h', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C032';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Two cars start at the same time from towns 300 km apart and drive towards each other at 55 km/h and 45 km/h. After how many hours do they meet?', null, 'Closing speed 100 km/h; 300/100 = 3.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C033', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2.5 hours', false, 1), ('B', '3 hours', true, 2), ('C', '4 hours', false, 3), ('D', '3.5 hours', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C033';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A man covers a certain distance in 8 hours at 12 km/h. At what speed must he travel to cover it in 6 hours?', null, 'Distance 96 km; 96/6 = 16.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C034', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '14 km/h', false, 1), ('B', '18 km/h', false, 2), ('C', '15 km/h', false, 3), ('D', '16 km/h', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C034';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A cyclist rides 18 km in the first hour and 22 km in the second hour. What is his average speed over the two hours?', null, '40 km in 2 hours.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C035', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '18 km/h', false, 1), ('B', '22 km/h', false, 2), ('C', '21 km/h', false, 3), ('D', '20 km/h', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C035';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Thimphu and Wangdue Phodrang are about 70 km apart by road. A taxi leaves Thimphu at 8:15 am and averages 40 km/h. At what time does it reach Wangdue Phodrang?', null, '70/40 = 1.75 h = 1 h 45 min; 8:15 + 1:45 = 10:00.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C036', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '10:15 am', false, 1), ('B', '10:00 am', true, 2), ('C', '9:30 am', false, 3), ('D', '9:45 am', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C036';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A runner completes 3 laps of a 400 m track in 6 minutes. What is his speed in km/h?', null, '1,200 m in 6 min = 200 m/min = 12 km/h.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C037', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '10 km/h', false, 1), ('B', '12 km/h', true, 2), ('C', '14.4 km/h', false, 3), ('D', '8 km/h', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C037';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A boat goes 24 km downstream in 2 hours and returns upstream in 3 hours. What is the speed of the boat in still water?', null, 'Downstream 12, upstream 8; still-water speed = (12 + 8)/2 = 10.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C038', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '10 km/h', true, 1), ('B', '8 km/h', false, 2), ('C', '12 km/h', false, 3), ('D', '2 km/h', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C038';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Two trains of lengths 100 m and 140 m run in opposite directions at 36 km/h and 54 km/h. How many seconds do they take to pass each other completely?', null, 'Relative speed 90 km/h = 25 m/s; 240/25 = 9.6.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C039', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '12 seconds', false, 1), ('B', '9.6 seconds', true, 2), ('C', '6.4 seconds', false, 3), ('D', '8 seconds', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C039';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The average mark of 5 students is 62. A sixth student scores 80. What is the new average of the six students?', null, 'Total 310 + 80 = 390; 390/6 = 65.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C040', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '62', false, 1), ('B', '65', true, 2), ('C', '68', false, 3), ('D', '71', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C040';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The mean of five numbers is 24. If one number is removed, the mean of the remaining four is 22. What number was removed?', null, '120 - 88 = 32.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C041', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '34', false, 1), ('B', '32', true, 2), ('C', '30', false, 3), ('D', '24', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C041';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The average age of 11 players in a football team is 22 years. When the coach''s age is included, the average rises to 23 years. How old is the coach?', null, '12 x 23 - 11 x 22 = 276 - 242 = 34.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C042', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '36 years', false, 1), ('B', '32 years', false, 2), ('C', '30 years', false, 3), ('D', '34 years', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C042';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Seven whole numbers follow one another and their mean is 20. Find the biggest of the seven.', null, 'The middle number is 20, so they run 17 to 23.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C043', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '20', false, 1), ('B', '26', false, 2), ('C', '22', false, 3), ('D', '23', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C043';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The average height of 30 students in a class is 150 cm. If the teacher''s height of 180 cm is included, what is the new average to the nearest 0.1 cm?', null, '(4500 + 180)/31 = 150.97, about 151.0 cm.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C044', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '152.0 cm', false, 1), ('B', '151.9 cm', false, 2), ('C', '150.5 cm', false, 3), ('D', '151.0 cm', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C044';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A cricketer has an average of 40 runs in 10 innings. How many runs must he score in the 11th innings to raise his average to 42?', null, '11 x 42 - 400 = 462 - 400 = 62.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C045', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '62', true, 1), ('B', '60', false, 2), ('C', '52', false, 3), ('D', '64', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C045';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The average of 4 numbers is 15. The first two have an average of 12 and the third number is 18. What is the fourth number?', null, 'Total 60; 24 + 18 = 42; 60 - 42 = 18.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C046', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '15', false, 1), ('B', '16', false, 2), ('C', '18', true, 3), ('D', '20', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C046';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Marks of a student in four tests are 68, 74, 80 and 70. What must she score in the fifth test to have an average of exactly 75?', null, '5 x 75 = 375; 375 - 292 = 83.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C047', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '85', false, 1), ('B', '83', true, 2), ('C', '80', false, 3), ('D', '75', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C047';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The mean of the data 3, 7, 8, 12, x is 9. What is the median of the data?', null, 'Total 45, so x = 15; the data 3, 7, 8, 12, 15 has median 8.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C048', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '9', false, 1), ('B', '7', false, 2), ('C', '8', true, 3), ('D', '12', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C048';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a class of 20 students the average score is 54. The boys'' average is 50 and the girls'' average is 60. How many girls are there?', null, '50b + 60g = 1080 with b + g = 20: 10g = 80, g = 8.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C049', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '6', false, 1), ('B', '8', true, 2), ('C', '10', false, 3), ('D', '12', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C049';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Solve the equation 5x - 7 = 3x + 9 for x.', null, '2x = 16.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C050', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '6', false, 1), ('B', '8', true, 2), ('C', '16', false, 3), ('D', '1', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C050';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If x + 1/x = 5, what is the value of x^2 + 1/x^2?', null, 'Square both sides: x^2 + 2 + 1/x^2 = 25.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C051', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '25', false, 1), ('B', '21', false, 2), ('C', '23', true, 3), ('D', '27', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C051';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The sum of two numbers is 42 and their difference is 8. What is the product of the numbers?', null, 'The numbers are 25 and 17; 25 x 17 = 425.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C052', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '336', false, 1), ('B', '441', false, 2), ('C', '425', true, 3), ('D', '400', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C052';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If (x + 3)(x - 3) = 55, then x^2 equals', null, 'x^2 - 9 = 55.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C053', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '55', false, 1), ('B', '52', false, 2), ('C', '58', false, 3), ('D', '64', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C053';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If a - b = 4 and ab = 12, what is the value of a^2 + b^2?', null, '(a - b)^2 + 2ab = 16 + 24.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C054', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '28', false, 1), ('B', '52', false, 2), ('C', '40', true, 3), ('D', '16', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C054';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The sum of three consecutive even numbers is 78. What is the smallest of them?', null, 'The middle one is 26, so they are 24, 26, 28.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C055', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '20', false, 1), ('B', '24', true, 2), ('C', '26', false, 3), ('D', '22', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C055';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A number is doubled and then 9 is subtracted. The result is 3 less than the original number. What is the number?', null, '2n - 9 = n - 3, n = 6.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C056', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '12', false, 1), ('B', '6', true, 2), ('C', '3', false, 3), ('D', '-6', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C056';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Expand and simplify: (a + 2)^2 - (a - 2)^2.', null, '(a^2 + 4a + 4) - (a^2 - 4a + 4) = 8a.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C057', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '4a', false, 1), ('B', '8', false, 2), ('C', '2a^2 + 8', false, 3), ('D', '8a', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C057';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The perimeter of a rectangle is 56 cm and its length is 4 cm more than its breadth. What is its area?', null, '2(2b + 4) = 56 gives b = 12, l = 16; area 192.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C058', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '196 cm^2', false, 1), ('B', '180 cm^2', false, 2), ('C', '192 cm^2', true, 3), ('D', '204 cm^2', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C058';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Two angles of a triangle are 47 degrees and 68 degrees. What is the third angle?', null, '180 - 115 = 65.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C059', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '65 degrees', true, 1), ('B', '115 degrees', false, 2), ('C', '55 degrees', false, 3), ('D', '75 degrees', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C059';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The area of a circle is 154 cm^2. Taking pi = 22/7, what is its circumference?', null, 'r^2 = 49, r = 7; 2 x 22/7 x 7 = 44.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C060', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '22 cm', false, 1), ('B', '88 cm', false, 2), ('C', '14 cm', false, 3), ('D', '44 cm', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C060';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A rectangular classroom is 9 m long, 7 m wide and 3.5 m high. What is the volume of air in it?', null, '9 x 7 x 3.5 = 220.5.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C061', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '63 m^3', false, 1), ('B', '220.5 m^3', true, 2), ('C', '441 m^3', false, 3), ('D', '110.25 m^3', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C061';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The sides of a right-angled triangle containing the right angle are 9 cm and 12 cm. What is the length of the hypotenuse?', null, '81 + 144 = 225.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C062', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '16 cm', false, 1), ('B', '14 cm', false, 2), ('C', '21 cm', false, 3), ('D', '15 cm', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C062';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the area of a trapezium whose parallel sides are 12 cm and 18 cm and whose height is 8 cm?', null, '(12 + 18)/2 x 8.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C063', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '240 cm^2', false, 1), ('B', '120 cm^2', true, 2), ('C', '144 cm^2', false, 3), ('D', '96 cm^2', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C063';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A cylindrical water tank has a base radius of 7 cm and a height of 20 cm. Taking pi = 22/7, how many litres of water can it hold?', null, 'Volume = 22/7 x 49 x 20 = 3,080 cm^3 = 3.08 litres.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C064', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1.54 litres', false, 1), ('B', '3.08 litres', true, 2), ('C', '30.8 litres', false, 3), ('D', '0.308 litres', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C064';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Each interior angle of a regular polygon is 135 degrees. How many sides does the polygon have?', null, 'Exterior angle 45 degrees; 360/45 = 8.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C065', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '12', false, 1), ('B', '8', true, 2), ('C', '10', false, 3), ('D', '6', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C065';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The diagonal of a square is 10 cm. What is the area of the square?', null, 'Area = diagonal^2/2 = 100/2.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C066', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '25 cm^2', false, 1), ('B', '50 cm^2', true, 2), ('C', '100 cm^2', false, 3), ('D', '70.7 cm^2', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C066';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A square field has a perimeter of 120 m. A path 2 m wide runs inside along its four sides. What is the area of the path?', null, 'Side 30; inner side 26; 900 - 676 = 224.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C067', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '200 m^2', false, 1), ('B', '240 m^2', false, 2), ('C', '224 m^2', true, 3), ('D', '256 m^2', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C067';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a triangle ABC, AB = AC and the angle at A is 40 degrees. What is the angle at B?', null, '(180 - 40)/2 = 70.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C068', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '40 degrees', false, 1), ('B', '70 degrees', true, 2), ('C', '60 degrees', false, 3), ('D', '80 degrees', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C068';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A cube has a total surface area of 150 cm^2. What is its volume?', null, '6s^2 = 150, s = 5, V = 125.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C069', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '216 cm^3', false, 1), ('B', '150 cm^3', false, 2), ('C', '125 cm^3', true, 3), ('D', '25 cm^3', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C069';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The radius of a circle is doubled. By what factor does its area increase?', null, 'Area is proportional to r^2.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C070', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '16', false, 1), ('B', '4', true, 2), ('C', '8', false, 3), ('D', '2', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C070';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A ladder 13 m long leans against a wall and its foot is 5 m from the wall. How high up the wall does it reach?', null, 'sqrt(169 - 25) = 12.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C071', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '10 m', false, 1), ('B', '8 m', false, 2), ('C', '18 m', false, 3), ('D', '12 m', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C071';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The angles of a quadrilateral are in the ratio 2:3:3:4. What is the largest angle?', null, 'The angles add up to 360: 12 parts of 30; 4 x 30 = 120.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C072', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '150 degrees', false, 1), ('B', '120 degrees', true, 2), ('C', '100 degrees', false, 3), ('D', '90 degrees', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C072';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A wire in the shape of a square of side 11 cm is bent into a circle. Taking pi = 22/7, what is the radius of the circle?', null, 'Circumference 44 = 2 x 22/7 x r, r = 7.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C073', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '7 cm', true, 1), ('B', '5.5 cm', false, 2), ('C', '14 cm', false, 3), ('D', '11 cm', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C073';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A rectangular football pitch is 100 m by 64 m. How long does it take to walk once around it at 1.2 m/s?', null, 'Perimeter 328 m; 328/1.2 = 273.3 s.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C074', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '300 seconds', false, 1), ('B', '200 seconds', false, 2), ('C', '136.7 seconds', false, 3), ('D', '273.3 seconds', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C074';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Karma is twice as old as his sister Dolma. Six years ago he was three times as old as she was. How old is Karma now?', null, '2d - 6 = 3(d - 6) gives d = 12, so Karma is 24.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C075', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '24 years', true, 1), ('B', '30 years', false, 2), ('C', '18 years', false, 3), ('D', '12 years', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C075';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In 8 years Tshering will be twice as old as he was 4 years ago. How old is he now?', null, 't + 8 = 2(t - 4), so t = 16.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C077', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '16 years', true, 1), ('B', '8 years', false, 2), ('C', '12 years', false, 3), ('D', '20 years', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C077';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The ages of three brothers are in the ratio 3:5:7 and their total age is 75 years. How old is the eldest?', null, 'One part is 5 years; 7 x 5 = 35.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C078', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '25 years', false, 1), ('B', '15 years', false, 2), ('C', '35 years', true, 3), ('D', '30 years', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C078';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A father is 30 years older than his son. In 5 years the father will be 4 times as old as his son. How old is the son now?', null, 's + 35 = 4(s + 5) gives 3s = 15, so s = 5.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C079', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '12 years', false, 1), ('B', '5 years', true, 2), ('C', '7.5 years', false, 3), ('D', '10 years', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C079';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Dawa is 5 years older than Yeshey. The product of their ages is 84. How old is Dawa?', null, '7 x 12 = 84 and 12 - 7 = 5.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C080', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '12 years', true, 1), ('B', '14 years', false, 2), ('C', '10 years', false, 3), ('D', '7 years', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C080';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The average age of a mother and her three children is 20 years. Without the mother the average age of the children is 14 years. How old is the mother?', null, '80 - 42 = 38.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C081', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '38 years', true, 1), ('B', '32 years', false, 2), ('C', '42 years', false, 3), ('D', '34 years', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C081';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Pema was 14 when her younger sister Yangzom was born. How old will Pema be when Yangzom is 21?', null, 'The difference stays 14: 21 + 14 = 35.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C082', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '21 years', false, 1), ('B', '35 years', true, 2), ('C', '33 years', false, 3), ('D', '37 years', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C082';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In 6 years the ages of two friends will be in the ratio 5:6. They are 4 years apart now. How old is the younger friend now?', null, '(x + 6)/(x + 10) = 5/6 gives 6x + 36 = 5x + 50, x = 14.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C083', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '18 years', false, 1), ('B', '10 years', false, 2), ('C', '14 years', true, 3), ('D', '16 years', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C083';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the simple interest on Nu 8,000 at 7.5% per annum for 4 years?', null, '8,000 x 7.5 x 4/100 = 2,400.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C084', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Nu 3,000', false, 1), ('B', 'Nu 2,000', false, 2), ('C', 'Nu 2,400', true, 3), ('D', 'Nu 600', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C084';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A sum of money triples itself in 10 years at simple interest. What is the rate of interest per annum?', null, 'Interest = 2P in 10 years, so 20% a year.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C085', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '20%', true, 1), ('B', '30%', false, 2), ('C', '25%', false, 3), ('D', '10%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C085';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Nu 10,000 is invested for 2 years at 10% a year with interest added to the principal each year. How much interest is earned in all?', null, '10,000 x 1.21 = 12,100; interest 2,100.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C086', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Nu 1,100', false, 1), ('B', 'Nu 2,100', true, 2), ('C', 'Nu 2,200', false, 3), ('D', 'Nu 2,000', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C086';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'At what rate per annum will Nu 5,000 earn Nu 1,250 simple interest in 5 years?', null, '1,250/(5,000 x 5) = 5%.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C087', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '4%', false, 1), ('B', '6%', false, 2), ('C', '2.5%', false, 3), ('D', '5%', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C087';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A sum amounts to Nu 6,300 in 3 years and Nu 6,900 in 5 years at simple interest. What is the sum?', null, 'Interest per year = 300; 3 years = 900; 6,300 - 900 = 5,400.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C088', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Nu 6,000', false, 1), ('B', 'Nu 5,000', false, 2), ('C', 'Nu 5,700', false, 3), ('D', 'Nu 5,400', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C088';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Nu 20,000 is invested at 5% per annum compound interest (yearly). What is the amount after 2 years?', null, '20,000 x 1.05 x 1.05 = 22,050.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C089', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Nu 22,100', false, 1), ('B', 'Nu 22,500', false, 2), ('C', 'Nu 22,050', true, 3), ('D', 'Nu 22,000', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C089';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The difference between the compound interest and the simple interest on Nu 4,000 at 5% per annum for 2 years is', null, 'CI 410, SI 400.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C090', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Nu 100', false, 1), ('B', 'Nu 20', false, 2), ('C', 'Nu 5', false, 3), ('D', 'Nu 10', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C090';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Tenzin invests Nu 12,000 at 6% simple interest for 3 years. Dorji invests Nu 10,000 at 8% simple interest for 3 years. Who earns more interest and by how much?', null, 'Tenzin earns 2,160 and Dorji earns 2,400; the difference is 240.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C091', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'They earn the same', false, 1), ('B', 'Tenzin, by Nu 240', false, 2), ('C', 'Dorji, by Nu 240', true, 3), ('D', 'Dorji, by Nu 480', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C091';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A loan of Nu 25,000 is taken for 2 years at 8% simple interest. How much must be repaid in all?', null, 'Interest 4,000; total 29,000.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C092', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Nu 4,000', false, 1), ('B', 'Nu 29,000', true, 2), ('C', 'Nu 29,160', false, 3), ('D', 'Nu 27,000', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C092';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A shopkeeper buys a pen for Nu 40 and sells it for Nu 50. What is his profit percentage?', null, '10/40 = 25%.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C093', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '10%', false, 1), ('B', '25%', true, 2), ('C', '20%', false, 3), ('D', '12.5%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C093';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'By selling an article for Nu 2,640 a trader loses 12%. What is the cost price?', null, '2,640/0.88 = 3,000.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C094', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Nu 2,957', false, 1), ('B', 'Nu 3,000', true, 2), ('C', 'Nu 3,168', false, 3), ('D', 'Nu 2,900', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C094';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A man sells two articles at Nu 1,000 each. On one he gains 25% and on the other he loses 25%. What is his overall result?', null, 'Costs 800 and 1,333.33 total 2,133.33; sales 2,000, a loss of 133.33.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C095', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A gain of Nu 133.33', false, 1), ('B', 'No profit, no loss', false, 2), ('C', 'A loss of Nu 100', false, 3), ('D', 'A loss of Nu 133.33', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C095';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A trader marks his goods 40% above cost and gives a 10% discount. What is his profit percentage?', null, '1.4 x 0.9 = 1.26.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C096', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '25%', false, 1), ('B', '36%', false, 2), ('C', '30%', false, 3), ('D', '26%', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C096';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If the selling price of 15 books equals the cost price of 18 books, what is the profit percentage?', null, '15 S = 18 C so S/C = 1.2.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C097', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '25%', false, 1), ('B', '20%', true, 2), ('C', '18%', false, 3), ('D', '15%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C097';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A bookshop sells a textbook at Nu 360 and makes a profit of 20%. What is the cost of the textbook?', null, '360/1.2 = 300.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C098', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Nu 320', false, 1), ('B', 'Nu 300', true, 2), ('C', 'Nu 340', false, 3), ('D', 'Nu 288', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C098';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An article is sold at a profit of 15% for Nu 920. For what price should it be sold to make a profit of 25%?', null, 'Cost 800; 800 x 1.25 = 1,000.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C099', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Nu 1,150', false, 1), ('B', 'Nu 960', false, 2), ('C', 'Nu 1,000', true, 3), ('D', 'Nu 1,035', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C099';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Oranges are bought at 4 for Nu 30 and sold at 3 for Nu 30. What is his profit percentage?', null, 'Cost per orange 7.5, selling 10; 2.5/7.5 = 33.3%.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C100', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '30%', false, 1), ('B', '25%', false, 2), ('C', '20%', false, 3), ('D', '33.33%', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C100';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'By selling a bicycle for Nu 5,400 a dealer gains 20%. What would his gain percentage be if he sold it for Nu 5,700?', null, 'Cost = 5,400/1.2 = 4,500; gain 1,200 on 4,500 = 26.67%.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C101', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '26.67%', true, 1), ('B', '25%', false, 2), ('C', '28%', false, 3), ('D', '30%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C101';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A canteen buys 50 kg of rice at Nu 45 a kg and 30 kg of rice at Nu 55 a kg and mixes them. At what price per kg should the mixture be sold to gain 20%?', null, 'Cost 2,250 + 1,650 = 3,900 for 80 kg = Nu 48.75 per kg; x 1.2 = 58.50.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C102', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Nu 60.00', false, 1), ('B', 'Nu 57.00', false, 2), ('C', 'Nu 58.50', true, 3), ('D', 'Nu 54.00', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C102';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the smallest number that is divisible by 6, 8 and 12?', null, 'LCM of 6, 8 and 12 is 24.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C103', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '72', false, 1), ('B', '48', false, 2), ('C', '12', false, 3), ('D', '24', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C103';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the greatest number that divides both 84 and 120 exactly?', null, 'HCF of 84 and 120 is 12.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C104', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '6', false, 1), ('B', '12', true, 2), ('C', '24', false, 3), ('D', '4', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C104';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the sum of all the whole numbers from 1 to 50?', null, 'n(n + 1)/2 = 50 x 51/2.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C105', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2,550', false, 1), ('B', '1,275', true, 2), ('C', '1,300', false, 3), ('D', '1,250', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C105';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The product of two numbers is 1,512 and their HCF is 6. What is their LCM?', null, 'LCM = product/HCF = 1,512/6.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C106', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '252', true, 1), ('B', '504', false, 2), ('C', '126', false, 3), ('D', '9072', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C106';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the remainder when 2^10 is divided by 7?', null, '2^3 = 8 leaves 1, so 2^10 = (2^3)^3 x 2 leaves 2.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C107', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1', false, 1), ('B', '4', false, 2), ('C', '2', true, 3), ('D', '3', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C107';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the unit digit of 7^23?', null, 'The unit digits of 7^n repeat 7, 9, 3, 1; 23 = 4 x 5 + 3 gives the third, 3.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C108', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1', false, 1), ('B', '9', false, 2), ('C', '7', false, 3), ('D', '3', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C108';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'How many prime numbers are there between 20 and 40?', null, '23, 29, 31 and 37.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C109', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '3', false, 1), ('B', '6', false, 2), ('C', '4', true, 3), ('D', '5', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C109';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A two-digit number is 4 times the sum of its digits. If 27 is added to it, the digits are reversed. Which number is it?', null, '36 = 4 x 9 and 36 + 27 = 63.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C110', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '36', true, 1), ('B', '24', false, 2), ('C', '48', false, 3), ('D', '12', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C110';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following numbers is exactly divisible by 9?', null, '7 + 2 + 6 + 3 = 18, a multiple of 9.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C111', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '7,264', false, 1), ('B', '7,261', false, 2), ('C', '7,263', true, 3), ('D', '7,265', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C111';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Each term of the series 4, 9, 19, 39, 79 follows from the one before it. Which number comes next?', null, 'Each term is double the previous one plus 1.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C112', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '119', false, 1), ('B', '149', false, 2), ('C', '158', false, 3), ('D', '159', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C112';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the value of (0.2 x 0.2 x 0.2 + 0.1 x 0.1 x 0.1) / (0.2 x 0.2 - 0.2 x 0.1 + 0.1 x 0.1)?', null, 'a^3 + b^3 over (a^2 - ab + b^2) equals a + b = 0.3.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C113', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0.3', true, 1), ('B', '3', false, 2), ('C', '0.03', false, 3), ('D', '0.1', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C113';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'How many even three-digit numbers can be formed using the digits 1, 2, 3 and 4 if no digit is repeated?', null, 'The last digit is 2 or 4 (2 ways); the other two places are filled in 3 x 2 = 6 ways: 12.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C114', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '24', false, 1), ('B', '6', false, 2), ('C', '12', true, 3), ('D', '18', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C114';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A teacher spends Nu 1,260 on pencils at Nu 7 each for her class. If each of her 30 students gets the same number of pencils, how many pencils does each student get?', null, '1,260/7 = 180 pencils; 180/30 = 6.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C115', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '7', false, 1), ('B', '8', false, 2), ('C', '6', true, 3), ('D', '5', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C115';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A school library had 2,400 books. During the year 15% of them were damaged and replaced, and 180 new titles were added. How many books does the library have at the end of the year?', null, 'Replacement keeps the count the same, so 2,400 + 180 = 2,580.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C116', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2,400', false, 1), ('B', '2,220', false, 2), ('C', '2,580', true, 3), ('D', '2,760', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C116';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A teacher wants to put 84 students into groups so that each group has the same number of students and there are between 5 and 9 groups. Which number of groups is possible?', null, '84/7 = 12; 84 is not divisible by 5, 8 or 9.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C117', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '7', true, 1), ('B', '9', false, 2), ('C', '8', false, 3), ('D', '5', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C117';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A school assembly starts at 8:50 am and lasts 25 minutes. The first lesson is 40 minutes long. At what time does the first lesson end?', null, '8:50 + 25 min = 9:15; + 40 min = 9:55.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C118', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '10:05 am', false, 1), ('B', '9:45 am', false, 2), ('C', '9:55 am', true, 3), ('D', '9:35 am', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C118';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a class test marked out of 40, the class average was 26 and 12 of the 30 students scored above 30. What is the total of all students'' marks?', null, '30 x 26 = 780.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C119', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '780', true, 1), ('B', '720', false, 2), ('C', '806', false, 3), ('D', '1040', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C119';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A school plants 5 saplings in each of 18 rows. If 4 out of every 9 saplings are of native trees, how many native saplings are planted?', null, '90 saplings; 4/9 of 90 = 40.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C120', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '36', false, 1), ('B', '40', true, 2), ('C', '45', false, 3), ('D', '50', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C120';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A school bus carries 45 students per trip. How many trips are needed to carry 380 students to a sports meet?', null, '380/45 = 8.44, so 9 trips are needed.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C121', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '8', false, 1), ('B', '8.4', false, 2), ('C', '9', true, 3), ('D', '10', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C121';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A teacher gives 3 marks for each correct answer and deducts 1 mark for each wrong answer. Chimi answers all 25 questions and scores 55 marks. How many answers were correct?', null, '3c - (25 - c) = 55 gives 4c = 80, c = 20.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C122', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '15', false, 1), ('B', '22', false, 2), ('C', '20', true, 3), ('D', '18', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C122';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A school has 480 students. Of these, 3/8 are in the primary section and 1/4 of the remainder are in the middle section. How many are in the middle section?', null, 'Primary 180; remainder 300; 1/4 of 300 = 75.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C123', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '60', false, 1), ('B', '120', false, 2), ('C', '75', true, 3), ('D', '180', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C123';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The exam hall seats students in rows of 12. If 15 students are absent, there are exactly 9 full rows. How many students were registered for the exam?', null, '9 x 12 = 108 present; 108 + 15 = 123.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C124', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '132', false, 1), ('B', '111', false, 2), ('C', '108', false, 3), ('D', '123', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C124';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A teacher''s monthly pay of Nu 36,000 is spent as: 25% on rent, 30% on food, Nu 4,500 on transport and the rest saved. How much does she save?', null, 'Rent 9,000, food 10,800, transport 4,500: 24,300 spent; 11,700 saved.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C125', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Nu 9,000', false, 1), ('B', 'Nu 11,700', true, 2), ('C', 'Nu 15,000', false, 3), ('D', 'Nu 13,500', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C125';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Following the Civil Service Reform Act 2022, the Ministry of Education was renamed', null, 'The reorganised ministry is called the Ministry of Education and Skills Development (MoESD).', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Royal Government of Bhutan, Enactment of the Civil Service Reform Act 2022 https://rcsc.gov.bt/wp-content/uploads/2023/01/Enactment-of-CSR-Act.pdf ; MoHCA press release on reorganisation https://moha.gov.bt/wp-content/uploads/2022/12/PR-on-reorganization-of-CSA.pdf"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D001', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ministry of Education and Skills Development', true, 1), ('B', 'Ministry of Human Resources and Education', false, 2), ('C', 'Ministry of Education and Culture', false, 3), ('D', 'Ministry of Skills and Higher Learning', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D001';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In which year did the Bhutan Board of Examinations become the autonomous Bhutan Council for School Examinations and Assessment (BCSEA)?', null, 'BCSEA was granted autonomous status in July 2011.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: BCSEA, Background https://www.bcsea.bt/background (autonomous status July 2011; BCSE, BHSEC, LCSC X)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D002', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1974', false, 1), ('B', '1986', false, 2), ('C', '2003', false, 3), ('D', '2011', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D002';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What does the abbreviation BHSEC, an examination run by BCSEA, stand for?', null, 'BHSEC is the Class XII certificate; BCSE is the Class X certificate.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: BCSEA, Background https://www.bcsea.bt/background (autonomous status July 2011; BCSE, BHSEC, LCSC X)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D003', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Bhutan Higher School Entrance Course', false, 1), ('B', 'Bhutan Higher Secondary Education Certificate', true, 2), ('C', 'Basic Higher Secondary Evaluation Council', false, 3), ('D', 'Bhutan Highest Standard Examination Certificate', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D003';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Bhutan''s first modern school, opened in 1914, was established in which dzongkhag?', null, 'Sources record the first modern school at Haa in 1914 (one source gives 1913).', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Springer chapter on Bhutan school education (first modern school at Haa 1914; one source says 1913) https://link.springer.com/content/pdf/10.1007/978-981-15-0032-9_12.pdf ; Wikipedia, Education in Bhutan https://en.wikipedia.org/wiki/Education_in_Bhutan"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D004', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Paro', false, 1), ('B', 'Bumthang', false, 2), ('C', 'Trashigang', false, 3), ('D', 'Haa', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D004';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'National Teachers'' Day in Bhutan, celebrated on 2 May, honours which royal figure?', null, '2 May is dedicated to the Third Druk Gyalpo, the Father of Modern Bhutan, and also thanks teachers.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: MoESD, National Teachers Day celebrated in Bumthang (2 May honours the Third Druk Gyalpo) https://education.gov.bt/2025/05/04/national-teachers-day-celebrated-in-bumthang/"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D005', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The Third Druk Gyalpo', true, 1), ('B', 'The Fourth Druk Gyalpo', false, 2), ('C', 'The Second Druk Gyalpo', false, 3), ('D', 'The First Druk Gyalpo', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D005';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Bhutan Education Blueprint 2014-2024 carried which subtitle?', null, 'Its full title is ''Bhutan Education Blueprint 2014-2024: Rethinking Education''.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: MoE Bhutan, Bhutan Education Blueprint 2014-2024: Rethinking Education https://planipolis.iiep.unesco.org/en/2014/bhutan-education-blueprint-2014-2024-rethinking-education-6058"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D006', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Education for Happiness', false, 1), ('B', 'Rethinking Education', true, 2), ('C', 'Quality Schools for All', false, 3), ('D', 'Teaching for Tomorrow', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D006';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Green School concept in Bhutan was set out by', null, 'Thakur S. Powdyel wrote ''My Green School: An Outline'' (2014).', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Tidsskrift.dk, Bhutan''s Unique Development Paradigm and the Green School Model https://tidsskrift.dk/FECUN/article/view/141910 (Green School from Thakur S. Powdyel, My Green School, 2014)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D007', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Thakur S. Powdyel', true, 1), ('B', 'Jigmi Y. Thinley', false, 2), ('C', 'Karma Ura', false, 3), ('D', 'Kinley Dorji', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D007';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In January 2025 MoESD signed an agreement to reform and benchmark the national school curriculum with', null, 'The agreement aims to align the curriculum with international standards.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: The Bhutanese, National Education Policy 2024 brings major reforms including Cambridge curriculum alignment https://thebhutanese.bt/?p=38202"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D008', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Pearson Education', false, 1), ('B', 'Cambridge University Press & Assessment', true, 2), ('C', 'The Indian CBSE board', false, 3), ('D', 'The International Baccalaureate Organization', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D008';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Where is the RUB constituent College of Natural Resources situated?', null, 'CNR is at Lobesa in Punakha.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Wikipedia, Royal University of Bhutan https://en.wikipedia.org/wiki/Royal_University_of_Bhutan ; Royal Thimphu College https://en.wikipedia.org/wiki/Royal_Thimphu_College (search summaries only; rub.edu.bt not opened)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D009', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Rinchending, Phuntsholing', false, 1), ('B', 'Kanglung, Trashigang', false, 2), ('C', 'Lobesa, Punakha', true, 3), ('D', 'Taktse, Trongsa', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D009';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In which town is the RUB College of Science and Technology found?', null, 'CST is at Rinchending, Phuntsholing.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Wikipedia, Royal University of Bhutan https://en.wikipedia.org/wiki/Royal_University_of_Bhutan ; Royal Thimphu College https://en.wikipedia.org/wiki/Royal_Thimphu_College (search summaries only; rub.edu.bt not opened)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D010', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Phuntsholing', true, 1), ('B', 'Gelephu', false, 2), ('C', 'Samdrup Jongkhar', false, 3), ('D', 'Wangdue Phodrang', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D010';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Royal Thimphu College is best described as', null, 'It is a private college in Thimphu affiliated with RUB.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Wikipedia, Royal University of Bhutan https://en.wikipedia.org/wiki/Royal_University_of_Bhutan ; Royal Thimphu College https://en.wikipedia.org/wiki/Royal_Thimphu_College (search summaries only; rub.edu.bt not opened)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D011', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A private university with its own degree powers', false, 1), ('B', 'A medical university of the Government', false, 2), ('C', 'A constituent college that trains only teachers', false, 3), ('D', 'Bhutan''s first private college, affiliated to the Royal University of Bhutan', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D011';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Royal Education Council (REC) of Bhutan mainly works on', null, 'Curriculum and teaching-learning materials are REC''s task; examinations are BCSEA''s.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Royal Education Council Annual Report 2019 https://rec.gov.bt/download/206/rec-annual-reports/3400/rec-annual-report-2019.pdf (search summary only)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D012', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Registering private schools', false, 1), ('B', 'Conducting the Class X and XII examinations', false, 2), ('C', 'Paying teachers'' salaries', false, 3), ('D', 'Reviewing and developing the school curriculum and learning materials', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D012';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The National Education Council that oversees the rollout of Bhutan''s National Education Policy is chaired by', null, 'The policy places the council under the Prime Minister.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: MoESD, Bhutan National Education Policy (Jan 2025) https://planipolis.iiep.unesco.org/sites/default/files/ressources/Bhutan_National_Education_Policy.pdf ; The Bhutanese https://thebhutanese.bt/national-education-policy-to-transform-learning-from-eccd-onwards/ (search summaries only)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D013', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The Education Minister', false, 1), ('B', 'The Chief Justice', false, 2), ('C', 'The Prime Minister', true, 3), ('D', 'The Secretary of MoESD', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D013';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Educating for GNH (EGNH) initiative was meant to reach learners from', null, 'EGNH was introduced across the school system, pre-primary to Class 12.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Stanford, Conditions of Happiness: An Evaluation of Bhutan''s Initiative to Educate for GNH https://purl.stanford.edu/xr366xd9204 (EGNH covers pre-primary to class 12)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D014', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Pre-primary to Class 12', true, 1), ('B', 'Class IX to Class XII only', false, 2), ('C', 'Teacher trainees only', false, 3), ('D', 'Class IV to Class VIII only', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D014';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Bhutan Professional Standards for Teachers are being reviewed by the Teaching Professionals Council, which works under the', null, 'The council sits within BQPCA.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: MoESD / The Bhutanese on review of the Bhutan Professional Standards for Teachers by the Teaching Professionals Council under BQPCA https://education.gov.bt/2025/05/05/honble-lyonpo-engages-with-educators/ (search summary only)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D015', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Bhutan Examination Board', false, 1), ('B', 'Royal Civil Service Commission', false, 2), ('C', 'Royal Education Council', false, 3), ('D', 'Bhutan Qualifications and Professionals Certification Authority', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D015';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Constitution of Bhutan was adopted in which month and year?', null, 'It was adopted on 18 July 2008.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Constitution of the Kingdom of Bhutan 2008, Constitute Project https://www.constituteproject.org/constitution/Bhutan_2008 ; WIPO Lex https://www.wipo.int/wipolex/en/text/490652"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D016', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'November 2008', false, 1), ('B', 'July 2005', false, 2), ('C', 'December 2006', false, 3), ('D', 'July 2008', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D016';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Under the Constitution of Bhutan, the Druk Gyalpo is', null, 'Article 2 describes the Druk Gyalpo as Head of State and a unifying symbol.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Constitution of the Kingdom of Bhutan 2008, Constitute Project https://www.constituteproject.org/constitution/Bhutan_2008 ; WIPO Lex https://www.wipo.int/wipolex/en/text/490652"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D017', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Chosen by the National Council for a fixed term', false, 1), ('B', 'The Head of State and a symbol of the unity of the kingdom and its people', true, 2), ('C', 'Only a religious head with no state role', false, 3), ('D', 'The head of government', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D017';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The term ''Chhoe-sid-nyi'' in Bhutan''s Constitution refers to', null, 'It is the dual system of religion and politics, which the Druk Gyalpo upholds.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Constitution of the Kingdom of Bhutan 2008, Constitute Project https://www.constituteproject.org/constitution/Bhutan_2008 ; WIPO Lex https://www.wipo.int/wipolex/en/text/490652"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D018', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The judicial system', false, 1), ('B', 'The national education system', false, 2), ('C', 'The dual system of religion and politics', true, 3), ('D', 'The system of local government', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D018';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When the Druk Gyalpo steps down, the heir must already have reached the age of', null, 'The Constitution requires the successor to be at least 21.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Constitution of the Kingdom of Bhutan 2008, Constitute Project https://www.constituteproject.org/constitution/Bhutan_2008 ; WIPO Lex https://www.wipo.int/wipolex/en/text/490652"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D019', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '21 years', true, 1), ('B', '18 years', false, 2), ('C', '25 years', false, 3), ('D', '35 years', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D019';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Treaty of Sinchula (1865) followed which conflict between Bhutan and the British?', null, 'Bhutan ceded the Duars after the Duar (Bhutan) War.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Wikipedia, Treaty of Punakha and Bhutan War https://en.wikipedia.org/wiki/Treaty_of_Punakha ; Cambridge Itinerario article https://www.cambridge.org/core/journals/itinerario/article/friendship-and-international-relations-in-the-himalayas-bhutan-britain-and-the-1910-treaty-of-punakha/84B58A6909F14A5B6D609B825777A0D1"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D020', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The Duar War', true, 1), ('B', 'The Anglo-Tibetan War', false, 2), ('C', 'The Anglo-Nepalese War', false, 3), ('D', 'The Sikkim Campaign', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D020';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Treaty of Punakha, which strengthened British ties with Bhutan, was signed in', null, 'It was signed on 8 January 1910.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Wikipedia, Treaty of Punakha and Bhutan War https://en.wikipedia.org/wiki/Treaty_of_Punakha ; Cambridge Itinerario article https://www.cambridge.org/core/journals/itinerario/article/friendship-and-international-relations-in-the-himalayas-bhutan-britain-and-the-1910-treaty-of-punakha/84B58A6909F14A5B6D609B825777A0D1"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D021', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1907', false, 1), ('B', '1910', true, 2), ('C', '1865', false, 3), ('D', '1949', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D021';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The 1910 Treaty of Punakha raised the British annual payment to Bhutan from 50,000 to', null, 'The stipend doubled and Britain took charge of Bhutan''s external relations.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Wikipedia, Treaty of Punakha and Bhutan War https://en.wikipedia.org/wiki/Treaty_of_Punakha ; Cambridge Itinerario article https://www.cambridge.org/core/journals/itinerario/article/friendship-and-international-relations-in-the-himalayas-bhutan-britain-and-the-1910-treaty-of-punakha/84B58A6909F14A5B6D609B825777A0D1"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D022', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '150,000 rupees', false, 1), ('B', '100,000 rupees', true, 2), ('C', '75,000 rupees', false, 3), ('D', '200,000 rupees', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D022';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Zhabdrung Ngawang Namgyal arrived in Bhutan in', null, 'He came from Tibet in 1616 and unified the country.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Wikipedia, Ngawang Namgyal https://en.wikipedia.org/wiki/Ngawang_Namgyal ; Ugyen Wangchuck https://en.wikipedia.org/wiki/Ugyen_Wangchuck ; Wangchuck dynasty"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D023', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1337', false, 1), ('B', '1907', false, 2), ('C', '1616', true, 3), ('D', '1651', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D023';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Ugyen Wangchuck was enthroned as the first hereditary King of Bhutan at', null, 'The enthronement took place at Punakha Dzong on 17 December 1907.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Wikipedia, Ngawang Namgyal https://en.wikipedia.org/wiki/Ngawang_Namgyal ; Ugyen Wangchuck https://en.wikipedia.org/wiki/Ugyen_Wangchuck ; Wangchuck dynasty"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D024', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Trongsa Dzong', false, 1), ('B', 'Punakha Dzong', true, 2), ('C', 'Tashichho Dzong', false, 3), ('D', 'Paro Dzong', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D024';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Punakha Dzong was begun in 1637 under', null, 'The dzong was built under the Zhabdrung and finished the next year.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Wikipedia / Lonely Planet, Punakha Dzong https://en.wikipedia.org/wiki/Punakha_Dzong ; https://www.lonelyplanet.com/points-of-interest/punakha-dzong/1366323"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D025', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Zhabdrung Ngawang Namgyal', true, 1), ('B', 'Jigme Dorji Wangchuck', false, 2), ('C', 'Pema Lingpa', false, 3), ('D', 'Ugyen Wangchuck', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D025';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Before Thimphu became the capital in the 1950s, which place served as the winter capital and seat of government?', null, 'Punakha was the central location of government until the mid-1950s.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Wikipedia / Lonely Planet, Punakha Dzong https://en.wikipedia.org/wiki/Punakha_Dzong ; https://www.lonelyplanet.com/points-of-interest/punakha-dzong/1366323"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D026', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Punakha', true, 1), ('B', 'Trongsa', false, 2), ('C', 'Paro', false, 3), ('D', 'Mongar', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D026';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which dzong in Thimphu has housed the seat of Bhutan''s government since the early 1950s?', null, 'Tashichho Dzong was restored and made the seat of government around 1952.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Wikipedia / Lonely Planet, Punakha Dzong https://en.wikipedia.org/wiki/Punakha_Dzong ; https://www.lonelyplanet.com/points-of-interest/punakha-dzong/1366323"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D027', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Tashichho Dzong', true, 1), ('B', 'Simtokha Dzong', false, 2), ('C', 'Dechencholing Palace', false, 3), ('D', 'Wangdue Phodrang Dzong', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D027';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Bhutan''s national sport is', null, 'Archery (dha) is the national sport.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Wikipedia, National symbols of Bhutan https://en.wikipedia.org/wiki/National_symbols_of_Bhutan ; Archery in Bhutan https://en.wikipedia.org/wiki/Archery_in_Bhutan ; World Archery https://www.worldarchery.sport/news/155244/"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D028', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Football', false, 1), ('B', 'Archery', true, 2), ('C', 'Cricket', false, 3), ('D', 'Basketball', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D028';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The gho and the kira are Bhutan''s', null, 'They are required dress in schools, offices and formal events.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Wikipedia, National symbols of Bhutan https://en.wikipedia.org/wiki/National_symbols_of_Bhutan ; Archery in Bhutan https://en.wikipedia.org/wiki/Archery_in_Bhutan ; World Archery https://www.worldarchery.sport/news/155244/"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D029', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'National dress for men and women', true, 1), ('B', 'Types of Buddhist scripture', false, 2), ('C', 'Traditional musical instruments', false, 3), ('D', 'Names of festival dances', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D029';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which bird is Bhutan''s national bird, linked with the guardian deity Gonpo Jarodongchen?', null, 'The raven crowns the king and represents the raven-headed Mahakala.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Wikipedia, National symbols of Bhutan https://en.wikipedia.org/wiki/National_symbols_of_Bhutan ; Archery in Bhutan https://en.wikipedia.org/wiki/Archery_in_Bhutan ; World Archery https://www.worldarchery.sport/news/155244/"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D030', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The white-bellied heron', false, 1), ('B', 'The black-necked crane', false, 2), ('C', 'The Himalayan monal', false, 3), ('D', 'The raven', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D030';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What was the national GNH Index value in the 2022 survey?', null, 'The 2022 value was 0.781, up from 0.756 in 2015 and 0.743 in 2010.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: OPHI, Bhutan GNH 2022 press release https://ophi.org.uk/sites/default/files/2023-07/Bhutan_GNH_2022_press_release.pdf ; Launch of the 2022 GNH Index results https://ophi.org.uk/node/2975"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D031', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0.743', false, 1), ('B', '0.756', false, 2), ('C', '0.820', false, 3), ('D', '0.781', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D031';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Gelephu Mindfulness City was announced by His Majesty the King during', null, 'It was announced as a Special Administrative Region at the 116th National Day.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Gelephu Mindfulness City https://gmc.bt/ ; The Diplomat, Gelephu: the world''s first mindfulness city https://thediplomat.com/2024/01/gelephu-the-worlds-first-mindfulness-city-is-in-bhutan"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D032', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The coronation in 2008', false, 1), ('B', 'The opening of Parliament in 2018', false, 2), ('C', 'The National Day address of 17 December 2023', true, 3), ('D', 'The Teachers'' Day address of 2023', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D032';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In which year did Bhutan graduate from the UN list of Least Developed Countries?', null, 'Graduation took effect on 13 December 2023.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: UN DESA, Bhutan graduates from LDC status https://www.un.org/development/desa/dpad/2023/bhutan-graduates-from-ldc-status ; UN OHRLLS https://www.un.org/ohrlls/node/2710"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D033', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2023', true, 1), ('B', '2018', false, 2), ('C', '2021', false, 3), ('D', '2027', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D033';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When Bhutan graduated from the LDC category it was the', null, 'Bhutan became the seventh country to graduate from LDC status.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: UN DESA, Bhutan graduates from LDC status https://www.un.org/development/desa/dpad/2023/bhutan-graduates-from-ldc-status ; UN OHRLLS https://www.un.org/ohrlls/node/2710"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D034', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'First country to do so', false, 1), ('B', 'Seventh country to do so', true, 2), ('C', 'Twelfth country to do so', false, 3), ('D', 'Third country to do so', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D034';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The reopened Trans Bhutan Trail is about how long and runs from Haa to which eastern dzongkhag?', null, 'The trail runs roughly 403 km from Haa in the west to Trashigang in the east.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Wikipedia, Trans Bhutan Trail https://en.wikipedia.org/wiki/Trans_Bhutan_Trail ; CNN https://amp.cnn.com/cnn/travel/article/trans-bhutan-trail-reopening-intl-hnk ; Lonely Planet"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D035', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'About 403 km, to Samdrup Jongkhar', false, 1), ('B', 'About 800 km, to Lhuentse', false, 2), ('C', 'About 150 km, to Bumthang', false, 3), ('D', 'About 403 km, to Trashigang', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D035';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Bhutan''s fourth National Assembly election, held in January 2024, was won by', null, 'The PDP won 30 of the 47 seats; the Bhutan Tendrel Party became the opposition with 17.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: International IDEA Democracy Tracker, Bhutan January 2024 https://www.idea.int/democracytracker/report/bhutan/january-2024 ; Al Jazeera https://www.aljazeera.com/news/2024/1/9/bhutan-votes-in-fourth-election-as-economic-challenges-loom"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D036', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The People''s Democratic Party', true, 1), ('B', 'The Bhutan Kuen-Nyam Party', false, 2), ('C', 'The Druk Nyamrup Tshogpa', false, 3), ('D', 'The Druk Phuensum Tshogpa', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D036';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the January 2024 election the winning party took how many of the 47 National Assembly seats?', null, 'PDP 30, Bhutan Tendrel Party 17.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: International IDEA Democracy Tracker, Bhutan January 2024 https://www.idea.int/democracytracker/report/bhutan/january-2024 ; Al Jazeera https://www.aljazeera.com/news/2024/1/9/bhutan-votes-in-fourth-election-as-economic-challenges-loom"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D037', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '40', false, 1), ('B', '35', false, 2), ('C', '30', true, 3), ('D', '24', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D037';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In September 2023 Bhutan cut its daily Sustainable Development Fee for most international tourists from US$200 to', null, 'The fee was halved to US$100 per person per night.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Nation Thailand / Business Traveller on Bhutan SDF cut to US$100 from 1 Sept 2023 https://www.businesstraveller.com/business-travel/2023/09/02/bhutan-cuts-sustainable-development-fee-by-50-per-cent/"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D038', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'US$50', false, 1), ('B', 'US$65', false, 2), ('C', 'US$100', true, 3), ('D', 'US$150', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D038';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the approximate area of Bhutan?', null, 'Britannica gives 38,394 sq km.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Britannica, Bhutan facts and stats https://www.britannica.com/facts/Bhutan (area 38,394 sq km, Thimphu, ngultrum at par with rupee)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D039', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '52,000 square kilometres', false, 1), ('B', '74,000 square kilometres', false, 2), ('C', '38,394 square kilometres', true, 3), ('D', '18,500 square kilometres', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D039';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Bhutan''s currency, the ngultrum, is kept at par with the', null, 'The ngultrum is at par with the Indian rupee, which is also legal tender.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Britannica, Bhutan facts and stats https://www.britannica.com/facts/Bhutan (area 38,394 sq km, Thimphu, ngultrum at par with rupee)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D040', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'US dollar', false, 1), ('B', 'Chinese yuan', false, 2), ('C', 'Indian rupee', true, 3), ('D', 'Bangladeshi taka', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D040';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Thirteenth Five Year Plan of Bhutan covers which period?', null, 'The plan runs from July 2024 to June 2029.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: UN CDP / National Statistics Bureau, Thirteenth Five Year Plan 2024-2029 https://policy.desa.un.org/sites/default/files/2025-06/cdp-pl-2025-btn-transition.pdf (July 2024 to June 2029; search summary)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D041', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'July 2018 to June 2023', false, 1), ('B', 'July 2024 to June 2029', true, 2), ('C', 'July 2023 to June 2028', false, 3), ('D', 'January 2024 to December 2028', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D041';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the officially recognised height of Mount Everest, agreed by Nepal and China in December 2020?', null, 'The joint announcement of 8 December 2020 gave 8,848.86 m.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Al Jazeera, Nepal and China announce Everest height 8,848.86 m (8 Dec 2020) https://www.aljazeera.com/news/2020/12/8/mt-everest-nepal-china-announce-revised-height-at-8848-metres ; Britannica K2 https://www.britannica.com/place/K2 ; Kangchenjunga https://kids.britannica.com/students/article/Kanchenjunga/327923"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D042', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '8,848.86 metres', true, 1), ('B', '8,611 metres', false, 2), ('C', '8,844.43 metres', false, 3), ('D', '8,586 metres', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D042';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which mountain is the second highest in the world?', null, 'K2 (about 8,611 m) is second after Everest.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Al Jazeera, Nepal and China announce Everest height 8,848.86 m (8 Dec 2020) https://www.aljazeera.com/news/2020/12/8/mt-everest-nepal-china-announce-revised-height-at-8848-metres ; Britannica K2 https://www.britannica.com/place/K2 ; Kangchenjunga https://kids.britannica.com/students/article/Kanchenjunga/327923"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D043', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'K2', true, 1), ('B', 'Kangchenjunga', false, 2), ('C', 'Makalu', false, 3), ('D', 'Lhotse', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D043';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Kangchenjunga, the world''s third highest mountain, is about', null, 'Kangchenjunga stands at about 8,586 m.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Al Jazeera, Nepal and China announce Everest height 8,848.86 m (8 Dec 2020) https://www.aljazeera.com/news/2020/12/8/mt-everest-nepal-china-announce-revised-height-at-8848-metres ; Britannica K2 https://www.britannica.com/place/K2 ; Kangchenjunga https://kids.britannica.com/students/article/Kanchenjunga/327923"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D044', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '8,586 metres high', true, 1), ('B', '8,611 metres high', false, 2), ('C', '8,848 metres high', false, 3), ('D', '7,570 metres high', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D044';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The headquarters of UNESCO are in', null, 'UNESCO House is at Place de Fontenoy, Paris.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: UNESCO, UNESCO House Paris https://en.wikipedia.org/wiki/UNESCO_Headquarters ; Britannica https://www.britannica.com/topic/UNESCO"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D045', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'New York', false, 1), ('B', 'Vienna', false, 2), ('C', 'Geneva', false, 3), ('D', 'Paris', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D045';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'World Teachers'' Day is observed every year on', null, 'UNESCO marks 5 October as World Teachers'' Day.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: UNESCO, World Teachers'' Day https://en.unesco.org/commemorations/worldteachersday ; International Literacy Day https://en.unesco.org/commemorations/literacyday"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D046', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '5 October', true, 1), ('B', '10 December', false, 2), ('C', '8 September', false, 3), ('D', '24 January', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D046';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'International Literacy Day, declared by UNESCO, falls on', null, 'It was first celebrated in 1967.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: UNESCO, World Teachers'' Day https://en.unesco.org/commemorations/worldteachersday ; International Literacy Day https://en.unesco.org/commemorations/literacyday"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D047', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '5 October', false, 1), ('B', '21 February', false, 2), ('C', '24 October', false, 3), ('D', '8 September', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D047';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'How many member states does the United Nations have?', null, 'South Sudan became the 193rd member in 2011.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: United Nations, UN at a glance https://www.un.org/en/node/44724 (193 Member States; South Sudan 14 July 2011; founded 1945)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D048', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '51', false, 1), ('B', '201', false, 2), ('C', '150', false, 3), ('D', '193', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D048';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which was the most recent country admitted to the United Nations (as the 193rd member, 2011)?', null, 'South Sudan joined on 14 July 2011.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: United Nations, UN at a glance https://www.un.org/en/node/44724 (193 Member States; South Sudan 14 July 2011; founded 1945)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D049', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Kosovo', false, 1), ('B', 'Palestine', false, 2), ('C', 'South Sudan', true, 3), ('D', 'Timor-Leste', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D049';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The United Nations was founded in', null, 'The UN was established in 1945 with 51 founding members.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: United Nations, UN at a glance https://www.un.org/en/node/44724 (193 Member States; South Sudan 14 July 2011; founded 1945)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D050', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1939', false, 1), ('B', '1957', false, 2), ('C', '1919', false, 3), ('D', '1945', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D050';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Paris Agreement of 2015 aims to keep global warming well below 2 degrees Celsius and to pursue efforts to limit it to', null, 'The 1.5 C figure is the more ambitious aim of the agreement.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: UN, 1.5C: what it means and why it matters https://www.un.org/en/climatechange/science/climate-issues/degrees-matter"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D051', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '3.0 degrees Celsius', false, 1), ('B', '0.5 degrees Celsius', false, 2), ('C', '1.5 degrees Celsius', true, 3), ('D', '1.0 degree Celsius', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D051';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Fields Medal is awarded for outstanding work in', null, 'It is often called the ''Nobel of mathematics''; recipients must be under 40.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: SNL (Norwegian encyclopedia), Fields'' medalje https://snl.no/Fields''_medalje (winner under 40) ; Heidelberg Laureate Forum, the awards https://www.heidelberg-laureate-forum.org/the-awards/"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D052', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mathematics', true, 1), ('B', 'Literature', false, 2), ('C', 'Physics', false, 3), ('D', 'Medicine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D052';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Winners of the Fields Medal must be', null, 'The age limit is 40.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: SNL (Norwegian encyclopedia), Fields'' medalje https://snl.no/Fields''_medalje (winner under 40) ; Heidelberg Laureate Forum, the awards https://www.heidelberg-laureate-forum.org/the-awards/"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D053', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Under 40 years of age', true, 1), ('B', 'Over 60 years of age', false, 2), ('C', 'Teachers by profession', false, 3), ('D', 'Citizens of the host country', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D053';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The chemical symbol of gold is', null, 'Au comes from the Latin aurum; its atomic number is 79.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D054', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Go', false, 1), ('B', 'Au', true, 2), ('C', 'Ag', false, 3), ('D', 'Gd', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D054';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'How many bones does a normal adult human skeleton have?', null, 'An adult has 206 bones.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D055', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '306', false, 1), ('B', '212', false, 2), ('C', '108', false, 3), ('D', '206', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D055';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which gas makes up the largest share of Earth''s atmosphere?', null, 'Nitrogen is about 78 per cent of dry air.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D056', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Carbon dioxide', false, 1), ('B', 'Nitrogen', true, 2), ('C', 'Argon', false, 3), ('D', 'Oxygen', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D056';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Force is measured in which SI unit?', null, 'One newton gives a 1 kg mass an acceleration of 1 m/s squared.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D057', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Newton', true, 1), ('B', 'Joule', false, 2), ('C', 'Pascal', false, 3), ('D', 'Watt', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D057';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which planet in the solar system is the largest?', null, 'Jupiter is the largest planet.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D058', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Neptune', false, 1), ('B', 'Jupiter', true, 2), ('C', 'Saturn', false, 3), ('D', 'Earth', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D058';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which gas do green plants take in from the air for photosynthesis?', null, 'Plants use carbon dioxide and water to make glucose.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D059', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Methane', false, 1), ('B', 'Nitrogen', false, 2), ('C', 'Oxygen', false, 3), ('D', 'Carbon dioxide', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D059';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Common table salt has the chemical formula', null, 'Sodium chloride is NaCl.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D060', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'CaCO3', false, 1), ('B', 'KCl', false, 2), ('C', 'NaOH', false, 3), ('D', 'NaCl', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D060';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the capital city of Australia?', null, 'Canberra is the capital, not Sydney.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D061', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Canberra', true, 1), ('B', 'Melbourne', false, 2), ('C', 'Sydney', false, 3), ('D', 'Perth', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D061';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which planned city replaced Rio de Janeiro as capital of Brazil in 1960?', null, 'Brasilia was built as the new capital and inaugurated in 1960.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D062', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Belo Horizonte', false, 1), ('B', 'Salvador', false, 2), ('C', 'Sao Paulo', false, 3), ('D', 'Brasilia', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D062';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which is the largest hot desert in the world?', null, 'The Sahara in North Africa is the largest hot desert.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D063', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The Gobi', false, 1), ('B', 'The Thar', false, 2), ('C', 'The Kalahari', false, 3), ('D', 'The Sahara', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D063';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which blood group is called the universal red-cell donor?', null, 'O negative red cells can be given to patients of any ABO and Rh group in emergencies.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D064', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A positive', false, 1), ('B', 'B negative', false, 2), ('C', 'AB positive', false, 3), ('D', 'O negative', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D064';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Scurvy is caused by a deficiency of', null, 'Lack of vitamin C causes scurvy.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D065', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Vitamin K', false, 1), ('B', 'Vitamin A', false, 2), ('C', 'Vitamin C', true, 3), ('D', 'Vitamin D', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D065';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Rabindranath Tagore, who founded Visva-Bharati, received the Nobel Prize in', null, 'He won the Nobel Prize in Literature in 1913.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D066', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Medicine', false, 1), ('B', 'Physics', false, 2), ('C', 'Peace', false, 3), ('D', 'Literature', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D066';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The International Court of Justice sits in', null, 'The ICJ''s seat is the Peace Palace in The Hague.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D067', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Geneva', false, 1), ('B', 'Brussels', false, 2), ('C', 'The Hague', true, 3), ('D', 'Vienna', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D067';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Great Barrier Reef lies off the coast of', null, 'It lies off Queensland, Australia.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D068', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Australia', true, 1), ('B', 'Brazil', false, 2), ('C', 'Indonesia', false, 3), ('D', 'South Africa', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D068';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'How many chambers does the human heart have?', null, 'Two atria and two ventricles.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D069', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Four', true, 1), ('B', 'Three', false, 2), ('C', 'Two', false, 3), ('D', 'Five', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D069';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which ocean is the largest on Earth?', null, 'The Pacific covers about a third of the planet.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D070', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The Atlantic Ocean', false, 1), ('B', 'The Indian Ocean', false, 2), ('C', 'The Pacific Ocean', true, 3), ('D', 'The Arctic Ocean', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D070';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A baby searches for a toy hidden under a blanket. According to Piaget, the baby has gained', null, 'Object permanence develops in the sensorimotor stage.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D071', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Egocentrism', false, 1), ('B', 'Object permanence', true, 2), ('C', 'Reversibility', false, 3), ('D', 'Conservation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D071';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A child pours water from a short wide glass into a tall thin glass and says the amount is the same. This shows the child has mastered', null, 'Conservation appears in the concrete operational stage.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D072', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Egocentrism', false, 1), ('B', 'Animism', false, 2), ('C', 'Conservation', true, 3), ('D', 'Centration', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D072';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In Piaget''s theory, fitting new information into an existing scheme is called', null, 'Changing the scheme itself is accommodation.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D073', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Assimilation', true, 1), ('B', 'Adaptation of stages', false, 2), ('C', 'Accommodation', false, 3), ('D', 'Equilibration', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D073';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Piaget called a mental state of balance between existing schemes and new experiences', null, 'Learners seek equilibrium through assimilation and accommodation.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D074', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Centration', false, 1), ('B', 'Disequilibrium', false, 2), ('C', 'Equilibrium', true, 3), ('D', 'Seriation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D074';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Bruner described three modes of representing knowledge. Which one is NOT among them?', null, 'The three modes are enactive, iconic and symbolic.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D075', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Iconic', false, 1), ('B', 'Symbolic', false, 2), ('C', 'Enactive', false, 3), ('D', 'Kinaesthetic', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D075';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Bruner''s idea that topics should be revisited with growing complexity as learners mature is called the', null, 'Each return deepens earlier learning.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D076', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Core curriculum', false, 1), ('B', 'Spiral curriculum', true, 2), ('C', 'Hidden curriculum', false, 3), ('D', 'Null curriculum', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D076';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A pupil starts doing homework to avoid being scolded. According to Skinner, this is', null, 'Removing or avoiding an unpleasant event strengthens the behaviour.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D077', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Negative reinforcement', true, 1), ('B', 'Positive reinforcement', false, 2), ('C', 'Extinction', false, 3), ('D', 'Punishment', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D077';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Giving a sticker each time a child tidies up is an example of', null, 'Adding a pleasant consequence increases the behaviour.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D078', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Negative reinforcement', false, 1), ('B', 'Extinction', false, 2), ('C', 'Modelling', false, 3), ('D', 'Positive reinforcement', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D078';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which schedule of reinforcement makes a learned behaviour most resistant to extinction?', null, 'Unpredictable reward keeps behaviour persistent.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D079', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Continuous reinforcement', false, 1), ('B', 'A variable ratio schedule', true, 2), ('C', 'No reinforcement', false, 3), ('D', 'A fixed interval schedule', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D079';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In Pavlov''s experiment, the food that made the dog salivate naturally is the', null, 'Food is the unconditioned stimulus; the bell becomes the conditioned stimulus.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D080', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Conditioned stimulus', false, 1), ('B', 'Neutral stimulus', false, 2), ('C', 'Unconditioned stimulus', true, 3), ('D', 'Conditioned response', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D080';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Bandura''s idea of self-efficacy means a learner''s', null, 'Self-efficacy influences effort and persistence.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D081', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Fear of failing', false, 1), ('B', 'Habit of repeating answers', false, 2), ('C', 'Belief in their ability to succeed in a task', true, 3), ('D', 'Intelligence quotient', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D081';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'According to Bandura, learning by watching and imitating a model is called', null, 'The Bobo doll studies illustrate it.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D082', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Rote learning', false, 1), ('B', 'Trial and error', false, 2), ('C', 'Latent learning', false, 3), ('D', 'Observational learning', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D082';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Erikson''s psychosocial crisis of adolescence is', null, 'Teenagers explore who they are.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D083', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Integrity versus despair', false, 1), ('B', 'Industry versus inferiority', false, 2), ('C', 'Trust versus mistrust', false, 3), ('D', 'Identity versus role confusion', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D083';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Erikson''s stage in which school-age children face ''industry versus inferiority'' is mainly linked with', null, 'Competence in school tasks builds industry.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D084', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Choosing a career', false, 1), ('B', 'Bonding with a caregiver', false, 2), ('C', 'Success and recognition in schoolwork', true, 3), ('D', 'Raising a family', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D084';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Vygotsky saw children''s private speech (talking to themselves while working) as', null, 'Private speech guides problem solving and later becomes inner speech.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D085', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A tool for self-regulation and thinking', true, 1), ('B', 'A sign of a learning disorder', false, 2), ('C', 'A form of egocentrism that disappears unused', false, 3), ('D', 'A reason to punish talking', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D085';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In Maslow''s hierarchy, which need sits at the top?', null, 'Realising one''s potential is the highest need.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D086', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Self-actualisation', true, 1), ('B', 'Belonging', false, 2), ('C', 'Esteem', false, 3), ('D', 'Safety', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D086';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the cognitive domain of the original Bloom''s taxonomy, the lowest level is', null, 'Recall of facts is the lowest level.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D087', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Synthesis', false, 1), ('B', 'Evaluation', false, 2), ('C', 'Analysis', false, 3), ('D', 'Knowledge (remembering)', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D087';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which Bloom domain deals with attitudes, values and feelings?', null, 'Receiving, responding and valuing belong to the affective domain.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D088', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The cognitive domain', false, 1), ('B', 'The psychomotor domain', false, 2), ('C', 'The affective domain', true, 3), ('D', 'The social domain', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D088';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Assessing a learner''s skills at the start of a unit to find gaps is called', null, 'Diagnostic assessment identifies strengths and weaknesses before teaching.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D089', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Portfolio assessment', false, 1), ('B', 'Diagnostic assessment', true, 2), ('C', 'Norm-referenced assessment', false, 3), ('D', 'Summative assessment', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D089';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A test result compared with a fixed standard of mastery, not with other students, is', null, 'Criterion-referenced scores show what a learner can do.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D090', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Percentile-based', false, 1), ('B', 'Ranking-based', false, 2), ('C', 'Criterion-referenced', true, 3), ('D', 'Norm-referenced', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D090';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A test that gives similar scores when repeated under the same conditions is said to be', null, 'Reliability is consistency; validity is measuring what is meant to be measured.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D091', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Reliable', true, 1), ('B', 'Objective only', false, 2), ('C', 'Norm-based', false, 3), ('D', 'Valid', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D091';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A test is valid when it', null, 'Validity concerns whether scores mean what we claim.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D092', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Gives the same score every time', false, 1), ('B', 'Is short', false, 2), ('C', 'Is easy to mark', false, 3), ('D', 'Measures what it is meant to measure', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D092';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A marking guide that describes levels of performance for each criterion is called a', null, 'Rubrics make marking transparent.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D093', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Checklist of attendance', false, 1), ('B', 'Rubric', true, 2), ('C', 'Cumulative record', false, 3), ('D', 'Timetable', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D093';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A purposeful collection of a learner''s work over time, used for assessment, is a', null, 'Portfolios show growth over time.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D094', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Portfolio', true, 1), ('B', 'Roll book', false, 2), ('C', 'Question bank', false, 3), ('D', 'Syllabus', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D094';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A learner''s IQ by the classical ratio method is calculated as', null, 'A 10-year-old with mental age 12 has IQ 120.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D095', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mental age + chronological age', false, 1), ('B', 'Mental age x chronological age', false, 2), ('C', '(Chronological age / mental age) x 100', false, 3), ('D', '(Mental age / chronological age) x 100', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D095';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A child has mental age 9 and chronological age 12. By the ratio method the IQ is', null, '(9/12) x 100 = 75.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D096', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '108', false, 1), ('B', '90', false, 2), ('C', '133', false, 3), ('D', '75', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D096';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The idea of a general intelligence factor ''g'' was proposed by', null, 'Spearman proposed ''g'' in 1904.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D097', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Alfred Binet', false, 1), ('B', 'Howard Gardner', false, 2), ('C', 'Charles Spearman', true, 3), ('D', 'Robert Sternberg', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D097';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Sternberg''s theory of intelligence has three parts. Which is NOT one of them?', null, 'The triarchic theory: analytical, creative, practical.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D098', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Linguistic', true, 1), ('B', 'Creative', false, 2), ('C', 'Practical', false, 3), ('D', 'Analytical', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D098';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Salamanca Statement of 1994 promoted', null, 'It called for schools to include all children.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D099', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Compulsory military training', false, 1), ('B', 'Inclusive education', true, 2), ('C', 'Separate schools for all disabled children', false, 3), ('D', 'Examination reform', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D099';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The UN Convention on the Rights of the Child was adopted in', null, 'The CRC was adopted by the General Assembly in 1989.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D100', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1948', false, 1), ('B', '1966', false, 2), ('C', '1989', true, 3), ('D', '2006', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D100';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A teacher gives different reading tasks to different groups in the same class according to readiness. This is', null, 'Differentiation adapts content, process or product to learners.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D101', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Rote drilling', false, 1), ('B', 'Lecture method', false, 2), ('C', 'Streaming by examination', false, 3), ('D', 'Differentiated instruction', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D101';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In think-pair-share the learners first', null, 'It structures talk and gives every learner thinking time.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D102', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Think alone, then discuss with a partner, then share with the class', true, 1), ('B', 'Work in large groups for an hour', false, 2), ('C', 'Take a quiz', false, 3), ('D', 'Listen to a lecture silently', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D102';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a flipped classroom, learners typically', null, 'Class time is used for practice and discussion.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D103', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Skip homework', false, 1), ('B', 'Study new content at home and do activities in class', true, 2), ('C', 'Teach the class themselves', false, 3), ('D', 'Attend school on alternate days', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D103';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Carol Dweck is best known for the concept of', null, 'Growth mindset is the belief that ability can develop with effort.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D104', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Operant conditioning', false, 1), ('B', 'Zone of proximal development', false, 2), ('C', 'Growth mindset', true, 3), ('D', 'Multiple intelligences', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D104';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Kolb''s experiential learning cycle begins with', null, 'The cycle: experience, reflect, conceptualise, experiment.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D105', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Active experimentation', false, 1), ('B', 'Reflective observation', false, 2), ('C', 'Concrete experience', true, 3), ('D', 'Abstract conceptualisation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D105';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Malcolm Knowles is associated with', null, 'Andragogy is the art and science of helping adults learn.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D106', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Andragogy (adult learning)', true, 1), ('B', 'Programmed instruction', false, 2), ('C', 'Mastery learning', false, 3), ('D', 'Gestalt psychology', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D106';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Kounin''s term ''withitness'' describes a teacher who', null, 'It helps prevent misbehaviour early.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D107', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Uses humour often', false, 1), ('B', 'Knows what is happening in all parts of the classroom', true, 2), ('C', 'Never leaves the desk', false, 3), ('D', 'Marks promptly', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D107';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The ''hidden curriculum'' means', null, 'It includes norms and attitudes picked up from school life.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D108', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Lessons taught only in private', false, 1), ('B', 'Unwritten lessons about values and behaviour learned in school', true, 2), ('C', 'The secret answer key', false, 3), ('D', 'The syllabus for gifted learners', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D108';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following learning objectives is best written (measurable)?', null, 'Action verbs such as ''list'' can be observed and assessed.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D109', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Students will appreciate soil', false, 1), ('B', 'Students will list three causes of soil erosion', true, 2), ('C', 'Students will be exposed to erosion', false, 3), ('D', 'Students will know about erosion', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D109';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Dyslexia is mainly a difficulty with', null, 'It is a specific learning difficulty in reading.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D110', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Reading and decoding words', true, 1), ('B', 'Arithmetic only', false, 2), ('C', 'Walking', false, 3), ('D', 'Hearing', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D110';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A student with strong ability in a subject who is bored by the regular pace is best helped by', null, 'Enrichment keeps able learners challenged.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D111', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Moving to a lower class', false, 1), ('B', 'Repeating the same work', false, 2), ('C', 'Ignoring the student', false, 3), ('D', 'Enrichment and extension tasks', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D111';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The ''wait time'' technique in questioning means', null, 'Longer wait time improves the quality of answers.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D112', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Waiting for the bell', false, 1), ('B', 'Pausing a few seconds after asking a question before choosing a student', true, 2), ('C', 'Giving answers immediately', false, 3), ('D', 'Calling only volunteers', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D112';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Herbart''s five formal steps of teaching begin with', null, 'The steps: preparation, presentation, association, generalisation, application.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D113', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Preparation', true, 1), ('B', 'Presentation', false, 2), ('C', 'Comparison', false, 3), ('D', 'Application', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D113';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Nai Talim (basic education) scheme, centred on productive craft work, was proposed by', null, 'Nai Talim was announced in 1937.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D114', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mahatma Gandhi', true, 1), ('B', 'Swami Vivekananda', false, 2), ('C', 'Sri Aurobindo', false, 3), ('D', 'Rabindranath Tagore', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D114';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In an inclusive classroom, the abbreviation IEP stands for', null, 'An IEP sets personalised goals and supports for a learner with special needs.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D115', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Integrated English Programme', false, 1), ('B', 'Internal Examination Policy', false, 2), ('C', 'Institutional Evaluation Procedure', false, 3), ('D', 'Individualised Education Plan', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D115';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Piaget''s preoperational stage covers roughly the ages of', null, 'Symbolic thinking grows but logic is intuitive.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D116', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '7 to 11 years', false, 1), ('B', 'Birth to 2 years', false, 2), ('C', '11 years onwards', false, 3), ('D', '2 to 7 years', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D116';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In Vygotsky''s theory, the ''more knowledgeable other'' is', null, 'Peers, parents or teachers can all play this role.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D117', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Only the class teacher', false, 1), ('B', 'A textbook author', false, 2), ('C', 'Anyone with a higher skill level in a task who helps the learner', true, 3), ('D', 'The head of school', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D117';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of Thorndike''s laws holds that stimulus-response bonds grow stronger with repetition and weaker with disuse?', null, 'Practice strengthens bonds; disuse weakens them.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D118', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Law of Primacy', false, 1), ('B', 'Law of Readiness', false, 2), ('C', 'Law of Exercise', true, 3), ('D', 'Law of Effect', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D118';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Kohler''s experiments with chimpanzees led to the idea of', null, 'Gestalt psychologists emphasised sudden understanding of a whole problem.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D119', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Rote learning', false, 1), ('B', 'Observational learning', false, 2), ('C', 'Operant conditioning', false, 3), ('D', 'Insight learning', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D119';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which feature is essential in Johnson and Johnson''s cooperative learning?', null, 'Members must feel they succeed only when the group does.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D120', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Silent individual work', false, 1), ('B', 'One member doing all the work', false, 2), ('C', 'Positive interdependence among group members', true, 3), ('D', 'Competition among members', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D120';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Testing the same learners twice with the same test to check the consistency of scores is a check of', null, 'Stable scores across occasions show reliability.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D121', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Predictive validity', false, 1), ('B', 'Content validity', false, 2), ('C', 'Face validity', false, 3), ('D', 'Test-retest reliability', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D121';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A short written response at the end of a lesson that tells the teacher what students understood is an ''exit ticket''. It is an example of', null, 'It guides the next lesson, not a final grade.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D122', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Board examination', false, 1), ('B', 'Summative assessment', false, 2), ('C', 'Placement test', false, 3), ('D', 'Formative assessment', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D122';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Setting clear routines and expectations at the start of the year is an example of', null, 'Prevention works better than reacting to misbehaviour.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D123', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Proactive classroom management', true, 1), ('B', 'Reactive discipline', false, 2), ('C', 'Corporal punishment', false, 3), ('D', 'Remedial teaching', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D123';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of these is a psychomotor learning outcome?', null, 'Psychomotor outcomes involve physical skill.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D124', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Valuing electrical safety', false, 1), ('B', 'Naming three types of circuit', false, 2), ('C', 'Explaining Ohm''s law in words', false, 3), ('D', 'Assembling a simple electric circuit correctly', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D124';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Rousseau''s book ''Emile'' is mainly about', null, 'Rousseau argued that education should follow natural development.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Standard textbook/reference fact; not individually web-checked (well-established)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D125', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The history of Europe', false, 1), ('B', 'Rules of grammar', false, 2), ('C', 'Education according to the child''s nature', true, 3), ('D', 'School administration', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D125';
commit;

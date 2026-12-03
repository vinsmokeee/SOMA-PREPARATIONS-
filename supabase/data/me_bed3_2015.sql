-- ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'teacher-aptitude'), 'basic-data-interpretation', 'Basic data interpretation' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'teacher-aptitude'), 'general-awareness', 'General awareness' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'teacher-aptitude'), 'logical-reasoning', 'Logical reasoning' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'teacher-aptitude'), 'problem-solving', 'Problem solving' on conflict (subject_id, slug) do nothing;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the pair that best represents a similar relationship to the one expressed in the pair PETAL : FLOWER.', null, 'A petal is a part of a flower, as a tyre is a part of a bicycle.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'A1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'SALT : PEPPER', false, 1), ('B', 'SANDAL : SHOES', false, 2), ('C', 'TYRE : BICYCLE', true, 3), ('D', 'BASE : BALL', false, 4)) as v(label, body, ok, pos) where me_q.key = 'A1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the pair that best represents a similar relationship to the one expressed in the pair SOUND : CACOPHONY.', null, 'A cacophony is a harsh, unpleasant sound; a stench is an unpleasant smell.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'A2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'SPEECH : ORATION', false, 1), ('B', 'SIGHT : PANORAMA', false, 2), ('C', 'TOUCH : MASSAGE', false, 3), ('D', 'SMELL : STENCH', true, 4)) as v(label, body, ok, pos) where me_q.key = 'A2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Look at this series: 22, 21, 23, 22, 24, 23, ... What number should come next?', null, '-1, +2 alternately: 23 + 2 = 25.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'A3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '24', false, 1), ('B', '25', true, 2), ('C', '22', false, 3), ('D', '26', false, 4)) as v(label, body, ok, pos) where me_q.key = 'A3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Look at this series: 7, 10, 8, 11, 9, 12, ... What number should come next?', null, '+3, -2 alternately: 12 - 2 = 10.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'A4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '10', true, 1), ('B', '13', false, 2), ('C', '7', false, 3), ('D', '12', false, 4)) as v(label, body, ok, pos) where me_q.key = 'A4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Look at this series: 1.5, 2.3, 3.1, 3.9, ... What number should come next?', null, 'Add 0.8 each time: 3.9 + 0.8 = 4.7.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'A5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '5.1', false, 1), ('B', '4.4', false, 2), ('C', '4.7', true, 3), ('D', '4.2', false, 4)) as v(label, body, ok, pos) where me_q.key = 'A5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Look at this series: 201, 202, 204, 207, ... What number should come next?', null, 'Add 1, 2, 3, then 4: 207 + 4 = 211.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'A6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '211', true, 1), ('B', '205', false, 2), ('C', '210', false, 3), ('D', '208', false, 4)) as v(label, body, ok, pos) where me_q.key = 'A6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Look at this series: 8, 6, 9, 23, 87, ... What number should come next?', null, 'x1 - 2, x2 - 3, x3 - 4, x4 - 5, so next is 87 x 5 - 6 = 429.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'A7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '226', false, 1), ('B', '128', false, 2), ('C', '429', true, 3), ('D', '324', false, 4)) as v(label, body, ok, pos) where me_q.key = 'A7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Look carefully for the pattern, and then choose which pair of numbers comes next: 28, 25, 5, 21, 18, 5, 14', null, 'The main series goes -3, -4 alternately (28, 25, 21, 18, 14, 11) and 5 is put in after every two numbers: 14, 11, 5.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'A8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '5, 10', false, 1), ('B', '10, 7', false, 2), ('C', '11, 5', true, 3), ('D', '11, 8', false, 4)) as v(label, body, ok, pos) where me_q.key = 'A8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Look carefully for the pattern, and then choose which pair of numbers comes next: 8, 11, 21, 15, 18, 21, 22', null, 'Main series +3, +4 alternately (8, 11, 15, 18, 22, 25) with 21 after every two numbers: 22, 25, 21.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'A9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '25, 21', true, 1), ('B', '25, 18', false, 2), ('C', '24, 21', false, 3), ('D', '25, 29', false, 4)) as v(label, body, ok, pos) where me_q.key = 'A9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Look carefully for the pattern, and then choose which pair of numbers comes next: 9, 16, 23, 30, 37, 44, 51', null, 'Add 7 each time: 58, 65.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'A10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '58, 65', true, 1), ('B', '56, 62', false, 2), ('C', '59, 66', false, 3), ('D', '58, 66', false, 4)) as v(label, body, ok, pos) where me_q.key = 'A10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Look carefully for the pattern, and then choose which pair of numbers comes next: 84, 78, 72, 66, 60, 54, 48', null, 'Subtract 6 each time: 42, 36.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'A11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '40, 34', false, 1), ('B', '42, 32', false, 2), ('C', '42, 36', true, 3), ('D', '44, 34', false, 4)) as v(label, body, ok, pos) where me_q.key = 'A11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Look carefully for the pattern, and then choose which pair of numbers comes next: 20, 20, 17, 17, 14, 14, 11', null, 'Each number is written twice, then 3 is subtracted: 11, 11, 8, 8 - so 11 then 8 come next.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'A12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '11, 11', false, 1), ('B', '8, 8', false, 2), ('C', '11, 8', true, 3), ('D', '8, 11', false, 4)) as v(label, body, ok, pos) where me_q.key = 'A12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Look carefully for the pattern, and then choose which pair of numbers comes next: 42, 40, 38, 35, 33, 31, 28', null, 'Subtract 2, 2, 3 and repeat: 28 - 2 = 26, 26 - 2 = 24.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'A13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '25, 23', false, 1), ('B', '26, 24', true, 2), ('C', '25, 22', false, 3), ('D', '26, 23', false, 4)) as v(label, body, ok, pos) where me_q.key = 'A13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Look carefully for the pattern, and then choose which pair of numbers comes next: 6, 10, 14, 18, 22, 26, 30', null, 'Add 4 each time: 34, 38.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'A14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '34, 36', false, 1), ('B', '36, 40', false, 2), ('C', '34, 38', true, 3), ('D', '33, 37', false, 4)) as v(label, body, ok, pos) where me_q.key = 'A14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Look carefully for the pattern, and then choose which pair of numbers comes next: 8, 12, 9, 13, 10, 14, 11', null, 'Two series: 8, 9, 10, 11, 12 and 12, 13, 14, 15. Next come 15 and 12.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'A15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '8, 15', false, 1), ('B', '15, 12', true, 2), ('C', '14, 11', false, 3), ('D', '15, 19', false, 4)) as v(label, body, ok, pos) where me_q.key = 'A15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Look carefully for the pattern, and then choose which pair of numbers comes next: 2, 44, 4, 41, 6, 38, 8', null, 'Two series: 2, 4, 6, 8, 10 and 44, 41, 38, 35. Next come 35 and 10.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'A16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '35, 10', true, 1), ('B', '10, 12', false, 2), ('C', '34, 9', false, 3), ('D', '35, 32', false, 4)) as v(label, body, ok, pos) where me_q.key = 'A16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Look carefully for the pattern, and then choose which pair of numbers comes next: 17, 32, 19, 29, 21, 26, 23', null, 'Two series: 17, 19, 21, 23, 25 (+2) and 32, 29, 26, 23 (-3). Next come 23 and 25.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'A17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '20, 22', false, 1), ('B', '25, 25', false, 2), ('C', '25, 22', false, 3), ('D', '23, 25', true, 4)) as v(label, body, ok, pos) where me_q.key = 'A17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Look at this series: F2, __, D8, C16, B32, ... What should fill the blank?', null, 'Letters go back one (F, E, D, C, B) and numbers double (2, 4, 8, 16, 32): E4.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'A18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'E3', false, 1), ('B', 'E4', true, 2), ('C', 'A16', false, 3), ('D', 'G4', false, 4)) as v(label, body, ok, pos) where me_q.key = 'A18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Look at this series: 664, 332, 340, 170, ____, 89, ... What number should fill the blank?', null, 'Divide by 2, then add 8, alternately: 170 + 8 = 178, 178 / 2 = 89.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'A19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '109', false, 1), ('B', '85', false, 2), ('C', '178', true, 3), ('D', '97', false, 4)) as v(label, body, ok, pos) where me_q.key = 'A19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Look at this series: 1/9, 1/3, 1, ____, 9, ... What number should fill the blank?', null, 'Multiply by 3 each time: 1 x 3 = 3.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'A20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '27', false, 1), ('B', '2/3', false, 2), ('C', '6', false, 3), ('D', '3', true, 4)) as v(label, body, ok, pos) where me_q.key = 'A20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Look at this series: 0.15, 0.3, ____, 1.2, 2.4, ... What number should fill the blank?', null, 'Each number doubles: 0.3 x 2 = 0.6.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'A21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0.9', false, 1), ('B', '0.006', false, 2), ('C', '0.6', true, 3), ('D', '4.8', false, 4)) as v(label, body, ok, pos) where me_q.key = 'A21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Look at this series: 70, 71, 76, __, 81, 86, 70, 91, ... What number should fill the blank?', null, 'The series 71, 76, 81, 86, 91 goes up by 5, and 70 is put in after every two numbers.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'A22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '96', false, 1), ('B', '71', false, 2), ('C', '70', true, 3), ('D', '80', false, 4)) as v(label, body, ok, pos) where me_q.key = 'A22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If 4, 7, 9 gives 12 and 1, 1, 4 gives 4, then what does 2, 5, 6 give?', null, 'Second + third - first: 7 + 9 - 4 = 12; 1 + 4 - 1 = 4; so 5 + 6 - 2 = 9.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'A23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '9', true, 1), ('B', '4', false, 2), ('C', '8', false, 3), ('D', '6', false, 4)) as v(label, body, ok, pos) where me_q.key = 'A23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which number replaces the letter W? (see the figure: 1, 5, 13 on top, 29 in the centre, 61, 125, W below)', null, 'Each number is twice the one before plus 3: 1, 5, 13, 29, 61, 125, then 125 x 2 + 3 = 253.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, '/papers/me/bed3-2015-wheel.png')
  returning id
)
insert into me_q select 'A25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'A25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '234', false, 1), ('B', '341', false, 2), ('C', '253', true, 3), ('D', '321', false, 4)) as v(label, body, ok, pos) where me_q.key = 'A25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Look at the following set of 8 numbers: 93, 43, 93, 91, 67, 37, 99, 93. How would the mode change if the number 31 were added to the set?', null, 'The mode is 93 (it appears three times). Adding 31 once does not change that.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'B26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'B26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Decrease', false, 1), ('B', 'Cannot be determined.', false, 2), ('C', 'Increase', false, 3), ('D', 'No change', true, 4)) as v(label, body, ok, pos) where me_q.key = 'B26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The line graph shows the number of student absentees each month from September to June (Sep 4, Oct 4, Nov 7, Dec 5, Jan 3, Feb 5, Mar 6, Apr 3, May 4, Jun 6). What was the total number of student absentees during the three-month period of September, October and November?', null, '4 + 4 + 7 = 15.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, '/papers/me/bed3-2015-absentees.png')
  returning id
)
insert into me_q select 'B27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'B27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '15', true, 1), ('B', '8', false, 2), ('C', '12', false, 3), ('D', '11', false, 4)) as v(label, body, ok, pos) where me_q.key = 'B27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The bar graph shows the number of voters in five gewogs: Zobel, Shingkhar, Gomdar, Darla and Chumey. Which gewog has the most voters?', null, 'Darla''s bar is by far the longest (about 1,600 voters).', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, '/papers/me/bed3-2015-voters.png')
  returning id
)
insert into me_q select 'B28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'B28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Gomdar', false, 1), ('B', 'Chumey', false, 2), ('C', 'Darla', true, 3), ('D', 'Zobel', false, 4)) as v(label, body, ok, pos) where me_q.key = 'B28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The odd one out in the following is', null, 'Quartiles, deciles and the median are partition values that divide ordered data into equal parts (the median is the 2nd quartile); the mode is not.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'B29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'B29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Median', false, 1), ('B', 'Mode', true, 2), ('C', 'Quartiles', false, 3), ('D', 'Deciles', false, 4)) as v(label, body, ok, pos) where me_q.key = 'B29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The frequency table shows the number of visits to a pan shop last week. Visits 0, 1, 2, 3, 4, 5 had frequencies 1, 17, 6, 4, 10, 12. How many people went to the pan shop more than 3 times?', null, 'More than 3 means 4 or 5 visits: 10 + 12 = 22.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'B30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'B30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '4', false, 1), ('B', '10', false, 2), ('C', '24', false, 3), ('D', '22', true, 4)) as v(label, body, ok, pos) where me_q.key = 'B30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The bar graph shows the sales of five products of a cosmetic company in 1995 and 2000 (in lakh packs): Lipsticks 20.15 and 48.17; Nail enamels 5.93 and 37.76; Talcum powder 14.97 and 29.14; Shampoos 7.88 and 12.21; Conditioners 5.01 and 10.19. By what percent was the sale of lipsticks in 2000 more than the sales of nail enamels in the same year (rounded off to the whole number)?', null, '(48.17 - 37.76) / 37.76 = 10.41 / 37.76 = 27.6%, about 28%.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, '/papers/me/bed3-2015-cosmetics-bar.png')
  returning id
)
insert into me_q select 'B31', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'B31' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '33%', false, 1), ('B', '31%', false, 2), ('C', '28%', true, 3), ('D', '22%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'B31';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The bar graph shows the sales of five products of a cosmetic company in 1995 and 2000 (in lakh packs): Lipsticks 20.15 and 48.17; Nail enamels 5.93 and 37.76; Talcum powder 14.97 and 29.14; Shampoos 7.88 and 12.21; Conditioners 5.01 and 10.19. During the period 1995-2000, the minimum rate of increase in sales was in the case of', null, 'Increases: lipsticks 139%, nail enamels 537%, talcum powder 95%, shampoos 55%: shampoos is the smallest.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, '/papers/me/bed3-2015-cosmetics-bar.png')
  returning id
)
insert into me_q select 'B32', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'B32' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Lipsticks', false, 1), ('B', 'Talcum powders', false, 2), ('C', 'Shampoos', true, 3), ('D', 'Nail enamels', false, 4)) as v(label, body, ok, pos) where me_q.key = 'B32';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The bar graph shows the sales of five products of a cosmetic company in 1995 and 2000 (in lakh packs): Lipsticks 20.15 and 48.17; Nail enamels 5.93 and 37.76; Talcum powder 14.97 and 29.14; Shampoos 7.88 and 12.21; Conditioners 5.01 and 10.19. What is the approximate ratio of the sales of nail enamels in 2000 to the sales of talcum powders in 1995?', null, '37.76 / 14.97 = 2.52, about 5:2.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, '/papers/me/bed3-2015-cosmetics-bar.png')
  returning id
)
insert into me_q select 'B33', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'B33' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '5:2', true, 1), ('B', '4:3', false, 2), ('C', '2:1', false, 3), ('D', '7:2', false, 4)) as v(label, body, ok, pos) where me_q.key = 'B33';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The bar graph shows the sales of five products of a cosmetic company in 1995 and 2000 (in lakh packs): Lipsticks 20.15 and 48.17; Nail enamels 5.93 and 37.76; Talcum powder 14.97 and 29.14; Shampoos 7.88 and 12.21; Conditioners 5.01 and 10.19. The sales have increased nearly 55% from 1995 to 2000 in the case of', null, 'Shampoos: (12.21 - 7.88) / 7.88 = 55%. Conditioners rose about 103%.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, '/papers/me/bed3-2015-cosmetics-bar.png')
  returning id
)
insert into me_q select 'B34', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'B34' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Conditioners', false, 1), ('B', 'Nail enamels', false, 2), ('C', 'Lipsticks', false, 3), ('D', 'Shampoos', true, 4)) as v(label, body, ok, pos) where me_q.key = 'B34';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The bar graph shows the sales of five products of a cosmetic company in 1995 and 2000 (in lakh packs): Lipsticks 20.15 and 48.17; Nail enamels 5.93 and 37.76; Talcum powder 14.97 and 29.14; Shampoos 7.88 and 12.21; Conditioners 5.01 and 10.19. By what percent were the sales of conditioners in 1995 less than the sales of shampoos in 1995 (to the nearest natural number)?', null, '(7.88 - 5.01) / 7.88 = 2.87 / 7.88 = 36.4%, about 36%.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, '/papers/me/bed3-2015-cosmetics-bar.png')
  returning id
)
insert into me_q select 'B35', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'B35' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '36%', true, 1), ('B', '29%', false, 2), ('C', '57%', false, 3), ('D', '25%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'B35';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The line graph gives the percentage of students who qualified in an examination out of those who appeared: 1994 30%, 1995 50%, 1996 60%, 1997 50%, 1998 80%, 1999 80%, 2000 60%. In which of the following pairs of years was there a maximum difference between the percentages of students who qualified?', null, 'Differences: 20, 10, 30 and 0 percentage points; 1997-1998 is the largest.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, '/papers/me/bed3-2015-qualified-line.png')
  returning id
)
insert into me_q select 'B36', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'B36' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1995 and 1996', false, 1), ('B', '1997 and 1998', true, 2), ('C', '1994 and 1995', false, 3), ('D', '1998 and 1999', false, 4)) as v(label, body, ok, pos) where me_q.key = 'B36';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The line graph gives the percentage of students who qualified in an examination out of those who appeared: 1994 30%, 1995 50%, 1996 60%, 1997 50%, 1998 80%, 1999 80%, 2000 60%. In which pair of years was the number of students qualified the same?', null, 'The graph gives only percentages; without the number who appeared each year the numbers qualified cannot be compared.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, '/papers/me/bed3-2015-qualified-line.png')
  returning id
)
insert into me_q select 'B37', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'B37' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1995 and 2000', false, 1), ('B', '1995 and 1997', false, 2), ('C', 'Data inadequate', true, 3), ('D', '1998 and 1999', false, 4)) as v(label, body, ok, pos) where me_q.key = 'B37';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The line graph gives the percentage of students who qualified in an examination out of those who appeared: 1994 30%, 1995 50%, 1996 60%, 1997 50%, 1998 80%, 1999 80%, 2000 60%. If the number of students qualified in 1998 was 21,200, what was the number of students who appeared in 1998?', null, '80% appeared = 21,200, so appeared = 21,200 / 0.8 = 26,500.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, '/papers/me/bed3-2015-qualified-line.png')
  returning id
)
insert into me_q select 'B38', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'B38' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '32,000', false, 1), ('B', '25,000', false, 2), ('C', '28,500', false, 3), ('D', '26,500', true, 4)) as v(label, body, ok, pos) where me_q.key = 'B38';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The line graph gives the percentage of students who qualified in an examination out of those who appeared: 1994 30%, 1995 50%, 1996 60%, 1997 50%, 1998 80%, 1999 80%, 2000 60%. If the total number of students who appeared in 1996 and 1997 together was 47,400, what was the total number of students qualified in these two years?', null, '1996 (60%) and 1997 (50%) have different rates, so the split of the 47,400 between the two years is needed; it is not given.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, '/papers/me/bed3-2015-qualified-line.png')
  returning id
)
insert into me_q select 'B39', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'B39' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '32,100', false, 1), ('B', 'Data inadequate', true, 2), ('C', '34,700', false, 3), ('D', '31,500', false, 4)) as v(label, body, ok, pos) where me_q.key = 'B39';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The line graph gives the percentage of students who qualified in an examination out of those who appeared: 1994 30%, 1995 50%, 1996 60%, 1997 50%, 1998 80%, 1999 80%, 2000 60%. The total number of students qualified in 1999 and 2000 together was 33,500 and the number of students who appeared in 1999 was 26,500. What was the number of candidates who appeared in 2000?', null, 'Qualified in 1999 = 80% of 26,500 = 21,200; in 2000 = 33,500 - 21,200 = 12,300 = 60% of the candidates, so 12,300 / 0.6 = 20,500.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, '/papers/me/bed3-2015-qualified-line.png')
  returning id
)
insert into me_q select 'B40', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'B40' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '24,500', false, 1), ('B', '20,500', true, 2), ('C', '22,000', false, 3), ('D', '19,000', false, 4)) as v(label, body, ok, pos) where me_q.key = 'B40';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The circle graph shows a country''s spending on sports in a year (central angles): Cricket 81°, Hockey 63°, Football 54°, Basketball 50°, Tennis 45°, Golf 36°, Others 31°. What percent of total spending is spent on golf?', null, '36 / 360 = 10%.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, '/papers/me/bed3-2015-sports-pie.png')
  returning id
)
insert into me_q select 'B41', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'B41' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '36%', false, 1), ('B', '20%', false, 2), ('C', '12.5%', false, 3), ('D', '10%', true, 4)) as v(label, body, ok, pos) where me_q.key = 'B41';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The circle graph shows a country''s spending on sports in a year (central angles): Cricket 81°, Hockey 63°, Football 54°, Basketball 50°, Tennis 45°, Golf 36°, Others 31°. How much percent more is spent on hockey than on golf?', null, '(63 - 36) / 36 = 27 / 36 = 75%.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, '/papers/me/bed3-2015-sports-pie.png')
  returning id
)
insert into me_q select 'B42', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'B42' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '37.5%', false, 1), ('B', '75%', true, 2), ('C', '35%', false, 3), ('D', '27%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'B42';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The circle graph shows a country''s spending on sports in a year (central angles): Cricket 81°, Hockey 63°, Football 54°, Basketball 50°, Tennis 45°, Golf 36°, Others 31°. If the total amount spent on sports during the year was Nu 18,00,000, the amount spent on basketball exceeds the amount spent on tennis by', null, '(50 - 45) / 360 x 18,00,000 = 5 x 5,000 = Nu 25,000.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, '/papers/me/bed3-2015-sports-pie.png')
  returning id
)
insert into me_q select 'B43', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'B43' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Nu 41,000', false, 1), ('B', 'Nu 37,500', false, 2), ('C', 'Nu 36,000', false, 3), ('D', 'Nu 25,000', true, 4)) as v(label, body, ok, pos) where me_q.key = 'B43';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The circle graph shows a country''s spending on sports in a year (central angles): Cricket 81°, Hockey 63°, Football 54°, Basketball 50°, Tennis 45°, Golf 36°, Others 31°. How much percent (to the nearest whole number) less is spent on football than on cricket?', null, '(81 - 54) / 81 = 27 / 81 = 33.3%, about 33%.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, '/papers/me/bed3-2015-sports-pie.png')
  returning id
)
insert into me_q select 'B44', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'B44' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '23%', false, 1), ('B', '33%', true, 2), ('C', '27%', false, 3), ('D', '37%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'B44';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The circle graph shows a country''s spending on sports in a year (central angles): Cricket 81°, Hockey 63°, Football 54°, Basketball 50°, Tennis 45°, Golf 36°, Others 31°. If the total amount spent on sports during the year was Nu 20 lakh, the amount spent on cricket and hockey together was', null, '(81 + 63) / 360 = 144 / 360 = 40%; 40% of 20,00,000 = Nu 8,00,000.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, '/papers/me/bed3-2015-sports-pie.png')
  returning id
)
insert into me_q select 'B45', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'B45' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Nu 80,000', false, 1), ('B', 'Nu 12,00,000', false, 2), ('C', 'Nu 16,00,000', false, 3), ('D', 'Nu 8,00,000', true, 4)) as v(label, body, ok, pos) where me_q.key = 'B45';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Number of batteries of each type sold by a company (numbers in 100s):
Year | 4AH | 7AH | 32AH | 35AH | 55AH | Total
1992 | 75 | 144 | 114 | 102 | 108 | 543
1993 | 90 | 126 | 102 | 84 | 126 | 528
1994 | 96 | 114 | 75 | 105 | 135 | 525
1995 | 105 | 90 | 150 | 90 | 75 | 510
1996 | 90 | 75 | 135 | 75 | 90 | 465
1997 | 105 | 60 | 165 | 45 | 120 | 495
1998 | 115 | 85 | 160 | 100 | 145 | 605
What was the approximate percentage increase in the sales of 55AH batteries in 1998 compared to 1992?', null, '(145 - 108) / 108 = 37 / 108 = 34.3%, about 34%.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'B46', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'B46' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '34%', true, 1), ('B', '28%', false, 2), ('C', '33%', false, 3), ('D', '31%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'B46';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Number of batteries of each type sold by a company (numbers in 100s):
Year | 4AH | 7AH | 32AH | 35AH | 55AH | Total
1992 | 75 | 144 | 114 | 102 | 108 | 543
1993 | 90 | 126 | 102 | 84 | 126 | 528
1994 | 96 | 114 | 75 | 105 | 135 | 525
1995 | 105 | 90 | 150 | 90 | 75 | 510
1996 | 90 | 75 | 135 | 75 | 90 | 465
1997 | 105 | 60 | 165 | 45 | 120 | 495
1998 | 115 | 85 | 160 | 100 | 145 | 605
For which battery is the total sales of all seven years the maximum?', null, 'Totals: 4AH 676, 7AH 694, 32AH 901, 35AH 601 (hundreds): 32AH is the largest.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'B47', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'B47' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '32AH', true, 1), ('B', '7AH', false, 2), ('C', '4AH', false, 3), ('D', '35AH', false, 4)) as v(label, body, ok, pos) where me_q.key = 'B47';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Number of batteries of each type sold by a company (numbers in 100s):
Year | 4AH | 7AH | 32AH | 35AH | 55AH | Total
1992 | 75 | 144 | 114 | 102 | 108 | 543
1993 | 90 | 126 | 102 | 84 | 126 | 528
1994 | 96 | 114 | 75 | 105 | 135 | 525
1995 | 105 | 90 | 150 | 90 | 75 | 510
1996 | 90 | 75 | 135 | 75 | 90 | 465
1997 | 105 | 60 | 165 | 45 | 120 | 495
1998 | 115 | 85 | 160 | 100 | 145 | 605
What is the difference in the number of 35AH batteries sold in 1993 and 1997?', null, '84 - 45 = 39 hundred = 3,900.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'B48', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'B48' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2,400', false, 1), ('B', '3,500', false, 2), ('C', '3,900', true, 3), ('D', '2,900', false, 4)) as v(label, body, ok, pos) where me_q.key = 'B48';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Number of batteries of each type sold by a company (numbers in 100s):
Year | 4AH | 7AH | 32AH | 35AH | 55AH | Total
1992 | 75 | 144 | 114 | 102 | 108 | 543
1993 | 90 | 126 | 102 | 84 | 126 | 528
1994 | 96 | 114 | 75 | 105 | 135 | 525
1995 | 105 | 90 | 150 | 90 | 75 | 510
1996 | 90 | 75 | 135 | 75 | 90 | 465
1997 | 105 | 60 | 165 | 45 | 120 | 495
1998 | 115 | 85 | 160 | 100 | 145 | 605
In which year was the percentage of 4AH batteries sold to the total number of batteries sold the minimum?', null, 'Shares: 1992 75/543 = 13.8%, 1994 18.3%, 1997 21.2%, 1998 19.0%: 1992 is the lowest.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'B49', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'B49' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1997', false, 1), ('B', '1992', true, 2), ('C', '1998', false, 3), ('D', '1994', false, 4)) as v(label, body, ok, pos) where me_q.key = 'B49';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Number of batteries of each type sold by a company (numbers in 100s):
Year | 4AH | 7AH | 32AH | 35AH | 55AH | Total
1992 | 75 | 144 | 114 | 102 | 108 | 543
1993 | 90 | 126 | 102 | 84 | 126 | 528
1994 | 96 | 114 | 75 | 105 | 135 | 525
1995 | 105 | 90 | 150 | 90 | 75 | 510
1996 | 90 | 75 | 135 | 75 | 90 | 465
1997 | 105 | 60 | 165 | 45 | 120 | 495
1998 | 115 | 85 | 160 | 100 | 145 | 605
For which battery was there a continuous decrease in sales from 1992 to 1997?', null, '7AH: 144, 126, 114, 90, 75, 60 - falls every year.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'B50', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'B50' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '4AH', false, 1), ('B', '7AH', true, 2), ('C', '32AH', false, 3), ('D', '35AH', false, 4)) as v(label, body, ok, pos) where me_q.key = 'B50';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The value of x + x(xˣ) when x = 2 is:', null, '2 + 2 x 2² = 2 + 8 = 10.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C51', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C51' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '10', true, 1), ('B', '36', false, 2), ('C', '18', false, 3), ('D', '16', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C51';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Mr. Penjore sold two books at Nu 120 each. Based on the cost, his profit on one was 20% and his loss on the other was 20%. On the sale of the books, he:', null, 'Costs: 120 / 1.2 = 100 and 120 / 0.8 = 150, total 250. He received 240, so he lost Nu 10.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C52', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C52' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Lost Nu 10', true, 1), ('B', 'Lost Nu 40', false, 2), ('C', 'Gained Nu 40', false, 3), ('D', 'Broke even', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C52';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The distance light travels in one year is approximately 5,870,000,000,000 miles. The distance light travels in 100 years is:', null, '5.87 x 10¹² x 10² = 5.87 x 10¹⁴ = 587 x 10¹² miles.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C53', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C53' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '587 x 10¹⁰ miles', false, 1), ('B', '587 x 10⁻¹⁰ miles', false, 2), ('C', '587 x 10¹² miles', true, 3), ('D', '587 x 10⁸ miles', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C53';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If 10²ʸ = 25, then 10⁻ʸ equals:', null, '10²ʸ = 25 gives 10ʸ = 5, so 10⁻ʸ = 1/5.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C54', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C54' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '-1/25', false, 1), ('B', '-1/5', false, 2), ('C', '1/25', false, 3), ('D', '1/5', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C54';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following could NOT be the lengths of the sides of a right-angled triangle?', null, '3² + 6² = 45, not 81 (and 3 + 6 = 9 cannot even make a triangle).', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C55', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C55' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '5, 12, 13', false, 1), ('B', '3, 4, 5', false, 2), ('C', '3, 6, 9', true, 3), ('D', '6, 8, 10', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C55';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Consider the expression (a² - b²)/(a + b). If a and b are both positive, which of the following is the simplification of the expression?', null, 'a² - b² = (a + b)(a - b), so the fraction is a - b.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C56', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C56' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ab', false, 1), ('B', 'a - b', true, 2), ('C', 'a + b', false, 3), ('D', 'It cannot be simplified further', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C56';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Two equal circles are cut out of a rectangle of card of dimensions 16 by 8. The circles have the maximum diameter possible. What is the approximate area of the card remaining after the circles have been cut out?', null, 'Each circle has diameter 8 (radius 4): 2 x 16π = 100.5. 128 - 100.5 = 27.5, about 28.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, '/papers/me/bed3-2015-two-circles.png')
  returning id
)
insert into me_q select 'C57', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C57' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '28', true, 1), ('B', '50', false, 2), ('C', '104', false, 3), ('D', '13', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C57';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The rotation that the hour hand of a clock makes between noon and 2.30 in the afternoon of the same day is', null, 'The hour hand turns 30 degrees an hour: 2.5 x 30 = 75 degrees.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C58', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C58' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '180 degrees', false, 1), ('B', '720 degrees', false, 2), ('C', '75 degrees', true, 3), ('D', '120 degrees', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C58';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A and B are equidistant from the line l, on opposite sides of it, and AB is perpendicular to l (see the figure). How many circles can be drawn with their centres on the line l that pass through both A and B?', null, 'Every point of l is the same distance from A and from B (l is the perpendicular bisector of AB), so any point of l can be a centre: infinitely many circles.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, '/papers/me/bed3-2015-circle-line.png')
  returning id
)
insert into me_q select 'C59', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C59' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1', false, 1), ('B', '2', false, 2), ('C', 'The information given is inadequate.', false, 3), ('D', '>10', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C59';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '12 litres of water are poured into an aquarium of length 50 cm, breadth 30 cm and height 40 cm. How high (in cm) will the water rise? (1 litre = 1,000 cm³)', null, '12,000 / (50 x 30) = 8 cm.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C60', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C60' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '8', true, 1), ('B', '10', false, 2), ('C', '6', false, 3), ('D', '20', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C60';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Six years ago Deki was P times as old as Benita was. If Deki is now 17 years old, how old is Benita now in terms of P?', null, 'Six years ago Deki was 11, so Benita was 11/P; now she is 11/P + 6.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C61', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C61' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'P/11 + 6', false, 1), ('B', '11/P + 6', true, 2), ('C', '17/P', false, 3), ('D', '17 - P/6', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C61';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If the product of 6 integers is negative, at the most how many of the integers can be negative?', null, 'A negative product needs an odd number of negative factors: at most 5.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C62', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C62' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '5', true, 1), ('B', '4', false, 2), ('C', '6', false, 3), ('D', '3', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C62';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '6 people meet for a business lunch. Each person shakes hands once with each other person present. How many handshakes take place?', null, '6 x 5 / 2 = 15.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C64', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C64' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '10', false, 1), ('B', '15', true, 2), ('C', '18', false, 3), ('D', '21', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C64';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Palden''s father makes 4-legged tables and 3-legged stools as a hobby. Last month he used 37 legs. Which of these could he have made? (i) One table and 11 stools (ii) Two tables and 9 stools (iii) Four tables and 7 stools', null, '(i) 4 + 33 = 37; (ii) 8 + 27 = 35; (iii) 16 + 21 = 37.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C65', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C65' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'All the three', false, 1), ('B', '(ii) and (iii)', false, 2), ('C', '(i) and (ii)', false, 3), ('D', '(i) and (iii)', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C65';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The length of a tennis court is 6 feet more than twice its width. If the court is 36 feet wide, what is its perimeter?', null, 'Length = 2 x 36 + 6 = 78; perimeter = 2(78 + 36) = 228 feet.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C66', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C66' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '216 feet', false, 1), ('B', '228 feet', true, 2), ('C', '132 feet', false, 3), ('D', '208 feet', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C66';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Leki received four stamps from England, Spain, France and Italy. Clues: the French stamp is red; the English stamp has a picture of a castle; the white stamp has a picture of a fountain; the flower is on the blue stamp; the Spanish stamp is not white; the tower is not on the green stamp. Which of the following is correct?', null, 'White = fountain, blue = flower, so red and green have the castle and tower; the tower is not green, so red = tower (France) and green = castle (England). Spain is not white, so Spain is blue; Italy is white with the fountain.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C67', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C67' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The red stamp with a flower is from France.', false, 1), ('B', 'The white stamp with a fountain is from Italy.', true, 2), ('C', 'The green stamp with a tower is from Spain.', false, 3), ('D', 'The blue stamp with a castle is from England.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C67';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A pie can be cut into seven pieces with three straight cuts. What is the largest number of pieces that can be made with eight straight cuts?', null, 'The most pieces with n cuts is n(n + 1)/2 + 1 (3 cuts: 7); for 8 cuts: 36 + 1 = 37.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C68', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C68' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '29', false, 1), ('B', '41', false, 2), ('C', '33', false, 3), ('D', '37', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C68';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If 3 people can complete half of a job in 20 days, how long would it take 12 people to do the complete job?', null, 'Half the job = 60 person-days, the whole job = 120 person-days; 120 / 12 = 10 days.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C69', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C69' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '20 days', false, 1), ('B', '10 days', true, 2), ('C', '8 days', false, 3), ('D', '24 days', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C69';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A stamping machine in a toy factory can produce 35 toy cars each minute at a cost of Nu 770. How much would it cost to produce 385 toy cars?', null, '385 / 35 = 11 minutes; 11 x 770 = Nu 8,470.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C71', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C71' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Nu 6,160', false, 1), ('B', 'Nu 1,540', false, 2), ('C', 'Nu 3,080', false, 3), ('D', 'Nu 8,470', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C71';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A train running at 60 km/h crosses a pole in 9 seconds. What is the length of the train?', null, '60 km/h = 50/3 m/s; 50/3 x 9 = 150 m.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C72', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C72' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '120 m', false, 1), ('B', '180 m', false, 2), ('C', '150 m', true, 3), ('D', '324 m', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C72';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The percentage profit earned by selling a watch for Nu 1,920 is equal to the percentage loss incurred by selling the same watch for Nu 1,280. At what price should the watch be sold to make a 25% profit?', null, '1,920 - C = C - 1,280 gives C = 1,600; 1.25 x 1,600 = Nu 2,000.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C73', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C73' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Data inadequate', false, 1), ('B', 'Nu 2,000', true, 2), ('C', 'Nu 2,200', false, 3), ('D', 'Nu 2,400', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C73';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The average weight of 8 persons increases by 2.5 kg when a new person comes in place of one of them weighing 65 kg. What might be the weight of the new person?', null, 'Total rises by 8 x 2.5 = 20 kg, so the new person weighs 65 + 20 = 85 kg.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C74', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C74' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Data inadequate', false, 1), ('B', '85 kg', true, 2), ('C', '76 kg', false, 3), ('D', '80 kg', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C74';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Six bells start tolling together and toll at intervals of 2, 4, 6, 8, 10 and 12 seconds respectively. In 30 minutes, how many times do they toll together?', null, 'LCM of the intervals = 120 s; 1,800 / 120 = 15 times after the start, plus the first toll together = 16.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C75', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C75' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '16', true, 1), ('B', '4', false, 2), ('C', '15', false, 3), ('D', '10', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C75';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Under the Tertiary Education Policy of the Kingdom of Bhutan 2010, the service of recognition of qualifications is offered by', null, 'The policy set up the Bhutan Accreditation Council for quality assurance, accreditation and recognition of qualifications. (These functions are now with the Bhutan Qualifications and Professionals Certification Authority, BQPCA.)', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing.", "Source: Guidelines for Recognition of Qualifications 2021, https://bqpca.education.gov.bt/wp-content/uploads/2019/01/Guidelines-for-Recognition-of-Qualifications-2021_2.pdf"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D80', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'D80' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Bhutan Council for School Examination and Assessment', false, 1), ('B', 'Bhutan Medical and Health Council', false, 2), ('C', 'Royal Civil Service Commission', false, 3), ('D', 'Bhutan Accreditation Council', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D80';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which dzongkhag in Bhutan has the lowest density of population?', null, 'Gasa has very few people (about 4,000) spread over a large, high mountain area - about 1 person per km².', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D81', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'D81' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Lhuentse', false, 1), ('B', 'Gasa', true, 2), ('C', 'Zhemgang', false, 3), ('D', 'Haa', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D81';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the collection and study of postage stamps called?', null, 'Philately is stamp collecting; prosody is about verse rhythm, etymology about word origins, herpetology about reptiles.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D83', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'D83' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Herpetology', false, 1), ('B', 'Etymology', false, 2), ('C', 'Prosody', false, 3), ('D', 'Philately', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D83';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'COP21 in Paris was the summit held in 2015 to discuss', null, 'COP21 (UN Climate Change Conference) adopted the Paris Agreement.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D84', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'D84' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Human trafficking', false, 1), ('B', 'Climate change', true, 2), ('C', 'Corruption', false, 3), ('D', 'Terrorism', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D84';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The headquarters (secretariat) of the South Asian Association for Regional Cooperation (SAARC) is in', null, 'The SAARC Secretariat is in Kathmandu, Nepal.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D85', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'D85' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Nepal', true, 1), ('B', 'India', false, 2), ('C', 'Bangladesh', false, 3), ('D', 'Sri Lanka', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D85';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Who is known as the ''Lady with the Lamp''?', null, 'Florence Nightingale, the nursing pioneer, who visited wounded soldiers at night with a lamp.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D86', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'D86' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Florence Nightingale', true, 1), ('B', 'Sarojini Naidu', false, 2), ('C', 'Joan of Arc', false, 3), ('D', 'Indira Gandhi', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D86';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Where in the Constitution of Bhutan will you find the specifications of the National Flag and the National Emblem?', null, 'Article 5 says the flag and emblem are as specified in the First Schedule (the Second Schedule holds the National Anthem).', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D88', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'D88' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Second Schedule', false, 1), ('B', 'Article 2', false, 2), ('C', 'First Schedule', true, 3), ('D', 'Article 1', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D88';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In 2015, Yaya Toure was named the', null, 'The Ivorian midfielder was named (CAF) African Footballer of the Year for the fourth time in a row in January 2015.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D91', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'D91' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'African Footballer of the Year', true, 1), ('B', 'Asian Footballer of the Year', false, 2), ('C', 'American Footballer of the Year', false, 3), ('D', 'European Footballer of the Year', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D91';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '''Make it happen'' was the theme for', null, '''Make It Happen'' was the International Women''s Day 2015 theme.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D94', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'D94' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'World Environment Day 2015', false, 1), ('B', 'World AIDS Day 2015', false, 2), ('C', 'International Day of Persons with Disabilities 2015', false, 3), ('D', 'International Women''s Day 2015', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D94';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the word used to describe an animal or plant that has both male and female reproductive organs?', null, 'Hermaphrodite is the biological term (e.g. earthworms, many flowering plants).', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D97', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'D97' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Androgynous', false, 1), ('B', 'Transgender', false, 2), ('C', 'Intersex', false, 3), ('D', 'Hermaphrodite', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D97';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is an infant whale commonly called?', null, 'A baby whale is a calf.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D98', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'D98' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Pup', false, 1), ('B', 'Cub', false, 2), ('C', 'Calf', true, 3), ('D', 'Fawn', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D98';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'How old is a horse when it changes from a filly to a mare?', null, 'A filly is a female horse under four years old; from four she is called a mare.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D100', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'D100' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'One year', false, 1), ('B', 'Two years', false, 2), ('C', 'Four years', true, 3), ('D', 'Three years', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D100';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Look at the rows of numbers: (3, 5, 8), (4, 6, 10), (7, 2, ?). Which number replaces the question mark?', null, 'In each row the third number is the sum of the first two: 7 + 2 = 9.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '14', false, 1), ('B', '5', false, 2), ('C', '11', false, 3), ('D', '9', true, 4)) as v(label, body, ok, pos) where me_q.key = 'AN1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Line l passes through the points (1, 2) and (3, 8). Line m is a different line, parallel to l, in the same coordinate plane. Which of the following could be the equation of line m?', null, 'The slope of l is (8 - 2)/(3 - 1) = 3, and l itself is y = 3x - 1. A different parallel line has slope 3 and another intercept: y = 3x + 4.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'CN1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'y = 3x + 4', true, 1), ('B', 'y = 3x - 1', false, 2), ('C', 'y = (1/3)x + 4', false, 3), ('D', 'y = -3x + 4', false, 4)) as v(label, body, ok, pos) where me_q.key = 'CN1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A book is lying open on a table. The product of the two facing page numbers is 8,556. What is the sum of the two page numbers?', null, 'Facing pages are consecutive: n(n + 1) = 8,556 gives n = 92 (92 x 93 = 8,556). 92 + 93 = 185.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'CN2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '183', false, 1), ('B', '185', true, 2), ('C', '189', false, 3), ('D', '187', false, 4)) as v(label, body, ok, pos) where me_q.key = 'CN2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the national flower of Bhutan?', null, 'The blue poppy (identified in 2017 as the new species Meconopsis gakyidiana).', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'DN1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Edelweiss', false, 1), ('B', 'Lotus', false, 2), ('C', 'Rhododendron', false, 3), ('D', 'Blue poppy', true, 4)) as v(label, body, ok, pos) where me_q.key = 'DN1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In which year was Bhutan admitted as a member of the United Nations?', null, 'Bhutan joined the UN on 21 September 1971 as its 128th member.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'DN2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2008', false, 1), ('B', '1962', false, 2), ('C', '1971', true, 3), ('D', '1985', false, 4)) as v(label, body, ok, pos) where me_q.key = 'DN2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In which year was the Royal University of Bhutan established by royal decree?', null, 'The Royal University of Bhutan was founded by royal decree on 2 June 2003.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'DN3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2003', true, 1), ('B', '1999', false, 2), ('C', '2008', false, 3), ('D', '2013', false, 4)) as v(label, body, ok, pos) where me_q.key = 'DN3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Research on questioning (Mary Budd Rowe) found that student answers become longer and more thoughtful when, after asking a question, the teacher waits', null, 'Rowe found that teachers usually wait about one second; raising the pause to about three seconds or more improves the quality of answers.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'DN4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'until a student volunteers, however long it takes', false, 1), ('B', 'only for slow learners', false, 2), ('C', 'less than one second', false, 3), ('D', 'at least about three seconds', true, 4)) as v(label, body, ok, pos) where me_q.key = 'DN4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Classical conditioning, learning by pairing a neutral stimulus with a natural one (the bell and food experiment), was first demonstrated by', null, 'Ivan Pavlov''s experiments with dogs.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'DN5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Jean Piaget', false, 1), ('B', 'B. F. Skinner', false, 2), ('C', 'Albert Bandura', false, 3), ('D', 'Ivan Pavlov', true, 4)) as v(label, body, ok, pos) where me_q.key = 'DN5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The idea of ''learning by doing'' in education is most closely linked with', null, 'John Dewey, the American pragmatist philosopher, stressed experience and activity in learning.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'DN6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Lawrence Kohlberg', false, 1), ('B', 'Sigmund Freud', false, 2), ('C', 'John Dewey', true, 3), ('D', 'Ivan Pavlov', false, 4)) as v(label, body, ok, pos) where me_q.key = 'DN6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In Maslow''s hierarchy of needs, which needs are at the base of the pyramid?', null, 'Physiological needs (food, water, sleep) come first; self-actualisation is at the top.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'DN7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Physiological needs', true, 1), ('B', 'Love and belonging needs', false, 2), ('C', 'Self-actualisation needs', false, 3), ('D', 'Esteem needs', false, 4)) as v(label, body, ok, pos) where me_q.key = 'DN7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'According to Erik Erikson, the first stage of psychosocial development (infancy) is', null, 'Infancy: trust vs. mistrust; then autonomy vs. shame, initiative vs. guilt, industry vs. inferiority, identity vs. role confusion.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'DN8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Trust vs. mistrust', true, 1), ('B', 'Identity vs. role confusion', false, 2), ('C', 'Industry vs. inferiority', false, 3), ('D', 'Initiative vs. guilt', false, 4)) as v(label, body, ok, pos) where me_q.key = 'DN8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Lawrence Kohlberg is best known for his theory of', null, 'Kohlberg described pre-conventional, conventional and post-conventional levels of moral reasoning.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'DN9', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'operant conditioning', false, 1), ('B', 'the hierarchy of needs', false, 2), ('C', 'multiple intelligences', false, 3), ('D', 'stages of moral development', true, 4)) as v(label, body, ok, pos) where me_q.key = 'DN9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Bhutan celebrates its National Day on', null, '17 December marks the enthronement of the First Druk Gyalpo, Gongsar Ugyen Wangchuck, in 1907.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'DN10', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2 June', false, 1), ('B', '17 December', true, 2), ('C', '11 November', false, 3), ('D', '21 February', false, 4)) as v(label, body, ok, pos) where me_q.key = 'DN10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'How many dzongkhags (districts) does Bhutan have?', null, 'Bhutan has 20 dzongkhags.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'DN11', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '20', true, 1), ('B', '22', false, 2), ('C', '19', false, 3), ('D', '18', false, 4)) as v(label, body, ok, pos) where me_q.key = 'DN11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'How many Articles does the Constitution of the Kingdom of Bhutan (2008) have?', null, 'The Constitution has 35 Articles and four Schedules; it was adopted on 18 July 2008.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'DN12', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '30', false, 1), ('B', '35', true, 2), ('C', '40', false, 3), ('D', '25', false, 4)) as v(label, body, ok, pos) where me_q.key = 'DN12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The highest mountain in Bhutan is', null, 'Gangkar Puensum (about 7,570 m), also the highest unclimbed mountain in the world.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'DN13', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Jomolhari', false, 1), ('B', 'Masang Gang', false, 2), ('C', 'Kulha Gangri', false, 3), ('D', 'Gangkar Puensum', true, 4)) as v(label, body, ok, pos) where me_q.key = 'DN13';
commit;

-- ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'teacher-aptitude'), 'basic-data-interpretation', 'Basic data interpretation' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'teacher-aptitude'), 'general-awareness', 'General awareness' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'teacher-aptitude'), 'logical-reasoning', 'Logical reasoning' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'teacher-aptitude'), 'problem-solving', 'Problem solving' on conflict (subject_id, slug) do nothing;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'To forgive an injury is often considered to be a sign of weakness; but it is really a sign of strength. It is easy to allow oneself to be carried away by resentment and hate into an act of vengeance; but it takes a strong character to restrain those natural passions. The man who forgives an injury proves himself to be the superior of the man who wronged him and puts the wrongdoer to shame. The paragraph best supports the statement that', null, 'Forgiving shows strength and shames the wrongdoer: mercy is the noblest revenge.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'A26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The sufferer alone knows the intensity of his sufferings', false, 1), ('B', 'Natural passions are difficult to suppress', false, 2), ('C', 'Mercy is the noblest form of revenge', true, 3), ('D', 'People tend to forgive the things that happened in the past', false, 4)) as v(label, body, ok, pos) where me_q.key = 'A26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Today''s workforce has a new set of social values. Ten years ago, a manager who was offered a promotion and a transfer as head of a branch office in a remote village in Gasa would not have questioned the move. Today, a manager in the same situation might choose family happiness instead of career advancement. Choose the appropriate summary of the paragraph.', null, 'The paragraph contrasts values ten years ago and today.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'A27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Employees'' social values have changed over the past decade.', true, 1), ('B', 'Most managers are not loyal to the organization for which they work.', false, 2), ('C', 'Career advancement is not important to today''s business managers.', false, 3), ('D', 'Companies offer promotion to send their employees to far-flung places.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'A27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Most of the school-going children in Bhutan are now avid and regular viewers of television. Consequently, we see an alarming decline in the extent of readership of newspapers and books by the children. Conclusions: I. Government needs to study the impacts of watching television by school-going children. II. There is a concern that book-reading habits of children will slowly disappear. Which conclusion(s) follow from the paragraph?', null, 'II follows from the ''alarming decline''; I is a suggested action, not a conclusion drawn from the facts.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'A28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'II only', true, 1), ('B', 'Both I and II', false, 2), ('C', 'I only', false, 3), ('D', 'Neither I nor II', false, 4)) as v(label, body, ok, pos) where me_q.key = 'A28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Statement: ''If you misbehave in the class, I will send you to the principal''s office'' - a teacher warns a student. Assumptions: I. With the warning, the student will behave properly. II. Students are always naughty. Which assumption(s) are implicit?', null, 'A warning assumes it will change behaviour (I); nothing suggests all students are always naughty (II).', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'A29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'None of them', false, 1), ('B', 'I only', true, 2), ('C', 'Both of them', false, 3), ('D', 'II only', false, 4)) as v(label, body, ok, pos) where me_q.key = 'A29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'I. The number of unemployed graduates in Bhutan is increasing every year. II. A huge number of candidates submitted applications against 5 vacancies advertised in Kuensel for contract teachers. Which of the following is the correct evaluation?', null, 'More unemployed graduates leads to many applications for few posts.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'A30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Both statements are independent causes.', false, 1), ('B', 'Statement I is the cause and Statement II is its effect.', true, 2), ('C', 'Both statements are effects of independent causes.', false, 3), ('D', 'Statement II is the cause and Statement I is its effect.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'A30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An informal gathering occurs when a group of people gets together in a casual, relaxed manner. Which situation is the best example of an informal gathering?', null, 'A planned but casual get-together of a group; the wedding and the association meeting are formal, the restaurant meeting is chance, not a gathering.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A31', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'A31' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Dorji sends out invitations to all his friends for his upcoming wedding ceremony.', false, 1), ('B', 'Members of a university alumni association meet every Saturday evening to discuss the association''s activities.', false, 2), ('C', 'Whenever she eats at a restaurant near the Zangdo Pelri complex, Pema seems to run into her friend Sonam.', false, 3), ('D', 'After hearing about her promotion, Dechen and a few of her friends decide to go out for a quick drink after work.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'A31';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct logical deduction from the statements: ''All students in my class are intelligent. Karma is not intelligent.''', null, 'If Karma were in the class he would be intelligent; he is not, so he is not in the class.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A32', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'A32' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Karma may be intelligent if he works hard', false, 1), ('B', 'Karma is not a student of my class', true, 2), ('C', 'If someone is dull, he/she is not a student', false, 3), ('D', 'Some students are not intelligent', false, 4)) as v(label, body, ok, pos) where me_q.key = 'A32';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In November, 9 Bhutanese movies were released: 4 contemporary comedies, 3 based on historical folktales and 2 cartoon animations. By the end of December only 6 were still showing, 4 of them contemporary. Which statement must be TRUE?', null, 'All 4 comedies remain, so the 3 closed movies come from the 3 folktales and 2 cartoons; only 2 are cartoons, so at least one closed movie is a folktale.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A33', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'A33' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Only one of the cartoon animations remained on air', false, 1), ('B', 'Only one of the historical folktale movies remained on air', false, 2), ('C', 'At least one of the movies that closed was a cartoon animation', false, 3), ('D', 'At least one of the movies that closed was a historical folktale', true, 4)) as v(label, body, ok, pos) where me_q.key = 'A33';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Dema lives in the capital city, Thimphu. Her younger cousin Tshomo lives in a small village north of Trashigang. Tshomo has visited Dema several times during the past three years; in the same period Dema visited Tshomo just once. Which of the following is TRUE?', null, 'Tshomo is Dema''s younger cousin; the other options are guesses.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A34', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'A34' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Dema is older than Tshomo', true, 1), ('B', 'Tshomo likes Dema more than Dema likes Tshomo', false, 2), ('C', 'Tshomo loves city life', false, 3), ('D', 'Dema is too busy in the city to visit her cousin Tshomo', false, 4)) as v(label, body, ok, pos) where me_q.key = 'A34';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Identify the figure that is different from the others. (see the figure)', null, 'I, II and IV are the same shape turned round; III is its mirror image (follow the curve from the free end to the end the blade crosses: it turns the opposite way in III). Claude''s reading of the figure: please check.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, '/papers/me/bed3-2014-odd-figure.png')
  returning id
)
insert into me_q select 'A36', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'A36' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Figure II', false, 1), ('B', 'Figure IV', false, 2), ('C', 'Figure I', false, 3), ('D', 'Figure III', true, 4)) as v(label, body, ok, pos) where me_q.key = 'A36';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following words is the odd one?', null, 'Noun, preposition and adverb are parts of speech; punctuation is not.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A37', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'A37' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Preposition', false, 1), ('B', 'Adverb', false, 2), ('C', 'Punctuation', true, 3), ('D', 'Noun', false, 4)) as v(label, body, ok, pos) where me_q.key = 'A37';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Select the diagram that best illustrates the relation among M = Mothers, D = Doctors, F = Females. (see the figure)', null, 'All mothers are females (M inside F) and some doctors are mothers and females, some are not (D overlaps both): diagram A.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, '/papers/me/bed3-2014-venn.png')
  returning id
)
insert into me_q select 'A38', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'A38' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Diagram C', false, 1), ('B', 'Diagram D', false, 2), ('C', 'Diagram B', false, 3), ('D', 'Diagram A', true, 4)) as v(label, body, ok, pos) where me_q.key = 'A38';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which word does NOT belong with the others?', null, 'Unique, rare and exceptional all mean uncommon; beautiful does not.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A39', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'A39' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Beautiful', true, 1), ('B', 'Unique', false, 2), ('C', 'Exceptional', false, 3), ('D', 'Rare', false, 4)) as v(label, body, ok, pos) where me_q.key = 'A39';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Pick the correct analogy. DOCTOR : HOSPITAL ::', null, 'Worker : workplace, in the same order.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A40', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'A40' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Office : Office Assistant', false, 1), ('B', 'Farm : Farmer', false, 2), ('C', 'Waitress : Restaurant', true, 3), ('D', 'School : Teacher', false, 4)) as v(label, body, ok, pos) where me_q.key = 'A40';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Pick the correct analogy. HUMILIATED : EMBARRASSED ::', null, 'A pair of words of similar meaning differing in degree; the other pairs are opposites.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A41', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'A41' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Reckless : Responsible', false, 1), ('B', 'Agitated : Tranquilized', false, 2), ('C', 'Terrified : Composed', false, 3), ('D', 'Courageous : Heroic', true, 4)) as v(label, body, ok, pos) where me_q.key = 'A41';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the most essential element of the word ''Monopoly''.', null, 'A monopoly is exclusive control of a market.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A42', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'A42' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Rich', false, 1), ('B', 'Corrupt', false, 2), ('C', 'Exclusive', true, 3), ('D', 'Omnipresent', false, 4)) as v(label, body, ok, pos) where me_q.key = 'A42';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the most essential element of the word ''Knowledge''.', null, 'Knowledge can exist without school, teacher or textbooks, but not without learning.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A43', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'A43' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Textbooks', false, 1), ('B', 'Learning', true, 2), ('C', 'Teacher', false, 3), ('D', 'School', false, 4)) as v(label, body, ok, pos) where me_q.key = 'A43';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Words from an old extinct language: Sanophamo means tall man; Nanophamo means tall woman; Sanogapa means old man. Which word could possibly mean ''handsome man''?', null, '''Sano'' = man, ''nano'' = woman, ''phamo'' = tall, ''gapa'' = old; ''handsome man'' must be sano + a new word: Sanomato.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A44', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'A44' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Phamodera', false, 1), ('B', 'Sanonano', false, 2), ('C', 'Sanomato', true, 3), ('D', 'Nanoasso', false, 4)) as v(label, body, ok, pos) where me_q.key = 'A44';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Caesar cipher shifts each letter 3 places forward in the alphabet. Which is the correct encoding of ''BHUTAN''?', null, 'B-E, H-K, U-X, T-W, A-D, N-Q.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A45', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'A45' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'EJXVDP', false, 1), ('B', 'DJWVCP', false, 2), ('C', 'EKXWDQ', true, 3), ('D', 'DKXVDQ', false, 4)) as v(label, body, ok, pos) where me_q.key = 'A45';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If ''HOPE'' is called 3, ''GOVERNMENT'' is called 9 and ''PEACEFUL'' is called 7, what would ''HAPPINESS'' be called?', null, 'Each word is called by its number of letters minus 1: HAPPINESS has 9 letters, so 8.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A46', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'A46' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '9', false, 1), ('B', '8', true, 2), ('C', '6', false, 3), ('D', '5', false, 4)) as v(label, body, ok, pos) where me_q.key = 'A46';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the next number in the sequence 2, 6, 12, 20, 30, ...?', null, '1x2, 2x3, 3x4, 4x5, 5x6, then 6x7 = 42.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A47', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'A47' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '38', false, 1), ('B', '52', false, 2), ('C', '42', true, 3), ('D', '48', false, 4)) as v(label, body, ok, pos) where me_q.key = 'A47';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following follows the pattern B²H⁸Q¹⁷ (each letter carries its position in the alphabet)?', null, 'D = 4, L = 12, S = 19. (J is 10; R is 18; O is 15.)', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A48', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'A48' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'D4 L12 S19', true, 1), ('B', 'F6 O14 T21', false, 2), ('C', 'C3 G7 R16', false, 3), ('D', 'J8 N14 W23', false, 4)) as v(label, body, ok, pos) where me_q.key = 'A48';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A sequence of shapes shows an octagon, a heptagon, a hexagon and a pentagon. Which shape comes next?', null, 'The number of sides falls by one each time: 8, 7, 6, 5, then 4 - a square. (RCSC''s picture options written as words.)', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A49', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'A49' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A triangle', false, 1), ('B', 'A pentagon', false, 2), ('C', 'A square', true, 3), ('D', 'A circle', false, 4)) as v(label, body, ok, pos) where me_q.key = 'A49';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is the antonym of the word ''pacific''?', null, 'Pacific means peaceful; its opposite is aggressive.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'A50', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'A50' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Elaborate', false, 1), ('B', 'Aggressive', true, 2), ('C', 'Tranquil', false, 3), ('D', 'Benevolent', false, 4)) as v(label, body, ok, pos) where me_q.key = 'A50';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Scoreboard for an inter-house literary competition:
House | Quiz (06/04/14) | Debate (12/05/14) | Extempore speech (30/05/14) | Essay writing (07/06/14)
White | 22 | 20 | 16 | 20
Blue | 18 | 19 | 17 | 21
Yellow | 20 | 16 | 19 | 22
Red | 16 | 23 | 18 | 23
Green | 17 | 18 | 17 | 18
Which house performed best in the literary competition?', null, 'Totals: White 78, Blue 75, Yellow 77, Red 80, Green 70.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'B1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'B1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Yellow House', false, 1), ('B', 'Red House', true, 2), ('C', 'Blue House', false, 3), ('D', 'White House', false, 4)) as v(label, body, ok, pos) where me_q.key = 'B1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Scoreboard for an inter-house literary competition:
House | Quiz (06/04/14) | Debate (12/05/14) | Extempore speech (30/05/14) | Essay writing (07/06/14)
White | 22 | 20 | 16 | 20
Blue | 18 | 19 | 17 | 21
Yellow | 20 | 16 | 19 | 22
Red | 16 | 23 | 18 | 23
Green | 17 | 18 | 17 | 18
Of the four literary activities, which appears the most challenging?', null, 'Activity totals: quiz 93, debate 96, extempore 87, essay 104 - extempore has the lowest scores.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'B2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'B2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Debate', false, 1), ('B', 'Essay writing', false, 2), ('C', 'Quiz', false, 3), ('D', 'Extempore speech', true, 4)) as v(label, body, ok, pos) where me_q.key = 'B2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Scoreboard for an inter-house literary competition:
House | Quiz (06/04/14) | Debate (12/05/14) | Extempore speech (30/05/14) | Essay writing (07/06/14)
White | 22 | 20 | 16 | 20
Blue | 18 | 19 | 17 | 21
Yellow | 20 | 16 | 19 | 22
Red | 16 | 23 | 18 | 23
Green | 17 | 18 | 17 | 18
Which house has the lowest total score in the literary competition?', null, 'Green House: 17 + 18 + 17 + 18 = 70.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'B3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'B3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Red House', false, 1), ('B', 'Green House', true, 2), ('C', 'Blue House', false, 3), ('D', 'Yellow House', false, 4)) as v(label, body, ok, pos) where me_q.key = 'B3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Scoreboard for an inter-house literary competition:
House | Quiz (06/04/14) | Debate (12/05/14) | Extempore speech (30/05/14) | Essay writing (07/06/14)
White | 22 | 20 | 16 | 20
Blue | 18 | 19 | 17 | 21
Yellow | 20 | 16 | 19 | 22
Red | 16 | 23 | 18 | 23
Green | 17 | 18 | 17 | 18
The house which shows the highest range of scores is', null, 'Ranges: Red 23 - 16 = 7, Blue 4, Yellow 6, White 6.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'B4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'B4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Red House', true, 1), ('B', 'Blue House', false, 2), ('C', 'Yellow House', false, 3), ('D', 'White House', false, 4)) as v(label, body, ok, pos) where me_q.key = 'B4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Scoreboard for an inter-house literary competition:
House | Quiz (06/04/14) | Debate (12/05/14) | Extempore speech (30/05/14) | Essay writing (07/06/14)
White | 22 | 20 | 16 | 20
Blue | 18 | 19 | 17 | 21
Yellow | 20 | 16 | 19 | 22
Red | 16 | 23 | 18 | 23
Green | 17 | 18 | 17 | 18
Which of the following statements is NOT true?', null, 'Yellow (77) is third, behind Red (80) and White (78). Red''s average is 80 / 4 = 20.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'B5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'B5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Yellow House stands in second position in the literary competition.', true, 1), ('B', 'The average score of Red House in all activities is 20 marks.', false, 2), ('C', 'Most houses performed well in essay writing.', false, 3), ('D', 'White House is the highest scorer in the quiz.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'B5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The pie chart shows the costs of publishing a school magazine: Printing 55%, Binding 20.5%, Transport 11%, Photography 10%, Design ?. What percent of the total cost was spent on design of the school magazine?', null, '100 - (55 + 20.5 + 11 + 10) = 3.5%.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, '/papers/me/bed3-2014-magazine-pie.png')
  returning id
)
insert into me_q select 'B6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'B6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '5%', false, 1), ('B', '3.5%', true, 2), ('C', '0%', false, 3), ('D', '4.5%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'B6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The pie chart shows the costs of publishing a school magazine: Printing 55%, Binding 20.5%, Transport 11%, Photography 10%, Design ?. If the total cost of publishing the school magazine is Nu 364,000, what was the amount spent on transport?', null, '11% of 364,000 = Nu 40,040.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, '/papers/me/bed3-2014-magazine-pie.png')
  returning id
)
insert into me_q select 'B7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'B7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Nu 33,090', false, 1), ('B', 'Nu 12,740', false, 2), ('C', 'Nu 404,040', false, 3), ('D', 'Nu 40,040', true, 4)) as v(label, body, ok, pos) where me_q.key = 'B7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The pie chart shows the costs of publishing a school magazine: Printing 55%, Binding 20.5%, Transport 11%, Photography 10%, Design ?. Which of the following statements is TRUE according to the figure?', null, 'Printing is 55%, more than everything else together; transport + binding is only 31.5%.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, '/papers/me/bed3-2014-magazine-pie.png')
  returning id
)
insert into me_q select 'B8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'B8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'More was spent on transport and binding together than on printing.', false, 1), ('B', 'The cost of publishing the magazine is too high.', false, 2), ('C', 'The major cost was incurred in printing.', true, 3), ('D', 'The magazine was not well designed.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'B8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The bar chart shows the performance of four Class XII sections in the Trial and BHSEC examinations (failed in trial but passed BHSEC / failed in BHSEC but passed trial / failed in both / passed in both): Arts A 3, 2, 4, 37; Arts B 4, 5, 6, 31; Science A 3, 4, 5, 34; Science B 2, 1, 4, 37. If the number of students passing an examination is taken as the measure of its difficulty, which statement is true?', null, 'Passed only BHSEC: 3 + 4 + 3 + 2 = 12; passed only the trial: 2 + 5 + 4 + 1 = 12. With ''passed both'' common, the same number passed each examination.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, '/papers/me/bed3-2014-bhsec-bar.png')
  returning id
)
insert into me_q select 'B9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'B9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The Trial Examinations were more difficult.', false, 1), ('B', 'Both examinations were equally difficult.', true, 2), ('C', 'The data does not allow for comparison.', false, 3), ('D', 'The BHSEC Examinations were more difficult.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'B9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The bar chart shows the performance of four Class XII sections in the Trial and BHSEC examinations (failed in trial but passed BHSEC / failed in BHSEC but passed trial / failed in both / passed in both): Arts A 3, 2, 4, 37; Arts B 4, 5, 6, 31; Science A 3, 4, 5, 34; Science B 2, 1, 4, 37. The total number of students in Class XII Arts A is', null, '3 + 2 + 4 + 37 = 46.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, '/papers/me/bed3-2014-bhsec-bar.png')
  returning id
)
insert into me_q select 'B10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'B10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '46', true, 1), ('B', '33', false, 2), ('C', '41', false, 3), ('D', '40', false, 4)) as v(label, body, ok, pos) where me_q.key = 'B10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The bar chart shows the performance of four Class XII sections in the Trial and BHSEC examinations (failed in trial but passed BHSEC / failed in BHSEC but passed trial / failed in both / passed in both): Arts A 3, 2, 4, 37; Arts B 4, 5, 6, 31; Science A 3, 4, 5, 34; Science B 2, 1, 4, 37. Which section has the largest number of students passing the BHSEC Examinations?', null, 'Passed BHSEC (only BHSEC + both): Arts A 40, Arts B 35, Science A 37, Science B 39.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, '/papers/me/bed3-2014-bhsec-bar.png')
  returning id
)
insert into me_q select 'B11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'B11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'XII Arts A', true, 1), ('B', 'XII Arts B', false, 2), ('C', 'XII Science A', false, 3), ('D', 'XII Science B', false, 4)) as v(label, body, ok, pos) where me_q.key = 'B11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The bar chart shows the performance of four Class XII sections in the Trial and BHSEC examinations (failed in trial but passed BHSEC / failed in BHSEC but passed trial / failed in both / passed in both): Arts A 3, 2, 4, 37; Arts B 4, 5, 6, 31; Science A 3, 4, 5, 34; Science B 2, 1, 4, 37. Which section has the highest pass percentage in the BHSEC Examinations?', null, 'Arts A 40/46 = 87%, Arts B 35/46 = 76%, Science A 37/46 = 80%, Science B 39/44 = 89%.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, '/papers/me/bed3-2014-bhsec-bar.png')
  returning id
)
insert into me_q select 'B12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'B12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'XII Science A', false, 1), ('B', 'XII Arts A', false, 2), ('C', 'XII Arts B', false, 3), ('D', 'XII Science B', true, 4)) as v(label, body, ok, pos) where me_q.key = 'B12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The doughnut chart shows the age groups of teachers in a school: Below 25 22%, 26-35 21%, 36-45 20%, 46-55 19%, 56-65 17%, 66 and above 2%. In which of the following age groups would you find the most teachers?', null, 'Below 25 has the largest share, 22%.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, '/papers/me/bed3-2014-teacher-age.png')
  returning id
)
insert into me_q select 'B13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'B13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '46-55', false, 1), ('B', '26-35', false, 2), ('C', 'Below 25', true, 3), ('D', '36-45', false, 4)) as v(label, body, ok, pos) where me_q.key = 'B13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The doughnut chart shows the age groups of teachers in a school: Below 25 22%, 26-35 21%, 36-45 20%, 46-55 19%, 56-65 17%, 66 and above 2%. If there are 10 teachers in the age group 36-45, what is the total number of teachers in the school?', null, '20% = 10 teachers, so 100% = 50.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, '/papers/me/bed3-2014-teacher-age.png')
  returning id
)
insert into me_q select 'B14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'B14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '50', true, 1), ('B', '20', false, 2), ('C', '45', false, 3), ('D', '35', false, 4)) as v(label, body, ok, pos) where me_q.key = 'B14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The doughnut chart shows the age groups of teachers in a school: Below 25 22%, 26-35 21%, 36-45 20%, 46-55 19%, 56-65 17%, 66 and above 2%. If there are 10 teachers in the age group 36-45, what is the ratio of the number of teachers in the oldest age group to the number in the youngest age group?', null, 'Total 50: oldest 2% = 1, youngest 22% = 11, so 1:11.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, '/papers/me/bed3-2014-teacher-age.png')
  returning id
)
insert into me_q select 'B15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'B15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1:6', false, 1), ('B', '1:22', false, 2), ('C', '1:11', true, 3), ('D', '1:3', false, 4)) as v(label, body, ok, pos) where me_q.key = 'B15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The doughnut chart shows the age groups of teachers in a school: Below 25 22%, 26-35 21%, 36-45 20%, 46-55 19%, 56-65 17%, 66 and above 2%. Which of the following statements is TRUE?', null, '22% + 21% = 43%. From 46 upwards is 19 + 17 + 2 = 38%, not half.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, '/papers/me/bed3-2014-teacher-age.png')
  returning id
)
insert into me_q select 'B16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'B16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'All teachers of the school get along with each other.', false, 1), ('B', 'The age groups from 46 upwards make up half of all the teachers.', false, 2), ('C', 'There are two teachers in the age group 60 and above.', false, 3), ('D', '43% of the teachers are below the age of 36.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'B16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The line graph shows the teaching periods of four science teachers from Monday to Friday: Ms. Sunita 3, 4, 4, 5, 6; Ms. Karma 4, 4, 4, 4, 4; Mr. Sonam 6, 5, 4, 3, 2; Mr. Sunil 5, 4, 5, 5, 4. Which teacher has the highest number of teaching periods in a week?', null, 'Weekly totals: Sunil 23, Sunita 22, Karma 20, Sonam 20.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, '/papers/me/bed3-2014-periods-line.png')
  returning id
)
insert into me_q select 'B17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'B17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ms. Karma', false, 1), ('B', 'Ms. Sunita', false, 2), ('C', 'Mr. Sunil', true, 3), ('D', 'Mr. Sonam', false, 4)) as v(label, body, ok, pos) where me_q.key = 'B17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The line graph shows the teaching periods of four science teachers from Monday to Friday: Ms. Sunita 3, 4, 4, 5, 6; Ms. Karma 4, 4, 4, 4, 4; Mr. Sonam 6, 5, 4, 3, 2; Mr. Sunil 5, 4, 5, 5, 4. Together, the four science teachers have the fewest periods on', null, 'Daily totals: Mon 18, Tue 17, Wed 17, Thu 17, Fri 16.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, '/papers/me/bed3-2014-periods-line.png')
  returning id
)
insert into me_q select 'B18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'B18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Tuesday', false, 1), ('B', 'Thursday', false, 2), ('C', 'Wednesday', false, 3), ('D', 'Friday', true, 4)) as v(label, body, ok, pos) where me_q.key = 'B18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The line graph shows the teaching periods of four science teachers from Monday to Friday: Ms. Sunita 3, 4, 4, 5, 6; Ms. Karma 4, 4, 4, 4, 4; Mr. Sonam 6, 5, 4, 3, 2; Mr. Sunil 5, 4, 5, 5, 4. Which of the following is TRUE of Mr. Sonam?', null, '6, 5, 4, 3, 2: one fewer each day.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, '/papers/me/bed3-2014-periods-line.png')
  returning id
)
insert into me_q select 'B19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'B19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'He has the highest number of teaching periods.', false, 1), ('B', 'His number of periods declines steadily as the week progresses.', true, 2), ('C', 'He is not sincere in his duties and does not attend class regularly.', false, 3), ('D', 'He has the same number of teaching periods every day.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'B19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The line graph shows the teaching periods of four science teachers from Monday to Friday: Ms. Sunita 3, 4, 4, 5, 6; Ms. Karma 4, 4, 4, 4, 4; Mr. Sonam 6, 5, 4, 3, 2; Mr. Sunil 5, 4, 5, 5, 4. Which of the following statements is TRUE?', null, 'The highest daily count is 6. Karma has 4 every day; the women have 42 periods, the men 43.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, '/papers/me/bed3-2014-periods-line.png')
  returning id
)
insert into me_q select 'B20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'B20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ms. Karma''s teaching is not improving.', false, 1), ('B', 'The female teachers have more teaching periods in a week than the male teachers.', false, 2), ('C', 'Ms. Karma has the fewest periods on Thursday.', false, 3), ('D', 'No teacher has more than 6 teaching periods in a day.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'B20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Class III literacy and numeracy test scores (English, Mathematics):
Boys: Ram 7, 7; Ajay 7, 6; Pema 5, 4; Dorji 8, 5; Sangay 6, 4; Tashi 8, 6; Penjor 9, 9; Minjur 5, 4.
Girls: Rinchen 6, 8; Dema 7, 7; Damchen 5, 6; Lhaki 7, 4; Seldon 5, 7; Kalpana 8, 8; Maya 5, 6; Sonam 7, 4; Tara 7, 6; Mamta 7, 7; Choden 6, 5; Tshering 7, 4.
The ratio of boys to girls in the class is', null, '8 boys and 12 girls: 8:12 = 2:3.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'B21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'B21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1:2', false, 1), ('B', '2:3', true, 2), ('C', '2:4', false, 3), ('D', '1:3', false, 4)) as v(label, body, ok, pos) where me_q.key = 'B21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Class III literacy and numeracy test scores (English, Mathematics):
Boys: Ram 7, 7; Ajay 7, 6; Pema 5, 4; Dorji 8, 5; Sangay 6, 4; Tashi 8, 6; Penjor 9, 9; Minjur 5, 4.
Girls: Rinchen 6, 8; Dema 7, 7; Damchen 5, 6; Lhaki 7, 4; Seldon 5, 7; Kalpana 8, 8; Maya 5, 6; Sonam 7, 4; Tara 7, 6; Mamta 7, 7; Choden 6, 5; Tshering 7, 4.
Which of the following statements is TRUE?', null, 'Penjor has the top score (9) in both tests. Averages: English boys 6.9, girls 6.4; Mathematics boys 5.6, girls 6.0.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'B22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'B22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The same student scored the highest in both tests.', true, 1), ('B', 'In Mathematics, the average performance of boys is better than that of girls.', false, 2), ('C', 'In English, the average performance of girls is better than that of boys.', false, 3), ('D', 'On average, the girls scored higher than the boys in both tests.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'B22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The pie chart shows parents'' occupations in a school: Civil service 28%, Farmer 27%, Corporation 18%, Private business 12%, NGO 4%, and an 11% slice drawn out as a smaller circle made of RBA 8%, RBP 2% and RBG 1%. The smaller circle represents the parents who are employed', null, 'RBA, RBP and RBG are the Royal Bhutan Army, Police and Bodyguard.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, '/papers/me/bed3-2014-parent-occupation.png')
  returning id
)
insert into me_q select 'B23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'B23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'outside Bhutan.', false, 1), ('B', 'in the armed forces.', true, 2), ('C', 'by private businesses.', false, 3), ('D', 'both in private businesses and corporations.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'B23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The pie chart shows parents'' occupations in a school: Civil service 28%, Farmer 27%, Corporation 18%, Private business 12%, NGO 4%, and an 11% slice drawn out as a smaller circle made of RBA 8%, RBP 2% and RBG 1%. Most students of the school are children of parents who are', null, 'Civil service is the largest slice (28%); farmers are 27%.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, '/papers/me/bed3-2014-parent-occupation.png')
  returning id
)
insert into me_q select 'B24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'B24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Employed by corporations', false, 1), ('B', 'Armed force personnel', false, 2), ('C', 'Farmers', false, 3), ('D', 'Civil servants', true, 4)) as v(label, body, ok, pos) where me_q.key = 'B24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The pie chart shows parents'' occupations in a school: Civil service 28%, Farmer 27%, Corporation 18%, Private business 12%, NGO 4%, and an 11% slice drawn out as a smaller circle made of RBA 8%, RBP 2% and RBG 1%. If the total number of students in the school is 650, how many students have parents who work in NGOs?', null, '4% of 650 = 26.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'basic-data-interpretation'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, '/papers/me/bed3-2014-parent-occupation.png')
  returning id
)
insert into me_q select 'B25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'B25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '43', false, 1), ('B', '4', false, 2), ('C', '26', true, 3), ('D', '96', false, 4)) as v(label, body, ok, pos) where me_q.key = 'B25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'How many centimetres (cm) are there in 1¾ km?', null, '1 km = 100,000 cm; 1.75 x 100,000 = 175,000 cm.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C76', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C76' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1,750 cm', false, 1), ('B', '175,000 cm', true, 2), ('C', '17,500 cm', false, 3), ('D', '1,750,000 cm', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C76';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Out of 150 students, 30% failed a test. The teacher had expected only 20% to fail. How many more students failed than expected?', null, '45 failed, 30 were expected: 15 more.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C77', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C77' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '15 students', true, 1), ('B', '45 students', false, 2), ('C', '30 students', false, 3), ('D', '10 students', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C77';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A person buys a tablecloth with a marked price of Nu 300 at a 20% discount. At what price should he sell it to make a 20% profit?', null, 'Cost 300 x 0.8 = 240; 240 x 1.2 = Nu 288.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C78', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C78' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Nu 360', false, 1), ('B', 'Nu 288', true, 2), ('C', 'Nu 240', false, 3), ('D', 'Nu 322', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C78';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a mathematics exam, a student divides a number by 3/4 when he is supposed to multiply it by 4/3. What is the percentage error in his answer?', null, 'Dividing by 3/4 is the same as multiplying by 4/3, so there is no error.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C79', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C79' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '5%', false, 1), ('B', '25%', false, 2), ('C', '0%', true, 3), ('D', '50%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C79';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a class, 3/4 of the boys like mathematics and 1/2 like science; 1/4 of those who like science do not like mathematics. What fraction of the boys like neither mathematics nor science?', null, 'Science but not mathematics = 1/4 x 1/2 = 1/8. Liking at least one = 3/4 + 1/8 = 7/8, so neither = 1/8.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C81', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C81' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1/2', false, 1), ('B', '1/6', false, 2), ('C', '1/4', false, 3), ('D', '1/8', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C81';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Dawa signs a contract to work for 30 days. He is paid Nu 200 for each day he works and fined Nu 20 for each day he is absent. At the end of the month he earns Nu 4,900. How many days was he absent?', null, 'If he is absent a days: 200(30 - a) - 20a = 4,900, so 6,000 - 220a = 4,900 and a = 5.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C82', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C82' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '6 days', false, 1), ('B', '7 days', false, 2), ('C', '5 days', true, 3), ('D', '4 days', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C82';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Yangchen runs 5 km towards the north, then turns right and walks 4 km. Then she takes another right turn and runs 5 km. How far is she from the starting point?', null, 'North 5, east 4, south 5: she ends 4 km east of the start.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C83', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C83' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '10 km', false, 1), ('B', '4 km', true, 2), ('C', '14 km', false, 3), ('D', '5 km', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C83';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If a boarding school buys X kilograms of vegetables for Nu P, what would be the cost of buying Y kilograms?', null, 'Cost per kg = P/X; for Y kg: PY/X.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C84', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C84' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Nu PX/Y', false, 1), ('B', 'Nu PY/X', true, 2), ('C', 'Nu P/XY', false, 3), ('D', 'Nu Y/PX', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C84';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A student got twice as many questions wrong as he got right. If he attempted 84 questions, how many did he answer correctly?', null, 'Right r, wrong 2r: 3r = 84, r = 28.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C85', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C85' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '42', false, 1), ('B', '56', false, 2), ('C', '16', false, 3), ('D', '28', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C85';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'At the end of a teachers'' workshop, all 7 participants shake hands with each other once. How many handshakes are made in total?', null, '7 x 6 / 2 = 21.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C86', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C86' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '28', false, 1), ('B', '14', false, 2), ('C', '49', false, 3), ('D', '21', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C86';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A school arranges an annual picnic. For every 20 students one teacher is assigned. If there are 672 people at the picnic, how many teachers are present?', null, 'Each group is 21 people (20 students + 1 teacher): 672 / 21 = 32 teachers.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C87', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C87' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '28', false, 1), ('B', '32', true, 2), ('C', '26', false, 3), ('D', '34', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C87';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A spreadsheet has these values - row 1: A1 = 9, B1 = 4, C1 = 6, D1 = 0; row 2: A2 = 13, B2 = 3, C2 = 7, D2 = 1; row 3: A3 = 5, B3 = 12, C3 = 10, D3 = 8. Multiply A1 by B2, add D3 to the result and then divide by C2. What is the final answer?', null, '(9 x 3 + 8) / 7 = 35 / 7 = 5.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C88', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C88' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '7', false, 1), ('B', '9', false, 2), ('C', '5', true, 3), ('D', '10', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C88';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Last year customs at Paro International Airport caught 120 people smuggling gold, antiques and restricted plants in the ratio 5:2:3. How many were caught smuggling antiques?', null, '2/10 x 120 = 24.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C89', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C89' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '36', false, 1), ('B', '10', false, 2), ('C', '24', true, 3), ('D', '60', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C89';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'You are facing north. Turn 90 degrees left. Turn 180 degrees right. Reverse the direction. Turn 90 degrees left. Reverse the direction. In which direction are you facing now?', null, 'North - left: west - 180: east - reverse: west - left: south - reverse: north.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C90', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C90' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'North', true, 1), ('B', 'West', false, 2), ('C', 'East', false, 3), ('D', 'South', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C90';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Pema thought of a number. She added 7 to it and multiplied the result by 3. Next she took away 5 and finally divided by 4 to get 7. What number did she start with?', null, 'Work backwards: 7 x 4 = 28, + 5 = 33, / 3 = 11, - 7 = 4.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C91', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C91' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '4', true, 1), ('B', '9', false, 2), ('C', '12', false, 3), ('D', '1', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C91';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'C is 4 years older than B but 2 years younger than A, while B and D are twins. By how many years is A older than D?', null, 'A = C + 2 = B + 6, and D = B, so A is 6 years older than D.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C92', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C92' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1 year', false, 1), ('B', '4 years', false, 2), ('C', '2 years', false, 3), ('D', '6 years', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C92';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a class there are 5 students from Paro, 4 from Trashigang, 6 from Thimphu and 3 from Sarpang. If you pick 2 students, what is the probability that they are NOT from Lhuentse?', null, 'No student is from Lhuentse, so the event is certain: probability 1.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C93', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C93' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0', false, 1), ('B', '1/9', false, 2), ('C', 'Cannot be determined', false, 3), ('D', '1', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C93';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If 3x + 2y = 9 and 5x - y = 2, find the values of x and y.', null, 'y = 5x - 2; 3x + 10x - 4 = 9 gives x = 1, y = 3.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C94', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C94' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'x = 4 and y = 5', false, 1), ('B', 'x = 1 and y = 3', true, 2), ('C', 'x = 3 and y = 1', false, 3), ('D', 'x = 2 and y = 1', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C94';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a school, 20 students like basketball, 18 like football and 25 like tennis. 9 like basketball and football, 10 like football and tennis, and 12 like basketball and tennis. 5 like all three games and 6 like none. Find the total number of students.', null, 'At least one game: 20 + 18 + 25 - 9 - 10 - 12 + 5 = 37; plus 6 = 43.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C95', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C95' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '43', true, 1), ('B', '52', false, 2), ('C', '37', false, 3), ('D', '63', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C95';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A father says to his son, ''I am 20 years older than you. After five years, I will be three times your age.'' What is the father''s present age?', null, 'Son s: s + 25 = 3(s + 5), so s = 5 and the father is 25.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C96', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C96' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '40 years', false, 1), ('B', '35 years', false, 2), ('C', '25 years', true, 3), ('D', '30 years', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C96';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Thinley can finish a piece of work in 5 days and Sangay in 10 days. If they work together for 2 days, what fraction of the work is still remaining?', null, 'Together 1/5 + 1/10 = 3/10 a day; in 2 days 3/5, so 2/5 remains.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C97', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C97' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '4/5', false, 1), ('B', '1/5', false, 2), ('C', '3/5', false, 3), ('D', '2/5', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C97';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'How many days are there in x weeks and x days?', null, '7x + x = 8x.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C98', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C98' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '7 + x', false, 1), ('B', '14x', false, 2), ('C', '8x', true, 3), ('D', '7x²', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C98';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the value of [(119 + 345)² + (119 - 345)²] / (119 x 119 + 345 x 345)?', null, '(a + b)² + (a - b)² = 2(a² + b²), so the value is 2.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C99', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C99' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '4', false, 1), ('B', '1', false, 2), ('C', '2', true, 3), ('D', '3', false, 4)) as v(label, body, ok, pos) where me_q.key = 'C99';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If you unscramble the letters of the two words ''NLOGDE GRNLAU'', you get a(n) ______ of Bhutan.', null, 'GOLDEN LANGUR, a monkey found in Bhutan.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'C100', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C100' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mountain', false, 1), ('B', 'Flower', false, 2), ('C', 'Bird', false, 3), ('D', 'Animal', true, 4)) as v(label, body, ok, pos) where me_q.key = 'C100';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which professional would have to take the Hippocratic Oath?', null, 'The Hippocratic Oath is the traditional oath of physicians.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D52', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'D52' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Doctor', true, 1), ('B', 'Judge', false, 2), ('C', 'Teacher', false, 3), ('D', 'Engineer', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D52';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The book ''The God of Small Things'' was written by', null, 'Arundhati Roy; it won the Booker Prize in 1997.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D53', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'D53' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Khushwant Singh', false, 1), ('B', 'Maya Angelou', false, 2), ('C', 'Arundhati Roy', true, 3), ('D', 'Benazir Bhutto', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D53';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which country in Europe is known as the ''land of a thousand lakes''?', null, 'Finland has tens of thousands of lakes and is called the land of a thousand lakes.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D54', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'D54' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Finland', true, 1), ('B', 'Sweden', false, 2), ('C', 'Scotland', false, 3), ('D', 'Norway', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D54';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following would you find in the National Emblem of Bhutan?', null, 'First Schedule of the Constitution: a double diamond thunderbolt (dorji) placed above a lotus.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D55', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'D55' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A circle that projects four diamond thunderbolts placed above the lotus', false, 1), ('B', 'A circle that projects a golden thunderbolt placed above the lotus', false, 2), ('C', 'A circle that projects a diamond thunderbolt placed above the lotus', false, 3), ('D', 'A circle that projects a double diamond thunderbolt placed above the lotus', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D55';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following countries lies on two continents?', null, 'Turkey lies in Europe (Thrace) and Asia (Anatolia).', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D59', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'D59' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'China', false, 1), ('B', 'Turkey', true, 2), ('C', 'Australia', false, 3), ('D', 'Iraq', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D59';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Who propounded the philosophy of education known as Naturalism?', null, 'Jean-Jacques Rousseau (Emile, 1762).', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D61', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'D61' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Tagore', false, 1), ('B', 'Aristotle', false, 2), ('C', 'Plato', false, 3), ('D', 'Rousseau', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D61';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Who wrote the book ''Frames of Mind: The Theory of Multiple Intelligences''?', null, 'Howard Gardner, 1983.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D62', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'D62' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Parker J. Palmer', false, 1), ('B', 'Paul Johnson', false, 2), ('C', 'Howard Gardner', true, 3), ('D', 'Samuel L. Blumenfeld', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D62';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which communication app came to prominence and played a major role during the Hong Kong protests of 2014?', null, 'FireChat works phone-to-phone without the internet and was widely used by protesters.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D63', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'D63' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Snapchat', false, 1), ('B', 'HipChat', false, 2), ('C', 'Twitter', false, 3), ('D', 'FireChat', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D63';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the full form of the acronym OPEC?', null, 'Organization of the Petroleum Exporting Countries.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D64', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'D64' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The Organization for Peace and Economic Cooperation', false, 1), ('B', 'The Organization of the Petroleum Exporting Countries', true, 2), ('C', 'The Organization for Parents Education and Counseling', false, 3), ('D', 'The Organization of Police Edification and Cooperation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D64';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'On which denomination of the 2006-series ngultrum notes is Simtokha Dzong illustrated?', null, 'The Nu 1 note shows Simtokha Dzong; the Nu 5 note shows Paro Taktsang.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D67', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'D67' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Five ngultrum note', false, 1), ('B', 'Ten ngultrum note', false, 2), ('C', 'One ngultrum note', true, 3), ('D', 'Hundred ngultrum note', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D67';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the term of office of the Drangpons of the Supreme Court of Bhutan?', null, 'Article 21 of the Constitution: 10 years or until the age of 65 (the Chief Justice 5 years).', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D69', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'D69' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '10 years', true, 1), ('B', '5 years', false, 2), ('C', '15 years', false, 3), ('D', '3 years', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D69';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Who composed the original 12-line lyrics of the national anthem of Bhutan?', null, 'The words are by Dasho Gyaldun Thinley; Aku Tongmi composed the music.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D70', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'D70' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Dasho Aku Tongmi', false, 1), ('B', 'Dasho Sangay Dorji', false, 2), ('C', 'Dasho Gyaldun Thinley', true, 3), ('D', 'Dasho Shingkhar Lam', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D70';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The national tree of Bhutan is the', null, 'The Himalayan cypress.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D71', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'D71' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'oak', false, 1), ('B', 'rhododendron', false, 2), ('C', 'blue pine', false, 3), ('D', 'cypress', true, 4)) as v(label, body, ok, pos) where me_q.key = 'D71';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'His Majesty the Fourth Druk Gyalpo was born in the year of the', null, 'He was born on 11 November 1955, a Wood Sheep year.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D72', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'D72' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'sheep', true, 1), ('B', 'dragon', false, 2), ('C', 'monkey', false, 3), ('D', 'horse', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D72';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The book ''The History of Bhutan'', published in April 2013, was written by', null, 'Karma Phuntsho, The History of Bhutan (Random House India, 2013).', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D73', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'D73' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Dr. C. T. Dorji', false, 1), ('B', 'Dr. Karma Phuntsho', true, 2), ('C', 'Dasho Karma Ura', false, 3), ('D', 'Pavan K. Varma', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D73';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In 1973 Bhutan issued a set of postage stamps showing roses. What was unique about them?', null, 'The 1973 rose stamps were perfumed - often called the world''s first scented stamps. (Bhutan''s other firsts: 3D stamps 1967, steel stamps 1969, CD-ROM stamp 2008.)', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'D75', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'D75' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'They were the world''s first 3D stamps.', false, 1), ('B', 'They were the world''s first scented stamps.', true, 2), ('C', 'They were the world''s first metallic stamps.', false, 3), ('D', 'They were the world''s first CD-ROM postage stamps.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'D75';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Five students are ranked. Karma is above Sonam but below Pema. Dawa is below Sonam. Pema is below Tashi. Who is ranked third?', null, 'The order is Tashi, Pema, Karma, Sonam, Dawa, so Karma is third.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'logical-reasoning'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'AN1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Karma', true, 1), ('B', 'Tashi', false, 2), ('C', 'Pema', false, 3), ('D', 'Sonam', false, 4)) as v(label, body, ok, pos) where me_q.key = 'AN1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Point P lies on the line segment AB, between A and B. Which of the following is always TRUE?', null, 'The two parts of a segment add up to the whole; P need not be the midpoint.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'problem-solving'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'CN1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'AP + PB = AB', true, 1), ('B', 'AP = PB', false, 2), ('C', 'AB < PB', false, 3), ('D', 'AP > PB', false, 4)) as v(label, body, ok, pos) where me_q.key = 'CN1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Who founded the first kindergarten (''children''s garden'')?', null, 'Friedrich Froebel opened the first kindergarten in Germany in 1837.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'DN1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Friedrich Froebel', true, 1), ('B', 'Johann Pestalozzi', false, 2), ('C', 'John Locke', false, 3), ('D', 'Maria Montessori', false, 4)) as v(label, body, ok, pos) where me_q.key = 'DN1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Who is the youngest person ever to receive a Nobel Prize (the Peace Prize, 2014, for girls'' right to education)?', null, 'Malala Yousafzai was 17 when she shared the 2014 Nobel Peace Prize.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'DN2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Malala Yousafzai', true, 1), ('B', 'Aung San Suu Kyi', false, 2), ('C', 'Greta Thunberg', false, 3), ('D', 'Kailash Satyarthi', false, 4)) as v(label, body, ok, pos) where me_q.key = 'DN2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Under the Constitution of Bhutan, who appoints the Chief Justice of Bhutan?', null, 'Article 21: the Druk Gyalpo appoints the Chief Justice in consultation with the National Judicial Commission.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'DN3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The Prime Minister', false, 1), ('B', 'The Druk Gyalpo', true, 2), ('C', 'The National Assembly', false, 3), ('D', 'The National Council', false, 4)) as v(label, body, ok, pos) where me_q.key = 'DN3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Bhutan is often described as a ''carbon-negative'' country. This means that it', null, 'Bhutan''s forests absorb more carbon dioxide than the country emits.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'DN4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'absorbs more carbon dioxide than it emits', true, 1), ('B', 'imports all its electricity', false, 2), ('C', 'has banned all vehicles', false, 3), ('D', 'emits no carbon dioxide at all', false, 4)) as v(label, body, ok, pos) where me_q.key = 'DN4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which educator developed a method for young children based on self-directed activity, hands-on learning materials and a prepared environment?', null, 'The Montessori method, developed by the Italian doctor Maria Montessori.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'DN5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'B. F. Skinner', false, 1), ('B', 'Jean Piaget', false, 2), ('C', 'John Dewey', false, 3), ('D', 'Maria Montessori', true, 4)) as v(label, body, ok, pos) where me_q.key = 'DN5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which institution sets and conducts the BCSE (Bhutan Civil Service Examination) papers for graduates, including B.Ed. graduates?', null, 'The Royal Civil Service Commission (RCSC) conducts the BCSE.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'DN6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Royal Civil Service Commission', true, 1), ('B', 'Ministry of Education and Skills Development', false, 2), ('C', 'Royal University of Bhutan', false, 3), ('D', 'Bhutan Council for School Examinations and Assessment', false, 4)) as v(label, body, ok, pos) where me_q.key = 'DN6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Thorndike''s ''Law of Effect'' states that', null, 'Responses followed by satisfaction are strengthened; those followed by discomfort are weakened.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'DN7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'learning happens only by imitation', false, 1), ('B', 'what is learned first is remembered best', false, 2), ('C', 'learning depends on the learner''s readiness', false, 3), ('D', 'behaviour followed by a satisfying result is likely to be repeated', true, 4)) as v(label, body, ok, pos) where me_q.key = 'DN7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which Bhutanese film was nominated for the Academy Award (Oscar) for Best International Feature Film?', null, 'Lunana: A Yak in the Classroom (Pawo Choyning Dorji) was nominated at the 2022 Academy Awards.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'DN8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The Cup', false, 1), ('B', 'Lunana: A Yak in the Classroom', true, 2), ('C', 'Travellers and Magicians', false, 3), ('D', 'Hema Hema: Sing Me a Song While I Wait', false, 4)) as v(label, body, ok, pos) where me_q.key = 'DN8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which United Nations Sustainable Development Goal is about quality education?', null, 'SDG 4: inclusive and equitable quality education and lifelong learning for all.', '[]'::jsonb, (select id from public.subjects where slug = 'teacher-aptitude'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'teacher-aptitude') and t.slug = 'general-awareness'), (select id from public.exam_papers where code = 'me-bed-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'DN9', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'SDG 3', false, 1), ('B', 'SDG 10', false, 2), ('C', 'SDG 4', true, 3), ('D', 'SDG 1', false, 4)) as v(label, body, ok, pos) where me_q.key = 'DN9';
commit;

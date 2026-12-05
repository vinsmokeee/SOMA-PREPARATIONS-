-- ME Paper II (Technical, Nursing): new questions, batch 3: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'general-subject-knowledge'), 'nursing-data-interpretation', 'Nursing: data interpretation' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'general-subject-knowledge'), 'nursing-problem-solving', 'Nursing: problem solving' on conflict (subject_id, slug) do nothing;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A 40-bed ward has 34 patients. What is its bed occupancy percentage?', null, '34 / 40 x 100 = 85%.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '80', false, 1), ('B', '75', false, 2), ('C', '85', true, 3), ('D', '90', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NB1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A mother brings a 2-year-old child with fast breathing, chest indrawing and unable to drink. What should be the nurse''s priority?', null, 'Chest indrawing together with inability to drink is a danger sign in a young child; urgent treatment and referral is needed.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Treat as a severe case: give the first dose of a suitable treatment and refer urgently to the hospital', true, 1), ('B', 'Advise home rest and a call back after a week', false, 2), ('C', 'Give only a cough syrup and send the child home', false, 3), ('D', 'Wait for the weight record before taking any action', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NB2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A health worker walks 3 km to a village at 4 km/h and returns at 6 km/h. What is the total time for the round trip?', null, 'Going: 45 min; returning: 30 min; total 75 min.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '45 minutes', false, 1), ('B', '75 minutes', true, 2), ('C', '90 minutes', false, 3), ('D', '60 minutes', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NB3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The ratio of nurses to patients on a night shift is 2 : 15. If 8 nurses are on duty, how many patients can they care for under this ratio?', null, '8 / 2 = 4 units; 4 x 15 = 60 patients.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '48', false, 1), ('B', '60', true, 2), ('C', '50', false, 3), ('D', '64', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NB4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A nurse can delegate to a nursing assistant. Which task is safest to delegate?', null, 'Assessment, teaching and clinical judgement stay with the nurse; routine measurement on a stable patient can be delegated.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Assessing a patient who has just returned from surgery', false, 1), ('B', 'Deciding whether to hold a dose of medicine', false, 2), ('C', 'Teaching a newly diagnosed diabetic about insulin', false, 3), ('D', 'Measuring and recording the weight of a stable patient', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NB5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If DOCTOR is coded as 4-15-3-20-15-18 (position of each letter), what is the code for BED?', null, 'B=2, E=5, D=4.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2-5-4', true, 1), ('B', '1-5-4', false, 2), ('C', '3-5-4', false, 3), ('D', '2-4-5', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NB6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A nurse starts a 9-hour shift at 6:45 a.m. with a 45-minute break included. At what time does the shift end?', null, '6:45 a.m. + 9 hours = 3:45 p.m.; the break is part of the 9 hours.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '4:30 p.m.', false, 1), ('B', '2:45 p.m.', false, 2), ('C', '3:45 p.m.', true, 3), ('D', '3:00 p.m.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NB7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Pema is taller than Dorji, and Dorji is taller than Karma. Sonam is shorter than Karma. Who is the second shortest?', null, 'Order tallest to shortest: Pema, Dorji, Karma, Sonam, so Karma is second shortest.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Dorji', false, 1), ('B', 'Pema', false, 2), ('C', 'Karma', true, 3), ('D', 'Sonam', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NB8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Nurse A has 8 patients with low acuity, and Nurse B has 4 patients who are critically ill. Which is the best way to look at this when assigning the next admission?', null, 'Fair assignment considers the patients'' needs and the nurse''s skills, not only the head count.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB9', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Always give it to the senior-most nurse', false, 1), ('B', 'Consider the acuity (how sick) as well as the number of patients when assigning the work', true, 2), ('C', 'Always give it to the nurse who has just come on duty', false, 3), ('D', 'Always give the next admission to the nurse with the fewest patients', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NB9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which patient should be placed nearest to the nurses'' station?', null, 'High-risk, confused patients are placed where they can be seen often.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB10', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A patient who has come for a routine check-up', false, 1), ('B', 'A patient who is visiting another ward', false, 2), ('C', 'A confused patient who is at high risk of falling', true, 3), ('D', 'A patient who is independent and going home today', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NB10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient is scheduled to go for surgery in 1 hour, but the consent form is not signed and the patient says that he does not understand the operation. What should the nurse do?', null, 'Valid consent requires understanding; the responsible doctor must explain and the patient must agree before surgery.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB11', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Sign the form as a witness without speaking to the patient', false, 1), ('B', 'Let the family sign on the patient''s behalf while the patient is able to decide', false, 2), ('C', 'Send the patient to the theatre and sort out the form afterwards', false, 3), ('D', 'Inform the surgeon so that the procedure is explained and consent is taken properly before the patient goes', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NB11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The mean age of 5 patients in a room is 40 years. One 60-year-old leaves and the mean of the remaining four becomes', null, 'Total 200; minus 60 = 140; 140 / 4 = 35.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB12', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '38 years', false, 1), ('B', '32 years', false, 2), ('C', '40 years', false, 3), ('D', '35 years', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NB12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Nurse A can finish the morning dressings alone in 6 hours and nurse B alone in 3 hours. Working together, how long do they take?', null, 'Rate = 1/6 + 1/3 = 1/2 per hour, so 2 hours.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB13', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2 hours', true, 1), ('B', '4.5 hours', false, 2), ('C', '1.5 hours', false, 3), ('D', '3 hours', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NB13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If today is Wednesday, what day will it be 100 days from today?', null, '100 mod 7 = 2; Wednesday + 2 days = Friday.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB14', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Monday', false, 1), ('B', 'Saturday', false, 2), ('C', 'Thursday', false, 3), ('D', 'Friday', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NB14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A nurse has 10 minutes before the doctor''s round and the following jobs: (1) write the daily notes, (2) check a patient who just rang the bell with sudden shortness of breath, (3) tidy the nurses'' station, (4) restock the dressing trolley. What is done first?', null, 'Sudden breathlessness is a possible emergency, so the call is answered first.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB15', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Write the daily notes', false, 1), ('B', 'Restock the dressing trolley', false, 2), ('C', 'Tidy the nurses'' station', false, 3), ('D', 'Go to the patient who rang the bell for breathlessness', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NB15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A nurse''s three test scores average 72. What score on the fourth test makes the average of four tests 75?', null, 'Needed total 300; present total 216; 300 - 216 = 84.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB16', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '75', false, 1), ('B', '78', false, 2), ('C', '84', true, 3), ('D', '80', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NB16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient on bed rest is at risk for pressure sores. Which plan best prevents them?', null, 'Pressure relief, skin care and repositioning are the core of prevention.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB17', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Rub the bony areas hard every day', false, 1), ('B', 'Change position at least every 2 hours, keep the skin clean and dry, and use a pressure-relieving mattress', true, 2), ('C', 'Use a plastic sheet directly under the bare skin', false, 3), ('D', 'Keep the patient in one position to avoid pain', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NB17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A diabetic patient on the ward has a foot ulcer that has turned black with a foul smell, and the patient now has fever. The most appropriate nursing action is to:', null, 'A black, foul-smelling wound with fever suggests gangrene or spreading infection, which needs urgent medical review.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB18', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Advise massage over the ulcer', false, 1), ('B', 'Apply a tight bandage and discharge the patient', false, 2), ('C', 'Continue the same dressing for a week without review', false, 3), ('D', 'Report to the doctor immediately because this may be spreading infection or gangrene', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NB18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The ward uses 3 rolls of bandage per day. A store has 100 rolls. For how many full days will the store last?', null, '100 / 3 = 33.3, so 33 full days.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB19', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '34 days', false, 1), ('B', '30 days', false, 2), ('C', '32 days', false, 3), ('D', '33 days', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NB19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If every vaccinated child is registered and no registered child is turned away, then', null, 'Vaccinated implies registered, and registered implies not turned away, so vaccinated children are not turned away.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB20', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'No vaccinated child is turned away', true, 1), ('B', 'No registered child is vaccinated', false, 2), ('C', 'All registered children are vaccinated', false, 3), ('D', 'Some vaccinated children are turned away', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NB20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A nurse notes that three children in the same class have come with diarrhoea and vomiting on the same day. What is the best first public-health step?', null, 'A cluster of cases suggests a common source; reporting and simple control measures begin at once.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB21', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Treat each child separately and tell nobody', false, 1), ('B', 'Report to the health officer, ask about common food or water, and advise hand washing and oral rehydration', true, 2), ('C', 'Advise that every child in the school must take antibiotics', false, 3), ('D', 'Close the health centre', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NB21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a road accident, the rescuer finds four casualties. In START triage, which casualty is tagged RED (immediate)?', null, 'In START a respiratory rate above 30 per minute puts the casualty in the red group; walking casualties are green, and a casualty who does not breathe after the airway is opened is black.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Radiation Emergency Medical Management (US HHS), START Adult Triage (text version) https://remm.hhs.gov/startalgotext.htm (web search summary only; page not opened)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB22', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'One who is breathing at 34 breaths per minute', true, 1), ('B', 'One who is not breathing even after the airway is opened', false, 2), ('C', 'One who has a small scalp wound but is calm and breathing 18 per minute', false, 3), ('D', 'One who can stand up and walk to the rescuer', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NB22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient who has been bedridden for 10 days suddenly complains of sharp chest pain and sudden shortness of breath. The nurse should suspect:', null, 'Prolonged immobility increases the risk of deep vein clots that may travel to the lungs, causing sudden chest pain and breathlessness.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB23', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Insomnia', false, 1), ('B', 'Constipation', false, 2), ('C', 'Pulmonary embolism', true, 3), ('D', 'Dry skin', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NB23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient''s observation is needed every 90 minutes starting at 6:00 a.m. What is the time of the fourth observation (the first is at 6:00 a.m.)?', null, 'Times: 6:00, 7:30, 9:00, 10:30. The fourth is 10:30 a.m.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB24', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '11:00 a.m.', false, 1), ('B', '10:30 a.m.', true, 2), ('C', '9:00 a.m.', false, 3), ('D', '10:00 a.m.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NB24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Three patients are waiting at the OPD triage desk: P has severe lower abdominal pain with a rigid abdomen and a fast pulse, Q has a mild sore throat for two days, R has an old, healed scar that itches. In what order should they be seen?', null, 'P may have an acute abdomen (urgent); a sore throat is next; the healed scar is not urgent.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB25', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'P, Q, R', true, 1), ('B', 'Q, R, P', false, 2), ('C', 'R, Q, P', false, 3), ('D', 'Q, P, R', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NB25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'There is one ventilator and two patients need it. Patient X is expected to recover with ventilation; patient Y has a very poor chance of survival even with it. What principle guides the nurse and the team?', null, 'In shortage the fair approach is to use the resource where benefit is greatest, based on clinical criteria agreed by the team.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB26', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Give it to whoever arrived first', false, 1), ('B', 'Allocate scarce resources to the patient who is likely to benefit most', true, 2), ('C', 'Give it to the older patient', false, 3), ('D', 'Give it to the patient whose family is more insistent', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NB26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A nurse has just received a verbal report on five patients. Using the idea of ''unstable before stable'', which patient should be seen first?', null, 'New chest pain with ECG change may be a heart attack and is life-threatening, so this unstable patient takes priority.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB27', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A patient asking for a second blanket', false, 1), ('B', 'A patient who is waiting for a routine dressing', false, 2), ('C', 'A patient who needs help to walk to the toilet', false, 3), ('D', 'A patient with chest pain whose ECG changed 10 minutes ago', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NB27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A store keeps gloves in boxes of 100. A ward uses 36 pairs per day (2 gloves per pair). How many full boxes are needed for 25 days?', null, '36 x 2 x 25 = 1,800 gloves; 1,800 / 100 = 18 boxes.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB28', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '17', false, 1), ('B', '18', true, 2), ('C', '9', false, 3), ('D', '20', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NB28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The weights (kg) of five newborns are 2.8, 3.2, 3.0, 3.4 and 2.6. What is the mean birth weight?', null, 'Total 15.0 / 5 = 3.0 kg.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB29', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '3.1 kg', false, 1), ('B', '3.0 kg', true, 2), ('C', '3.2 kg', false, 3), ('D', '2.9 kg', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NB29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A referral vehicle covers a 120 km journey in 3 hours. At the same speed, how far would it travel in 80 minutes?', null, 'Speed 40 km/h; 80 min = 4/3 h; distance 53.3 km.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB30', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '40 km', false, 1), ('B', '50 km', false, 2), ('C', '60 km', false, 3), ('D', '53.3 km', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NB30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient with a severe burn of 30% of the body arrives. After the airway, what is an immediate priority?', null, 'Large burns cause fluid loss and shock; intravenous fluid replacement is a major early step.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB31', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Giving a large meal', false, 1), ('B', 'Bursting all blisters at once', false, 2), ('C', 'Starting intravenous fluids according to the doctor''s order and keeping the patient warm', true, 3), ('D', 'Applying butter or oil on the burn', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NB31';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the series 1, 4, 9, 16, 25, ?, 49 the missing number is', null, 'These are square numbers; 6 squared is 36.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB32', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '35', false, 1), ('B', '36', true, 2), ('C', '38', false, 3), ('D', '30', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NB32';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a class of 40 nursing students, 65% passed the first attempt. After a repeat test 6 more passed. How many have still not passed?', null, '65% of 40 = 26 passed; 26 + 6 = 32; 40 - 32 = 8.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB33', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '8', true, 1), ('B', '6', false, 2), ('C', '14', false, 3), ('D', '10', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NB33';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient is found to have two identical-looking vials in the drug trolley with similar names. The safest step before giving the medicine is to:', null, 'Look-alike drugs cause errors; reading the label against the order and double-checking prevents harm.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB34', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Pick the vial on the left because it is used more often', false, 1), ('B', 'Give a half dose of both', false, 2), ('C', 'Guess from the colour of the cap', false, 3), ('D', 'Read the label against the order and check the patient''s identity, then confirm with a colleague if unsure', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NB34';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient''s fluid intake over the day was 1,250 ml orally and 1,000 ml intravenously. The urine output was 1,800 ml and other losses were 300 ml. What is the fluid balance?', null, 'Intake 2,250 ml minus output 2,100 ml = +150 ml.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB35', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '-150 ml', false, 1), ('B', '+150 ml', true, 2), ('C', '+450 ml', false, 3), ('D', '+2,250 ml', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NB35';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A nurse is caring for a patient who refuses a dressing change. The patient is alert and understands the risks. What should the nurse do?', null, 'A capable patient has the right to refuse; the nurse informs, respects and documents.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB36', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Explain the benefits and risks, respect the decision and document the refusal and inform the doctor', true, 1), ('B', 'Tell the patient that he will be discharged', false, 2), ('C', 'Force the dressing while the patient is distracted', false, 3), ('D', 'Do nothing and not record anything', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NB36';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a series of bed numbers 3, 6, 12, 24, 48, ? the next number is', null, 'Each term is double the one before: 48 x 2 = 96.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB37', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '60', false, 1), ('B', '72', false, 2), ('C', '84', false, 3), ('D', '96', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NB37';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Two nurses share 45 dressings in the ratio 4 : 5. How many dressings does the one with the larger share do?', null, 'Each part = 45/9 = 5; larger share = 5 x 5 = 25.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB38', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '24', false, 1), ('B', '20', false, 2), ('C', '25', true, 3), ('D', '27', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NB38';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Four patients reach the emergency room together. Which one should the triage nurse send to the resuscitation area first?', null, 'Airway comes first in the A-B-C order; a threatened airway is the most time-critical problem.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB39', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A boy with a small cut on his chin that is no longer bleeding', false, 1), ('B', 'A woman with a closed wrist fracture and a pain score of 6', false, 2), ('C', 'A man with a fever for three days who is walking and talking normally', false, 3), ('D', 'A man whose airway is partly blocked by swelling after a wasp sting and who is struggling to breathe', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NB39';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A nurse has to solve a problem: the same medication error happened three times in one month on the ward. What is the most useful step?', null, 'Repeated errors point to a system weakness; a root-cause review improves safety without blame.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB40', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Stop using the medicine from the ward', false, 1), ('B', 'Look for the common cause in the process (labelling, shift handover, storage) and fix the system', true, 2), ('C', 'Blame the nurse who was on duty the last time', false, 3), ('D', 'Ignore it because no patient was harmed', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NB40';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Find the missing number: 2, 6, 12, 20, 30, ?', null, 'The terms are n(n+1): 1x2, 2x3, 3x4, 4x5, 5x6, 6x7 = 42.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB41', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '36', false, 1), ('B', '40', false, 2), ('C', '44', false, 3), ('D', '42', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NB41';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a queue at the OPD, Lhamo is 7th from the front and 12th from the back. How many people are in the queue?', null, '7 + 12 - 1 = 18.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB42', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '19', false, 1), ('B', '18', true, 2), ('C', '20', false, 3), ('D', '17', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NB42';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The number of deliveries in a hospital rose from 400 to 460 in a year. What is the percentage increase?', null, '(460 - 400) / 400 x 100 = 15%.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB43', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '15', true, 1), ('B', '12', false, 2), ('C', '60', false, 3), ('D', '13', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NB43';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A ward had 60 patients on Monday. By Tuesday, 15% were discharged and 6 new patients were admitted. How many patients are there on Tuesday?', null, '15% of 60 = 9 discharged; 60 - 9 + 6 = 57.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB44', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '63', false, 1), ('B', '57', true, 2), ('C', '51', false, 3), ('D', '54', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NB44';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of these is the best example of an ''actual'' (not potential) nursing problem?', null, 'A pressure sore that is already present is an actual problem; the others are risk (potential) problems.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB45', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Risk for falls', false, 1), ('B', 'Risk for infection after surgery', false, 2), ('C', 'Impaired skin integrity due to a pressure sore on the heel', true, 3), ('D', 'Risk for constipation due to bed rest', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NB45';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Five patients are in beds numbered 1 to 5 in a row. Pema is in bed 2. Sonam is next to Pema but not in bed 1. Dorji is at the left end. Who is in bed 3?', null, 'Dorji is in bed 1 (left end); Pema in 2; Sonam beside Pema but not bed 1 so bed 3.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB46', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Dorji', false, 1), ('B', 'Karma', false, 2), ('C', 'Sonam', true, 3), ('D', 'Pema', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NB46';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A ward nurse has four tasks at the start of the shift. Which should be done first?', null, 'A falling blood pressure with pallor and restlessness suggests bleeding or shock and needs immediate assessment; routine tasks wait.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB47', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Reassess a post-operative patient whose blood pressure has dropped and who has become pale and restless', true, 1), ('B', 'Help a stable patient to take a bath', false, 2), ('C', 'Give the 8 a.m. oral vitamin tablets to a stable patient', false, 3), ('D', 'Update the diet chart of a patient who is being discharged tomorrow', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NB47';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'While giving handover, a nurse should mention first the patient who:', null, 'Handover is arranged by clinical priority, so the unstable or changing patient is reported first.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB48', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Is the youngest on the ward', false, 1), ('B', 'Is the sickest or has changed most during the shift', true, 2), ('C', 'Has the longest hospital stay', false, 3), ('D', 'Is waiting for a routine blood report', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NB48';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Dorji walks 5 m north from the nurses'' station, turns right and walks 3 m, then turns right again and walks 5 m. In which direction is he from the station?', null, 'He ends 3 m east of the station.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB49', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'West', false, 1), ('B', 'North', false, 2), ('C', 'East', true, 3), ('D', 'South', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NB49';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient with diabetes has sweating, trembling and confusion. The patient is awake and can swallow. What should the nurse do first?', null, 'These signs fit low blood glucose; confirm and give quick-acting carbohydrate to a patient who is awake and can swallow.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB50', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Keep the patient nil by mouth and wait for the doctor', false, 1), ('B', 'Give a heavy meal of fatty food', false, 2), ('C', 'Give a larger dose of the usual insulin', false, 3), ('D', 'Check the blood glucose and give a quick-acting sugary drink if it is low', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NB50';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A pregnant woman at 34 weeks comes with severe headache, blurred vision and a blood pressure of 170/110 mmHg. What is the priority?', null, 'Severe headache, visual disturbance and high blood pressure in late pregnancy are danger signs of severe pre-eclampsia and need emergency care.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB51', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Advise a salt-free diet and send her home', false, 1), ('B', 'Treat as a possible severe pre-eclampsia: call the doctor at once, keep her under observation and prepare for urgent referral', true, 2), ('C', 'Tell her that these changes are common in pregnancy', false, 3), ('D', 'Ask her to take paracetamol and return after a week', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NB51';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A ward follows a staffing norm of 1 nurse for every 6 patients on the day shift. How many nurses are needed for 54 patients?', null, '54 / 6 = 9 nurses.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB52', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '9', true, 1), ('B', '10', false, 2), ('C', '6', false, 3), ('D', '8', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NB52';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'There are 6 nurses, and each must shake hands once with every other nurse at a ward party. How many handshakes occur?', null, 'n(n-1)/2 = 6 x 5 / 2 = 15.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB53', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '30', false, 1), ('B', '12', false, 2), ('C', '15', true, 3), ('D', '21', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NB53';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An ambulance travels at 60 km/h on a mountain road. How long will it take to cover 45 km?', null, 'Time = 45/60 hour = 45 minutes.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB54', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '40 minutes', false, 1), ('B', '30 minutes', false, 2), ('C', '45 minutes', true, 3), ('D', '1 hour', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NB54';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An unconscious patient is breathing and has no suspected neck injury. The best position to prevent choking on vomit is:', null, 'In the recovery position, fluid drains from the mouth and the airway stays open.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB55', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Flat on the back with the head turned up', false, 1), ('B', 'Prone with the arms stretched above the head', false, 2), ('C', 'The recovery (lateral) position', true, 3), ('D', 'Sitting upright with the head bent forward', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NB55';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following findings in a patient who has just received a blood transfusion needs IMMEDIATE action by the nurse?', null, 'Fever, chills and back pain early in a transfusion suggest an acute reaction; the transfusion is stopped and the doctor called.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB56', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The patient asks how long the bag will take', false, 1), ('B', 'The patient wants to sleep after a heavy meal', false, 2), ('C', 'Slight warmth at the cannula site after one hour with no redness', false, 3), ('D', 'Fever with chills, back pain and a feeling of doom 10 minutes after the start', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NB56';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Nurse Pema is told that the ward will receive 3 emergency admissions, and only 2 beds are empty. Which patient is the BEST candidate for transfer to the step-down unit to free a bed?', null, 'A stable patient can safely move to a lower level of care; unstable patients stay where monitoring is highest.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB57', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A patient with a new unstable heart rhythm', false, 1), ('B', 'A patient who has been stable for 48 hours and needs only routine monitoring', true, 2), ('C', 'A patient who is bleeding after surgery', false, 3), ('D', 'A patient who just had a seizure', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NB57';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A nurse suspects that a patient on the ward is being abused at home. What is the most appropriate first step?', null, 'Safety and confidentiality matter: assess privately, document facts and report through proper channels.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB58', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Make a private, non-judgemental assessment, document it and follow the reporting policy', true, 1), ('B', 'Post the suspicion on social media', false, 2), ('C', 'Confront the family members in front of other patients', false, 3), ('D', 'Ignore it because it is a family matter', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NB58';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A ward round starts on the first Monday of a month that has 31 days and begins on a Saturday. On what date is the first Monday?', null, 'Saturday is the 1st, Sunday the 2nd, Monday the 3rd.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB59', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2nd', false, 1), ('B', '1st', false, 2), ('C', '4th', false, 3), ('D', '3rd', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NB59';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient with a chest drain bottle shows continuous bubbling in the water-seal chamber when the nurse enters the room. The first action is to:', null, 'Continuous bubbling means an air leak (in the tubing or lung); the nurse checks connections and the patient before acting further. Raising the bottle can push fluid back into the chest.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB60', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Clamp the drain at the chest wall at once and walk away', false, 1), ('B', 'Document it as normal and recheck after the shift', false, 2), ('C', 'Check the tubing and connections for an air leak and assess the patient''s breathing', true, 3), ('D', 'Raise the drain bottle above the chest level', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NB60';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A nurse notices that a patient''s urine output has been 20 ml in the last 4 hours although the patient drank well. The best next action is to:', null, 'A very low urine output can mean a blocked catheter, low blood volume or kidney problem; check and report promptly.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB61', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Check the catheter and the patient''s vital signs and report to the doctor', true, 1), ('B', 'Remove the catheter and go for a break', false, 2), ('C', 'Record the figure and take no action', false, 3), ('D', 'Ask the patient to drink less water', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NB61';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A pattern of ward visitors per hour is 5, 10, 8, 16, 14, 28, ? The next number is', null, 'The pattern alternates: double, then subtract 2 (5x2=10, 10-2=8, 8x2=16, 16-2=14, 14x2=28, 28-2=26).', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB62', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '26', true, 1), ('B', '30', false, 2), ('C', '56', false, 3), ('D', '24', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NB62';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'During a disaster drill, a casualty has a deep cut that is bleeding heavily but he is conscious and breathing 22 times per minute with good capillary refill. The first action is to:', null, 'Life-threatening bleeding is controlled immediately with direct pressure.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB63', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Control the bleeding with direct pressure', true, 1), ('B', 'Wait until all other casualties are counted', false, 2), ('C', 'Remove all his clothing to look for other injuries first', false, 3), ('D', 'Give a long explanation about the drill', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NB63';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following patients on a surgical ward needs the nurse''s attention LAST?', null, 'The other three patients show signs of bleeding, a complication or deterioration; the stable, recovering patient can wait.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB64', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A patient who has become confused and short of breath', false, 1), ('B', 'A patient two days after surgery who is comfortable, eating and walking, asking about the discharge date', true, 2), ('C', 'A patient whose wound is oozing fresh blood through the dressing', false, 3), ('D', 'A patient who says that the pain is suddenly much worse after a recent operation on the abdomen', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NB64';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A new nurse is unsure about a doctor''s written order that appears to be too high for the patient''s age. What should she do?', null, 'A doubtful order must be clarified; the nurse is accountable for what she gives.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB65', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ask the patient''s relatives to decide', false, 1), ('B', 'Give it because doctors are never wrong', false, 2), ('C', 'Reduce the dose on her own and give it', false, 3), ('D', 'Clarify the order with the prescriber before giving the medicine', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NB65';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a hospital the ratio of doctors to nurses is 3 : 8. If there are 24 doctors, how many staff (doctors plus nurses) work there?', null, '24 / 3 = 8 units; nurses = 8 x 8 = 64; total = 24 + 64 = 88.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB66', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '72', false, 1), ('B', '96', false, 2), ('C', '64', false, 3), ('D', '88', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NB66';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a code, NURSE is written as OVSTF (each letter moved one place forward). How is CARE written in this code?', null, 'C->D, A->B, R->S, E->F gives DBSF.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB67', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'DCSF', false, 1), ('B', 'DBSF', true, 2), ('C', 'BZQD', false, 3), ('D', 'DBSD', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NB67';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A ward clock shows 2:15 p.m. A patient was admitted 7 hours 50 minutes ago. At what time was the patient admitted?', null, '2:15 p.m. = 14:15; 14:15 - 7:50 = 6:25 a.m.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB68', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '7:25 a.m.', false, 1), ('B', '6:05 a.m.', false, 2), ('C', '6:35 a.m.', false, 3), ('D', '6:25 a.m.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NB68';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A hospital has 250 beds. If 20% of beds must always be kept free for emergencies, how many beds can be used for routine admissions?', null, '80% of 250 = 200 beds.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB69', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '225', false, 1), ('B', '180', false, 2), ('C', '50', false, 3), ('D', '200', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NB69';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which casualty is tagged BLACK (expectant or dead) in START triage when resources are very limited?', null, 'START tags a casualty who does not breathe after one attempt to open the airway as black; rapid breathing is red and walking casualties are green.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Radiation Emergency Medical Management (US HHS), START Adult Triage (text version) https://remm.hhs.gov/startalgotext.htm (web search summary only; page not opened)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB70', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A casualty who breathes 40 times per minute', false, 1), ('B', 'A casualty with a broken arm who is speaking normally', false, 2), ('C', 'A casualty who is not breathing after the airway has been opened', true, 3), ('D', 'A casualty who can walk but has a deep leg cut', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NB70';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A nurse finds an unresponsive patient on the ward. After checking that the scene is safe, what is the next step?', null, 'Check response and breathing at once and call for help before starting CPR if the patient is not breathing normally.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB71', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Turn the patient to the prone position', false, 1), ('B', 'Start giving oral fluids', false, 2), ('C', 'Check for response and breathing, and call for help', true, 3), ('D', 'Take a full set of history from the family', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NB71';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Tashi says, "Her mother is the only daughter of my mother." How is the woman related to Tashi?', null, 'The only daughter of Tashi''s mother is Tashi; so the woman''s mother is Tashi, and the woman is Tashi''s daughter.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB72', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Niece', false, 1), ('B', 'Mother', false, 2), ('C', 'Sister', false, 3), ('D', 'Daughter', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NB72';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In which order should a nurse manage these needs of a patient according to Maslow''s hierarchy?', null, 'Physiological needs such as oxygenation come first, then comfort and safety, then learning and belonging needs.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB73', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Oxygen, then pain relief, then safety (side rails), then explanation of the treatment plan', true, 1), ('B', 'Pain relief, explanation, safety, then oxygen', false, 2), ('C', 'Safety, explanation, oxygen, then pain relief', false, 3), ('D', 'Explanation of the plan, safety, pain relief, then oxygen', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NB73';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Complete the series of daily admissions on a ward: 4, 7, 12, 19, 28, ?', null, 'Differences are 3, 5, 7, 9, so the next difference is 11: 28 + 11 = 39.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB74', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '39', true, 1), ('B', '37', false, 2), ('C', '40', false, 3), ('D', '38', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NB74';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Find the next number in the series 100, 91, 83, 76, 70, ?', null, 'The differences are 9, 8, 7, 6, so the next difference is 5: 70 - 5 = 65.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-problem-solving'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NB75', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '63', false, 1), ('B', '65', true, 2), ('C', '64', false, 3), ('D', '66', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NB75';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Medical ward, one week. Patients at the start of Monday: 36.
Day: Admissions / Discharges
Monday: 15 / 12
Tuesday: 21 / 21
Wednesday: 13 / 13
Thursday: 10 / 6
Friday: 6 / 2
Saturday: 14 / 17

What was the total number of admissions during the week?', null, 'Sum of the admissions = 79.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '84', false, 1), ('B', '82', false, 2), ('C', '76', false, 3), ('D', '79', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NC1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Medical ward, one week. Patients at the start of Monday: 36.
Day: Admissions / Discharges
Monday: 15 / 12
Tuesday: 21 / 21
Wednesday: 13 / 13
Thursday: 10 / 6
Friday: 6 / 2
Saturday: 14 / 17

By how many did the number of patients in the ward change from the start of Monday to the end of Saturday?', null, 'Admissions 79 - discharges 71 = +8.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '-8', false, 1), ('B', '71', false, 2), ('C', '8', true, 3), ('D', '79', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Medical ward, one week. Patients at the start of Monday: 36.
Day: Admissions / Discharges
Monday: 15 / 12
Tuesday: 21 / 21
Wednesday: 13 / 13
Thursday: 10 / 6
Friday: 6 / 2
Saturday: 14 / 17

On which day were the admissions highest?', null, 'The highest admissions figure is 21 on Tuesday.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Monday', false, 1), ('B', 'Thursday', false, 2), ('C', 'Tuesday', true, 3), ('D', 'Wednesday', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Medical ward, one week. Patients at the start of Monday: 36.
Day: Admissions / Discharges
Monday: 15 / 12
Tuesday: 21 / 21
Wednesday: 13 / 13
Thursday: 10 / 6
Friday: 6 / 2
Saturday: 14 / 17

What was the average number of discharges per day?', null, '71 / 6 = 11.8.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '11.1', false, 1), ('B', '12.3', false, 2), ('C', '13.2', false, 3), ('D', '11.8', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NC4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Medical ward, one week. Patients at the start of Monday: 36.
Day: Admissions / Discharges
Monday: 15 / 12
Tuesday: 21 / 21
Wednesday: 13 / 13
Thursday: 10 / 6
Friday: 6 / 2
Saturday: 14 / 17

How many patients were in the ward at the end of Wednesday?', null, 'Opening 36 + admissions to Wednesday (49) - discharges (46) = 39.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '37', false, 1), ('B', '41', false, 2), ('C', '39', true, 3), ('D', '43', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Surgical ward, one week. Patients at the start of Monday: 29.
Day: Admissions / Discharges
Monday: 21 / 18
Tuesday: 7 / 6
Wednesday: 17 / 20
Thursday: 19 / 15
Friday: 9 / 4
Saturday: 14 / 16

On which day were the admissions highest?', null, 'The highest admissions figure is 21 on Monday.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Wednesday', false, 1), ('B', 'Thursday', false, 2), ('C', 'Tuesday', false, 3), ('D', 'Monday', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NC6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Surgical ward, one week. Patients at the start of Monday: 29.
Day: Admissions / Discharges
Monday: 21 / 18
Tuesday: 7 / 6
Wednesday: 17 / 20
Thursday: 19 / 15
Friday: 9 / 4
Saturday: 14 / 16

What was the average number of discharges per day?', null, '79 / 6 = 13.2.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '13.2', true, 1), ('B', '12.5', false, 2), ('C', '14.5', false, 3), ('D', '13.7', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Surgical ward, one week. Patients at the start of Monday: 29.
Day: Admissions / Discharges
Monday: 21 / 18
Tuesday: 7 / 6
Wednesday: 17 / 20
Thursday: 19 / 15
Friday: 9 / 4
Saturday: 14 / 16

How many patients were in the ward at the end of Thursday?', null, 'Opening 29 + admissions to Thursday (64) - discharges (59) = 34.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '36', false, 1), ('B', '32', false, 2), ('C', '38', false, 3), ('D', '34', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NC8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Surgical ward, one week. Patients at the start of Monday: 29.
Day: Admissions / Discharges
Monday: 21 / 18
Tuesday: 7 / 6
Wednesday: 17 / 20
Thursday: 19 / 15
Friday: 9 / 4
Saturday: 14 / 16

What percentage of the week''s discharges took place on Friday? (to one decimal place)', null, '4 / 79 x 100 = 5.1%.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC9', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '7.6', false, 1), ('B', '5.1', true, 2), ('C', '3.3', false, 3), ('D', '4.6', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Surgical ward, one week. Patients at the start of Monday: 29.
Day: Admissions / Discharges
Monday: 21 / 18
Tuesday: 7 / 6
Wednesday: 17 / 20
Thursday: 19 / 15
Friday: 9 / 4
Saturday: 14 / 16

On Friday, what was the ratio of admissions to discharges in its simplest form?', null, '9 : 4 reduced by their common factor.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC10', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '9:6', false, 1), ('B', '4:9', false, 2), ('C', '9:4', true, 3), ('D', '10:4', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Paediatric ward, one week. Patients at the start of Monday: 30.
Day: Admissions / Discharges
Monday: 6 / 9
Tuesday: 7 / 6
Wednesday: 13 / 17
Thursday: 18 / 14
Friday: 19 / 21
Saturday: 21 / 25

How many patients were in the ward at the end of Wednesday?', null, 'Opening 30 + admissions to Wednesday (26) - discharges (32) = 24.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC11', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '28', false, 1), ('B', '26', false, 2), ('C', '24', true, 3), ('D', '22', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Paediatric ward, one week. Patients at the start of Monday: 30.
Day: Admissions / Discharges
Monday: 6 / 9
Tuesday: 7 / 6
Wednesday: 13 / 17
Thursday: 18 / 14
Friday: 19 / 21
Saturday: 21 / 25

What percentage of the week''s discharges took place on Tuesday? (to one decimal place)', null, '6 / 92 x 100 = 6.5%.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC12', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '7.1', false, 1), ('B', '9', false, 2), ('C', '6.5', true, 3), ('D', '4.7', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Paediatric ward, one week. Patients at the start of Monday: 30.
Day: Admissions / Discharges
Monday: 6 / 9
Tuesday: 7 / 6
Wednesday: 13 / 17
Thursday: 18 / 14
Friday: 19 / 21
Saturday: 21 / 25

On Friday, what was the ratio of admissions to discharges in its simplest form?', null, '19 : 21 reduced by their common factor.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC13', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '19:23', false, 1), ('B', '21:19', false, 2), ('C', '19:21', true, 3), ('D', '20:21', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Paediatric ward, one week. Patients at the start of Monday: 30.
Day: Admissions / Discharges
Monday: 6 / 9
Tuesday: 7 / 6
Wednesday: 13 / 17
Thursday: 18 / 14
Friday: 19 / 21
Saturday: 21 / 25

What is the difference between the highest and the lowest number of admissions in the week?', null, '21 - 6 = 15.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC14', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '13', false, 1), ('B', '15', true, 2), ('C', '18', false, 3), ('D', '17', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Paediatric ward, one week. Patients at the start of Monday: 30.
Day: Admissions / Discharges
Monday: 6 / 9
Tuesday: 7 / 6
Wednesday: 13 / 17
Thursday: 18 / 14
Friday: 19 / 21
Saturday: 21 / 25

What was the total number of admissions during the week?', null, 'Sum of the admissions = 84.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC15', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '84', true, 1), ('B', '87', false, 2), ('C', '89', false, 3), ('D', '81', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Maternity ward, one week. Patients at the start of Monday: 35.
Day: Admissions / Discharges
Monday: 8 / 11
Tuesday: 19 / 22
Wednesday: 11 / 12
Thursday: 9 / 8
Friday: 18 / 19
Saturday: 15 / 18

On Wednesday, what was the ratio of admissions to discharges in its simplest form?', null, '11 : 12 reduced by their common factor.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC16', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '12:12', false, 1), ('B', '11:14', false, 2), ('C', '11:12', true, 3), ('D', '12:11', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Maternity ward, one week. Patients at the start of Monday: 35.
Day: Admissions / Discharges
Monday: 8 / 11
Tuesday: 19 / 22
Wednesday: 11 / 12
Thursday: 9 / 8
Friday: 18 / 19
Saturday: 15 / 18

What is the difference between the highest and the lowest number of admissions in the week?', null, '19 - 8 = 11.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC17', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '11', true, 1), ('B', '14', false, 2), ('C', '9', false, 3), ('D', '13', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Maternity ward, one week. Patients at the start of Monday: 35.
Day: Admissions / Discharges
Monday: 8 / 11
Tuesday: 19 / 22
Wednesday: 11 / 12
Thursday: 9 / 8
Friday: 18 / 19
Saturday: 15 / 18

What was the total number of admissions during the week?', null, 'Sum of the admissions = 80.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC18', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '77', false, 1), ('B', '83', false, 2), ('C', '80', true, 3), ('D', '85', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Maternity ward, one week. Patients at the start of Monday: 35.
Day: Admissions / Discharges
Monday: 8 / 11
Tuesday: 19 / 22
Wednesday: 11 / 12
Thursday: 9 / 8
Friday: 18 / 19
Saturday: 15 / 18

By how many did the number of patients in the ward change from the start of Monday to the end of Saturday?', null, 'Admissions 80 - discharges 90 = -10.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC19', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '10', false, 1), ('B', '90', false, 2), ('C', '80', false, 3), ('D', '-10', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NC19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Maternity ward, one week. Patients at the start of Monday: 35.
Day: Admissions / Discharges
Monday: 8 / 11
Tuesday: 19 / 22
Wednesday: 11 / 12
Thursday: 9 / 8
Friday: 18 / 19
Saturday: 15 / 18

On which day were the admissions highest?', null, 'The highest admissions figure is 19 on Tuesday.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC20', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Monday', false, 1), ('B', 'Thursday', false, 2), ('C', 'Wednesday', false, 3), ('D', 'Tuesday', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NC20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Orthopaedic ward, one week. Patients at the start of Monday: 30.
Day: Admissions / Discharges
Monday: 21 / 19
Tuesday: 18 / 16
Wednesday: 8 / 10
Thursday: 19 / 23
Friday: 6 / 7
Saturday: 9 / 13

What was the total number of admissions during the week?', null, 'Sum of the admissions = 81.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC21', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '81', true, 1), ('B', '78', false, 2), ('C', '86', false, 3), ('D', '84', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Orthopaedic ward, one week. Patients at the start of Monday: 30.
Day: Admissions / Discharges
Monday: 21 / 19
Tuesday: 18 / 16
Wednesday: 8 / 10
Thursday: 19 / 23
Friday: 6 / 7
Saturday: 9 / 13

By how many did the number of patients in the ward change from the start of Monday to the end of Saturday?', null, 'Admissions 81 - discharges 88 = -7.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC22', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '7', false, 1), ('B', '88', false, 2), ('C', '-7', true, 3), ('D', '81', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Orthopaedic ward, one week. Patients at the start of Monday: 30.
Day: Admissions / Discharges
Monday: 21 / 19
Tuesday: 18 / 16
Wednesday: 8 / 10
Thursday: 19 / 23
Friday: 6 / 7
Saturday: 9 / 13

On which day were the admissions highest?', null, 'The highest admissions figure is 21 on Monday.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC23', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Thursday', false, 1), ('B', 'Wednesday', false, 2), ('C', 'Tuesday', false, 3), ('D', 'Monday', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NC23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Orthopaedic ward, one week. Patients at the start of Monday: 30.
Day: Admissions / Discharges
Monday: 21 / 19
Tuesday: 18 / 16
Wednesday: 8 / 10
Thursday: 19 / 23
Friday: 6 / 7
Saturday: 9 / 13

What was the average number of discharges per day?', null, '88 / 6 = 14.7.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC24', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '14.7', true, 1), ('B', '13.5', false, 2), ('C', '14', false, 3), ('D', '15.2', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Orthopaedic ward, one week. Patients at the start of Monday: 30.
Day: Admissions / Discharges
Monday: 21 / 19
Tuesday: 18 / 16
Wednesday: 8 / 10
Thursday: 19 / 23
Friday: 6 / 7
Saturday: 9 / 13

How many patients were in the ward at the end of Saturday?', null, 'Opening 30 + admissions to Saturday (81) - discharges (88) = 23.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC25', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '21', false, 1), ('B', '23', true, 2), ('C', '27', false, 3), ('D', '25', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Observation chart of a child with pneumonia (pulse beats per minute / temperature in degrees C)
6 a.m.: 90 / 38.7
10 a.m.: 92 / 39.3
2 p.m.: 96 / 39.6
6 p.m.: 86 / 38.6
10 p.m.: 83 / 37.7
2 a.m.: 76 / 37.3

At what time was the temperature highest?', null, 'The highest temperature is 39.6 at 2 p.m..', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC26', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '10 a.m.', false, 1), ('B', '6 p.m.', false, 2), ('C', '6 a.m.', false, 3), ('D', '2 p.m.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NC26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Observation chart of a child with pneumonia (pulse beats per minute / temperature in degrees C)
6 a.m.: 90 / 38.7
10 a.m.: 92 / 39.3
2 p.m.: 96 / 39.6
6 p.m.: 86 / 38.6
10 p.m.: 83 / 37.7
2 a.m.: 76 / 37.3

What was the mean pulse rate of the six readings?', null, '523 / 6 = 87.2.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC27', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '88.7', false, 1), ('B', '85', false, 2), ('C', '90.6', false, 3), ('D', '87.2', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NC27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Observation chart of a child with pneumonia (pulse beats per minute / temperature in degrees C)
6 a.m.: 90 / 38.7
10 a.m.: 92 / 39.3
2 p.m.: 96 / 39.6
6 p.m.: 86 / 38.6
10 p.m.: 83 / 37.7
2 a.m.: 76 / 37.3

By how many beats per minute did the pulse change between 6 a.m. and 6 p.m.?', null, '|86 - 90| = 4.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC28', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '6', false, 1), ('B', '7', false, 2), ('C', '3', false, 3), ('D', '4', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NC28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Observation chart of a child with pneumonia (pulse beats per minute / temperature in degrees C)
6 a.m.: 90 / 38.7
10 a.m.: 92 / 39.3
2 p.m.: 96 / 39.6
6 p.m.: 86 / 38.6
10 p.m.: 83 / 37.7
2 a.m.: 76 / 37.3

How many readings show a pulse of more than 89 beats per minute?', null, 'Count the pulse values above 89: 3.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC29', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '3', true, 1), ('B', '2', false, 2), ('C', '1', false, 3), ('D', '0', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Observation chart of a child with pneumonia (pulse beats per minute / temperature in degrees C)
6 a.m.: 90 / 38.7
10 a.m.: 92 / 39.3
2 p.m.: 96 / 39.6
6 p.m.: 86 / 38.6
10 p.m.: 83 / 37.7
2 a.m.: 76 / 37.3

Between which two consecutive readings was the largest change in pulse (up or down)?', null, 'The change 96 to 86 = 10, the largest.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC30', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '6 a.m. and 10 a.m.', false, 1), ('B', '2 p.m. and 6 p.m.', true, 2), ('C', '10 a.m. and 2 p.m.', false, 3), ('D', '6 p.m. and 10 p.m.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Observation chart of a post-operative adult (pulse beats per minute / temperature in degrees C)
6 a.m.: 91 / 38.6
10 a.m.: 95 / 39.1
2 p.m.: 106 / 39.3
6 p.m.: 86 / 38.2
10 p.m.: 83 / 37.7
2 a.m.: 71 / 37.1

By how many beats per minute did the pulse change between 6 a.m. and 10 a.m.?', null, '|95 - 91| = 4.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC31', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '3', false, 1), ('B', '6', false, 2), ('C', '7', false, 3), ('D', '4', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NC31';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Observation chart of a post-operative adult (pulse beats per minute / temperature in degrees C)
6 a.m.: 91 / 38.6
10 a.m.: 95 / 39.1
2 p.m.: 106 / 39.3
6 p.m.: 86 / 38.2
10 p.m.: 83 / 37.7
2 a.m.: 71 / 37.1

How many readings show a pulse of more than 90 beats per minute?', null, 'Count the pulse values above 90: 3.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC32', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1', false, 1), ('B', '3', true, 2), ('C', '2', false, 3), ('D', '0', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC32';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Observation chart of a post-operative adult (pulse beats per minute / temperature in degrees C)
6 a.m.: 91 / 38.6
10 a.m.: 95 / 39.1
2 p.m.: 106 / 39.3
6 p.m.: 86 / 38.2
10 p.m.: 83 / 37.7
2 a.m.: 71 / 37.1

Between which two consecutive readings was the largest change in pulse (up or down)?', null, 'The change 106 to 86 = 20, the largest.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC33', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '6 p.m. and 10 p.m.', false, 1), ('B', '10 a.m. and 2 p.m.', false, 2), ('C', '2 p.m. and 6 p.m.', true, 3), ('D', '6 a.m. and 10 a.m.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC33';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Observation chart of a post-operative adult (pulse beats per minute / temperature in degrees C)
6 a.m.: 91 / 38.6
10 a.m.: 95 / 39.1
2 p.m.: 106 / 39.3
6 p.m.: 86 / 38.2
10 p.m.: 83 / 37.7
2 a.m.: 71 / 37.1

What is the difference between the highest and the lowest temperature recorded (in degrees C)?', null, '39.3 - 37.1 = 2.2.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC34', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2.4', false, 1), ('B', '2.2', true, 2), ('C', '2', false, 3), ('D', '2.6', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC34';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Observation chart of a post-operative adult (pulse beats per minute / temperature in degrees C)
6 a.m.: 91 / 38.6
10 a.m.: 95 / 39.1
2 p.m.: 106 / 39.3
6 p.m.: 86 / 38.2
10 p.m.: 83 / 37.7
2 a.m.: 71 / 37.1

By what percentage did the pulse fall from its highest reading to the last reading? (to one decimal place)', null, '(106 - 71) / 106 x 100 = 33.0%.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC35', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '33', true, 1), ('B', '30.6', false, 2), ('C', '49.3', false, 3), ('D', '36', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC35';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Observation chart of a patient with typhoid fever (pulse beats per minute / temperature in degrees C)
6 a.m.: 94 / 38.8
10 a.m.: 100 / 38.9
2 p.m.: 102 / 39.5
6 p.m.: 85 / 38.2
10 p.m.: 77 / 37.8
2 a.m.: 81 / 37.3

Between which two consecutive readings was the largest change in pulse (up or down)?', null, 'The change 102 to 85 = 17, the largest.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC36', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2 p.m. and 6 p.m.', true, 1), ('B', '10 a.m. and 2 p.m.', false, 2), ('C', '6 p.m. and 10 p.m.', false, 3), ('D', '6 a.m. and 10 a.m.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC36';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Observation chart of a patient with typhoid fever (pulse beats per minute / temperature in degrees C)
6 a.m.: 94 / 38.8
10 a.m.: 100 / 38.9
2 p.m.: 102 / 39.5
6 p.m.: 85 / 38.2
10 p.m.: 77 / 37.8
2 a.m.: 81 / 37.3

What is the difference between the highest and the lowest temperature recorded (in degrees C)?', null, '39.5 - 37.3 = 2.2.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC37', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2', false, 1), ('B', '2.4', false, 2), ('C', '2.2', true, 3), ('D', '2.6', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC37';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Observation chart of a patient with typhoid fever (pulse beats per minute / temperature in degrees C)
6 a.m.: 94 / 38.8
10 a.m.: 100 / 38.9
2 p.m.: 102 / 39.5
6 p.m.: 85 / 38.2
10 p.m.: 77 / 37.8
2 a.m.: 81 / 37.3

By what percentage did the pulse fall from its highest reading to the last reading? (to one decimal place)', null, '(102 - 81) / 102 x 100 = 20.6%.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC38', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '25.9', false, 1), ('B', '18.2', false, 2), ('C', '20.6', true, 3), ('D', '23.6', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC38';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Observation chart of a patient with typhoid fever (pulse beats per minute / temperature in degrees C)
6 a.m.: 94 / 38.8
10 a.m.: 100 / 38.9
2 p.m.: 102 / 39.5
6 p.m.: 85 / 38.2
10 p.m.: 77 / 37.8
2 a.m.: 81 / 37.3

At what time was the pulse highest?', null, 'The highest pulse is 102 at 2 p.m..', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC39', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '6 a.m.', false, 1), ('B', '6 p.m.', false, 2), ('C', '2 p.m.', true, 3), ('D', '10 a.m.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC39';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Observation chart of a patient with typhoid fever (pulse beats per minute / temperature in degrees C)
6 a.m.: 94 / 38.8
10 a.m.: 100 / 38.9
2 p.m.: 102 / 39.5
6 p.m.: 85 / 38.2
10 p.m.: 77 / 37.8
2 a.m.: 81 / 37.3

At what time was the temperature highest?', null, 'The highest temperature is 39.5 at 2 p.m..', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC40', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '6 p.m.', false, 1), ('B', '10 a.m.', false, 2), ('C', '6 a.m.', false, 3), ('D', '2 p.m.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NC40';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Observation chart of a patient with a urinary infection (pulse beats per minute / temperature in degrees C)
6 a.m.: 90 / 38.5
10 a.m.: 95 / 38.9
2 p.m.: 103 / 39.2
6 p.m.: 87 / 38.2
10 p.m.: 85 / 37.8
2 a.m.: 75 / 37.1

By what percentage did the pulse fall from its highest reading to the last reading? (to one decimal place)', null, '(103 - 75) / 103 x 100 = 27.2%.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC41', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '37.3', false, 1), ('B', '27.2', true, 2), ('C', '24.8', false, 3), ('D', '30.2', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC41';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Observation chart of a patient with a urinary infection (pulse beats per minute / temperature in degrees C)
6 a.m.: 90 / 38.5
10 a.m.: 95 / 38.9
2 p.m.: 103 / 39.2
6 p.m.: 87 / 38.2
10 p.m.: 85 / 37.8
2 a.m.: 75 / 37.1

At what time was the pulse highest?', null, 'The highest pulse is 103 at 2 p.m..', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC42', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2 p.m.', true, 1), ('B', '6 a.m.', false, 2), ('C', '6 p.m.', false, 3), ('D', '10 a.m.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC42';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Observation chart of a patient with a urinary infection (pulse beats per minute / temperature in degrees C)
6 a.m.: 90 / 38.5
10 a.m.: 95 / 38.9
2 p.m.: 103 / 39.2
6 p.m.: 87 / 38.2
10 p.m.: 85 / 37.8
2 a.m.: 75 / 37.1

At what time was the temperature highest?', null, 'The highest temperature is 39.2 at 2 p.m..', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC43', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '6 a.m.', false, 1), ('B', '2 p.m.', true, 2), ('C', '10 a.m.', false, 3), ('D', '6 p.m.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC43';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Observation chart of a patient with a urinary infection (pulse beats per minute / temperature in degrees C)
6 a.m.: 90 / 38.5
10 a.m.: 95 / 38.9
2 p.m.: 103 / 39.2
6 p.m.: 87 / 38.2
10 p.m.: 85 / 37.8
2 a.m.: 75 / 37.1

What was the mean pulse rate of the six readings?', null, '535 / 6 = 89.2.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC44', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '92.6', false, 1), ('B', '89.2', true, 2), ('C', '87', false, 3), ('D', '90.7', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC44';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Observation chart of a patient with a urinary infection (pulse beats per minute / temperature in degrees C)
6 a.m.: 90 / 38.5
10 a.m.: 95 / 38.9
2 p.m.: 103 / 39.2
6 p.m.: 87 / 38.2
10 p.m.: 85 / 37.8
2 a.m.: 75 / 37.1

By how many beats per minute did the pulse change between 6 a.m. and 10 p.m.?', null, '|85 - 90| = 5.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC45', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '4', false, 1), ('B', '7', false, 2), ('C', '5', true, 3), ('D', '8', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC45';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Observation chart of a woman after delivery (pulse beats per minute / temperature in degrees C)
6 a.m.: 86 / 38.7
10 a.m.: 90 / 39.1
2 p.m.: 96 / 39.6
6 p.m.: 84 / 38.5
10 p.m.: 74 / 37.8
2 a.m.: 75 / 37.0

At what time was the temperature highest?', null, 'The highest temperature is 39.6 at 2 p.m..', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC46', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '6 p.m.', false, 1), ('B', '6 a.m.', false, 2), ('C', '2 p.m.', true, 3), ('D', '10 a.m.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC46';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Observation chart of a woman after delivery (pulse beats per minute / temperature in degrees C)
6 a.m.: 86 / 38.7
10 a.m.: 90 / 39.1
2 p.m.: 96 / 39.6
6 p.m.: 84 / 38.5
10 p.m.: 74 / 37.8
2 a.m.: 75 / 37.0

What was the mean pulse rate of the six readings?', null, '505 / 6 = 84.2.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC47', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '85.7', false, 1), ('B', '84.2', true, 2), ('C', '87.6', false, 3), ('D', '82', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC47';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Observation chart of a woman after delivery (pulse beats per minute / temperature in degrees C)
6 a.m.: 86 / 38.7
10 a.m.: 90 / 39.1
2 p.m.: 96 / 39.6
6 p.m.: 84 / 38.5
10 p.m.: 74 / 37.8
2 a.m.: 75 / 37.0

By how many beats per minute did the pulse change between 2 p.m. and 6 p.m.?', null, '|84 - 96| = 12.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC48', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '14', false, 1), ('B', '12', true, 2), ('C', '15', false, 3), ('D', '11', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC48';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Observation chart of a woman after delivery (pulse beats per minute / temperature in degrees C)
6 a.m.: 86 / 38.7
10 a.m.: 90 / 39.1
2 p.m.: 96 / 39.6
6 p.m.: 84 / 38.5
10 p.m.: 74 / 37.8
2 a.m.: 75 / 37.0

How many readings show a pulse of more than 85 beats per minute?', null, 'Count the pulse values above 85: 3.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC49', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0', false, 1), ('B', '3', true, 2), ('C', '2', false, 3), ('D', '1', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC49';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Observation chart of a woman after delivery (pulse beats per minute / temperature in degrees C)
6 a.m.: 86 / 38.7
10 a.m.: 90 / 39.1
2 p.m.: 96 / 39.6
6 p.m.: 84 / 38.5
10 p.m.: 74 / 37.8
2 a.m.: 75 / 37.0

Between which two consecutive readings was the largest change in pulse (up or down)?', null, 'The change 96 to 84 = 12, the largest.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC50', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '6 p.m. and 10 p.m.', false, 1), ('B', '10 a.m. and 2 p.m.', false, 2), ('C', '2 p.m. and 6 p.m.', true, 3), ('D', '6 a.m. and 10 a.m.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC50';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative immunisation coverage (%) in a district hospital catchment (not official figures); target children per year = 450
Antigen: Year 1 / Year 2 / Year 3 / Year 4
BCG: 98 / 90 / 82 / 87
Penta 3: 91 / 90 / 96 / 89
MR 1: 95 / 90 / 92 / 87
HPV (girls): 82 / 97 / 87 / 83

What is the average coverage of BCG over the four years (in %)?', null, '357 / 4 = 89.3.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC51', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '91.8', false, 1), ('B', '89.3', true, 2), ('C', '90.3', false, 3), ('D', '87.8', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC51';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative immunisation coverage (%) in a district hospital catchment (not official figures); target children per year = 450
Antigen: Year 1 / Year 2 / Year 3 / Year 4
BCG: 98 / 90 / 82 / 87
Penta 3: 91 / 90 / 96 / 89
MR 1: 95 / 90 / 92 / 87
HPV (girls): 82 / 97 / 87 / 83

By how many percentage points did BCG coverage change from Year 1 to Year 4?', null, '87 - 98 = -11.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC52', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '16', false, 1), ('B', '-11', true, 2), ('C', '13', false, 3), ('D', '11', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC52';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative immunisation coverage (%) in a district hospital catchment (not official figures); target children per year = 450
Antigen: Year 1 / Year 2 / Year 3 / Year 4
BCG: 98 / 90 / 82 / 87
Penta 3: 91 / 90 / 96 / 89
MR 1: 95 / 90 / 92 / 87
HPV (girls): 82 / 97 / 87 / 83

About how many children received BCG in Year 1 (coverage x target)?', null, '98% of 450 = 441.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC53', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '451', false, 1), ('B', '429', false, 2), ('C', '441', true, 3), ('D', '466', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC53';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative immunisation coverage (%) in a district hospital catchment (not official figures); target children per year = 450
Antigen: Year 1 / Year 2 / Year 3 / Year 4
BCG: 98 / 90 / 82 / 87
Penta 3: 91 / 90 / 96 / 89
MR 1: 95 / 90 / 92 / 87
HPV (girls): 82 / 97 / 87 / 83

Which antigen had the highest coverage in Year 4?', null, 'Compare the Year 4 values.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC54', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'HPV (girls)', false, 1), ('B', 'MR 1', false, 2), ('C', 'BCG', false, 3), ('D', 'Penta 3', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NC54';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative immunisation coverage (%) in a district hospital catchment (not official figures); target children per year = 450
Antigen: Year 1 / Year 2 / Year 3 / Year 4
BCG: 98 / 90 / 82 / 87
Penta 3: 91 / 90 / 96 / 89
MR 1: 95 / 90 / 92 / 87
HPV (girls): 82 / 97 / 87 / 83

In Year 3, how many percentage points higher or lower was BCG than Penta 3?', null, '|82 - 96| = 14.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC55', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '15', false, 1), ('B', '16', false, 2), ('C', '17', false, 3), ('D', '14', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NC55';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative immunisation coverage (%) in a health centre in a rural block (not official figures); target children per year = 600
Antigen: Year 1 / Year 2 / Year 3 / Year 4
Penta 1: 94 / 85 / 86 / 82
Penta 3: 85 / 98 / 82 / 86
MR 1: 91 / 95 / 85 / 96
PCV 3: 90 / 86 / 89 / 98

About how many children received Penta 3 in Year 2 (coverage x target)?', null, '98% of 600 = 588.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC56', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '613', false, 1), ('B', '598', false, 2), ('C', '588', true, 3), ('D', '576', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC56';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative immunisation coverage (%) in a health centre in a rural block (not official figures); target children per year = 600
Antigen: Year 1 / Year 2 / Year 3 / Year 4
Penta 1: 94 / 85 / 86 / 82
Penta 3: 85 / 98 / 82 / 86
MR 1: 91 / 95 / 85 / 96
PCV 3: 90 / 86 / 89 / 98

Which antigen had the highest coverage in Year 4?', null, 'Compare the Year 4 values.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC57', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Penta 3', false, 1), ('B', 'Penta 1', false, 2), ('C', 'MR 1', false, 3), ('D', 'PCV 3', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NC57';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative immunisation coverage (%) in a health centre in a rural block (not official figures); target children per year = 600
Antigen: Year 1 / Year 2 / Year 3 / Year 4
Penta 1: 94 / 85 / 86 / 82
Penta 3: 85 / 98 / 82 / 86
MR 1: 91 / 95 / 85 / 96
PCV 3: 90 / 86 / 89 / 98

In Year 3, how many percentage points higher or lower was Penta 3 than MR 1?', null, '|82 - 85| = 3.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC58', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '6', false, 1), ('B', '4', false, 2), ('C', '3', true, 3), ('D', '5', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC58';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative immunisation coverage (%) in a health centre in a rural block (not official figures); target children per year = 600
Antigen: Year 1 / Year 2 / Year 3 / Year 4
Penta 1: 94 / 85 / 86 / 82
Penta 3: 85 / 98 / 82 / 86
MR 1: 91 / 95 / 85 / 96
PCV 3: 90 / 86 / 89 / 98

What is the percentage change in MR 1 coverage from Year 1 to Year 2 (relative to Year 1, to one decimal place)?', null, '(95 - 91) / 91 x 100 = 4.4%.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC59', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '4.4', true, 1), ('B', '4', false, 2), ('C', '5.9', false, 3), ('D', '4.2', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC59';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative immunisation coverage (%) in a health centre in a rural block (not official figures); target children per year = 600
Antigen: Year 1 / Year 2 / Year 3 / Year 4
Penta 1: 94 / 85 / 86 / 82
Penta 3: 85 / 98 / 82 / 86
MR 1: 91 / 95 / 85 / 96
PCV 3: 90 / 86 / 89 / 98

In Year 2, about how many children of the target group did NOT receive MR 1?', null, '(100 - 95)% of 600 = 30.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC60', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '21', false, 1), ('B', '30', true, 2), ('C', '38', false, 3), ('D', '50', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC60';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative immunisation coverage (%) in an urban health centre (not official figures); target children per year = 450
Antigen: Year 1 / Year 2 / Year 3 / Year 4
BCG: 94 / 95 / 85 / 85
Penta 3: 86 / 98 / 93 / 98
MR 1: 98 / 86 / 87 / 91
HPV (girls): 96 / 86 / 84 / 84

In Year 3, how many percentage points higher or lower was MR 1 than HPV (girls)?', null, '|87 - 84| = 3.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC61', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '6', false, 1), ('B', '5', false, 2), ('C', '4', false, 3), ('D', '3', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NC61';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative immunisation coverage (%) in an urban health centre (not official figures); target children per year = 450
Antigen: Year 1 / Year 2 / Year 3 / Year 4
BCG: 94 / 95 / 85 / 85
Penta 3: 86 / 98 / 93 / 98
MR 1: 98 / 86 / 87 / 91
HPV (girls): 96 / 86 / 84 / 84

What is the percentage change in HPV (girls) coverage from Year 1 to Year 2 (relative to Year 1, to one decimal place)?', null, '(86 - 96) / 96 x 100 = -10.4%.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC62', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '-10', false, 1), ('B', '-11.6', false, 2), ('C', '-10.4', true, 3), ('D', '-8.9', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC62';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative immunisation coverage (%) in an urban health centre (not official figures); target children per year = 450
Antigen: Year 1 / Year 2 / Year 3 / Year 4
BCG: 94 / 95 / 85 / 85
Penta 3: 86 / 98 / 93 / 98
MR 1: 98 / 86 / 87 / 91
HPV (girls): 96 / 86 / 84 / 84

In Year 2, about how many children of the target group did NOT receive HPV (girls)?', null, '(100 - 86)% of 450 = 63.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC63', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '83', false, 1), ('B', '54', false, 2), ('C', '71', false, 3), ('D', '63', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NC63';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative immunisation coverage (%) in an urban health centre (not official figures); target children per year = 450
Antigen: Year 1 / Year 2 / Year 3 / Year 4
BCG: 94 / 95 / 85 / 85
Penta 3: 86 / 98 / 93 / 98
MR 1: 98 / 86 / 87 / 91
HPV (girls): 96 / 86 / 84 / 84

Which antigen showed the largest rise in coverage between Year 1 and Year 4?', null, 'Compute Year 4 minus Year 1 for each antigen; pick the largest.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC64', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'HPV (girls)', false, 1), ('B', 'BCG', false, 2), ('C', 'MR 1', false, 3), ('D', 'Penta 3', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NC64';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative immunisation coverage (%) in an urban health centre (not official figures); target children per year = 450
Antigen: Year 1 / Year 2 / Year 3 / Year 4
BCG: 94 / 95 / 85 / 85
Penta 3: 86 / 98 / 93 / 98
MR 1: 98 / 86 / 87 / 91
HPV (girls): 96 / 86 / 84 / 84

What is the average coverage of MR 1 over the four years (in %)?', null, '362 / 4 = 90.5.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC65', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '89', false, 1), ('B', '93', false, 2), ('C', '90.5', true, 3), ('D', '91.5', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC65';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative immunisation coverage (%) in a school-based programme (not official figures); target children per year = 450
Antigen: Year 1 / Year 2 / Year 3 / Year 4
Penta 1: 93 / 83 / 85 / 89
Penta 3: 91 / 83 / 98 / 85
MR 1: 91 / 91 / 85 / 96
PCV 3: 95 / 88 / 95 / 92

In Year 2, about how many children of the target group did NOT receive Penta 1?', null, '(100 - 83)% of 450 = 76.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC66', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '84', false, 1), ('B', '76', true, 2), ('C', '67', false, 3), ('D', '96', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC66';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative immunisation coverage (%) in a school-based programme (not official figures); target children per year = 450
Antigen: Year 1 / Year 2 / Year 3 / Year 4
Penta 1: 93 / 83 / 85 / 89
Penta 3: 91 / 83 / 98 / 85
MR 1: 91 / 91 / 85 / 96
PCV 3: 95 / 88 / 95 / 92

Which antigen showed the largest rise in coverage between Year 1 and Year 4?', null, 'Compute Year 4 minus Year 1 for each antigen; pick the largest.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC67', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Penta 3', false, 1), ('B', 'PCV 3', false, 2), ('C', 'Penta 1', false, 3), ('D', 'MR 1', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NC67';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative immunisation coverage (%) in a school-based programme (not official figures); target children per year = 450
Antigen: Year 1 / Year 2 / Year 3 / Year 4
Penta 1: 93 / 83 / 85 / 89
Penta 3: 91 / 83 / 98 / 85
MR 1: 91 / 91 / 85 / 96
PCV 3: 95 / 88 / 95 / 92

What is the average coverage of PCV 3 over the four years (in %)?', null, '370 / 4 = 92.5.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC68', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '92.5', true, 1), ('B', '91', false, 2), ('C', '93.5', false, 3), ('D', '95', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC68';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative immunisation coverage (%) in a school-based programme (not official figures); target children per year = 450
Antigen: Year 1 / Year 2 / Year 3 / Year 4
Penta 1: 93 / 83 / 85 / 89
Penta 3: 91 / 83 / 98 / 85
MR 1: 91 / 91 / 85 / 96
PCV 3: 95 / 88 / 95 / 92

By how many percentage points did PCV 3 coverage change from Year 1 to Year 4?', null, '92 - 95 = -3.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC69', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '3', false, 1), ('B', '5', false, 2), ('C', '8', false, 3), ('D', '-3', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NC69';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative immunisation coverage (%) in a school-based programme (not official figures); target children per year = 450
Antigen: Year 1 / Year 2 / Year 3 / Year 4
Penta 1: 93 / 83 / 85 / 89
Penta 3: 91 / 83 / 98 / 85
MR 1: 91 / 91 / 85 / 96
PCV 3: 95 / 88 / 95 / 92

About how many children received PCV 3 in Year 4 (coverage x target)?', null, '92% of 450 = 414.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC70', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '439', false, 1), ('B', '402', false, 2), ('C', '414', true, 3), ('D', '424', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC70';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative immunisation coverage (%) in a gewog catchment (not official figures); target children per year = 1200
Antigen: Year 1 / Year 2 / Year 3 / Year 4
BCG: 97 / 98 / 97 / 85
Penta 3: 92 / 94 / 83 / 94
MR 1: 91 / 89 / 87 / 89
HPV (girls): 82 / 94 / 97 / 83

What is the average coverage of BCG over the four years (in %)?', null, '377 / 4 = 94.3.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC71', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '96.8', false, 1), ('B', '94.3', true, 2), ('C', '95.3', false, 3), ('D', '92.8', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC71';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative immunisation coverage (%) in a gewog catchment (not official figures); target children per year = 1200
Antigen: Year 1 / Year 2 / Year 3 / Year 4
BCG: 97 / 98 / 97 / 85
Penta 3: 92 / 94 / 83 / 94
MR 1: 91 / 89 / 87 / 89
HPV (girls): 82 / 94 / 97 / 83

By how many percentage points did BCG coverage change from Year 1 to Year 4?', null, '85 - 97 = -12.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC72', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '12', false, 1), ('B', '14', false, 2), ('C', '-12', true, 3), ('D', '17', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC72';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative immunisation coverage (%) in a gewog catchment (not official figures); target children per year = 1200
Antigen: Year 1 / Year 2 / Year 3 / Year 4
BCG: 97 / 98 / 97 / 85
Penta 3: 92 / 94 / 83 / 94
MR 1: 91 / 89 / 87 / 89
HPV (girls): 82 / 94 / 97 / 83

About how many children received BCG in Year 1 (coverage x target)?', null, '97% of 1200 = 1164.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC73', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1189', false, 1), ('B', '1174', false, 2), ('C', '1164', true, 3), ('D', '1152', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC73';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative immunisation coverage (%) in a gewog catchment (not official figures); target children per year = 1200
Antigen: Year 1 / Year 2 / Year 3 / Year 4
BCG: 97 / 98 / 97 / 85
Penta 3: 92 / 94 / 83 / 94
MR 1: 91 / 89 / 87 / 89
HPV (girls): 82 / 94 / 97 / 83

Which antigen had the highest coverage in Year 4?', null, 'Compare the Year 4 values.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC74', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'BCG', false, 1), ('B', 'MR 1', false, 2), ('C', 'HPV (girls)', false, 3), ('D', 'Penta 3', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NC74';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative immunisation coverage (%) in a gewog catchment (not official figures); target children per year = 1200
Antigen: Year 1 / Year 2 / Year 3 / Year 4
BCG: 97 / 98 / 97 / 85
Penta 3: 92 / 94 / 83 / 94
MR 1: 91 / 89 / 87 / 89
HPV (girls): 82 / 94 / 97 / 83

In Year 3, how many percentage points higher or lower was BCG than Penta 3?', null, '|97 - 83| = 14.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC75', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '15', false, 1), ('B', '14', true, 2), ('C', '17', false, 3), ('D', '16', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC75';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hospital A OPD: monthly attendance (illustrative)
Month: General / Dental / Eye
January: 385 / 148 / 63
February: 444 / 151 / 161
March: 481 / 88 / 115
April: 191 / 42 / 91
May: 395 / 53 / 126
June: 475 / 67 / 127

What was the total attendance in March across all departments?', null, 'Add the three departments: 684.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC76', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '684', true, 1), ('B', '694', false, 2), ('C', '674', false, 3), ('D', '709', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC76';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hospital A OPD: monthly attendance (illustrative)
Month: General / Dental / Eye
January: 385 / 148 / 63
February: 444 / 151 / 161
March: 481 / 88 / 115
April: 191 / 42 / 91
May: 395 / 53 / 126
June: 475 / 67 / 127

Which month had the highest total attendance?', null, 'The highest total is 756 in February.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC77', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'February', true, 1), ('B', 'January', false, 2), ('C', 'April', false, 3), ('D', 'March', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC77';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hospital A OPD: monthly attendance (illustrative)
Month: General / Dental / Eye
January: 385 / 148 / 63
February: 444 / 151 / 161
March: 481 / 88 / 115
April: 191 / 42 / 91
May: 395 / 53 / 126
June: 475 / 67 / 127

What was the average monthly attendance in the Dental department?', null, '549 / 6 = 91.5.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC78', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '100.5', false, 1), ('B', '95', false, 2), ('C', '87', false, 3), ('D', '91.5', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NC78';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hospital A OPD: monthly attendance (illustrative)
Month: General / Dental / Eye
January: 385 / 148 / 63
February: 444 / 151 / 161
March: 481 / 88 / 115
April: 191 / 42 / 91
May: 395 / 53 / 126
June: 475 / 67 / 127

In May, what percentage of all attendance was in the Dental department? (to one decimal place)', null, '53 / 574 x 100 = 9.2%.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC79', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '13.4', false, 1), ('B', '7.5', false, 2), ('C', '9.2', true, 3), ('D', '11.3', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC79';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hospital A OPD: monthly attendance (illustrative)
Month: General / Dental / Eye
January: 385 / 148 / 63
February: 444 / 151 / 161
March: 481 / 88 / 115
April: 191 / 42 / 91
May: 395 / 53 / 126
June: 475 / 67 / 127

How many more patients attended the General department than the Dental department over the six months?', null, '2371 - 549 = 1822.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC80', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1822', true, 1), ('B', '1782', false, 2), ('C', '1922', false, 3), ('D', '1862', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC80';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hospital B OPD: monthly attendance (illustrative)
Month: General / Paediatrics / Antenatal
January: 275 / 148 / 142
February: 200 / 74 / 71
March: 479 / 94 / 79
April: 462 / 183 / 169
May: 230 / 82 / 44
June: 437 / 73 / 129

What was the average monthly attendance in the Paediatrics department?', null, '654 / 6 = 109.0.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC81', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '109', true, 1), ('B', '104.5', false, 2), ('C', '112.5', false, 3), ('D', '118', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC81';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hospital B OPD: monthly attendance (illustrative)
Month: General / Paediatrics / Antenatal
January: 275 / 148 / 142
February: 200 / 74 / 71
March: 479 / 94 / 79
April: 462 / 183 / 169
May: 230 / 82 / 44
June: 437 / 73 / 129

In April, what percentage of all attendance was in the Paediatrics department? (to one decimal place)', null, '183 / 814 x 100 = 22.5%.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC82', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '24.6', false, 1), ('B', '20.8', false, 2), ('C', '39.6', false, 3), ('D', '22.5', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NC82';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hospital B OPD: monthly attendance (illustrative)
Month: General / Paediatrics / Antenatal
January: 275 / 148 / 142
February: 200 / 74 / 71
March: 479 / 94 / 79
April: 462 / 183 / 169
May: 230 / 82 / 44
June: 437 / 73 / 129

How many more patients attended the General department than the Paediatrics department over the six months?', null, '2083 - 654 = 1429.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC83', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1389', false, 1), ('B', '1429', true, 2), ('C', '1469', false, 3), ('D', '1529', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC83';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hospital B OPD: monthly attendance (illustrative)
Month: General / Paediatrics / Antenatal
January: 275 / 148 / 142
February: 200 / 74 / 71
March: 479 / 94 / 79
April: 462 / 183 / 169
May: 230 / 82 / 44
June: 437 / 73 / 129

What was the difference in total attendance between the busiest and the quietest month?', null, '814 - 345 = 469.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC84', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '484', false, 1), ('B', '469', true, 2), ('C', '454', false, 3), ('D', '499', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC84';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hospital B OPD: monthly attendance (illustrative)
Month: General / Paediatrics / Antenatal
January: 275 / 148 / 142
February: 200 / 74 / 71
March: 479 / 94 / 79
April: 462 / 183 / 169
May: 230 / 82 / 44
June: 437 / 73 / 129

By what percentage did the total attendance change from February (lowest) to April (highest)? (to one decimal place)', null, '(814 - 345) / 345 x 100 = 135.9%.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC85', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '135.9', true, 1), ('B', '132.6', false, 2), ('C', '139.9', false, 3), ('D', '57.6', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC85';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Basic health unit: monthly attendance (illustrative)
Month: General / Dental / Eye
January: 320 / 162 / 42
February: 188 / 70 / 175
March: 210 / 133 / 98
April: 230 / 118 / 75
May: 471 / 63 / 57
June: 268 / 137 / 68

How many more patients attended the General department than the Dental department over the six months?', null, '1687 - 683 = 1004.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC86', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '964', false, 1), ('B', '1004', true, 2), ('C', '1044', false, 3), ('D', '1104', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC86';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Basic health unit: monthly attendance (illustrative)
Month: General / Dental / Eye
January: 320 / 162 / 42
February: 188 / 70 / 175
March: 210 / 133 / 98
April: 230 / 118 / 75
May: 471 / 63 / 57
June: 268 / 137 / 68

What was the difference in total attendance between the busiest and the quietest month?', null, '591 - 423 = 168.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC87', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '168', true, 1), ('B', '153', false, 2), ('C', '198', false, 3), ('D', '183', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC87';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Basic health unit: monthly attendance (illustrative)
Month: General / Dental / Eye
January: 320 / 162 / 42
February: 188 / 70 / 175
March: 210 / 133 / 98
April: 230 / 118 / 75
May: 471 / 63 / 57
June: 268 / 137 / 68

By what percentage did the total attendance change from April (lowest) to May (highest)? (to one decimal place)', null, '(591 - 423) / 423 x 100 = 39.7%.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC88', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '39.7', true, 1), ('B', '43.7', false, 2), ('C', '36.4', false, 3), ('D', '28.4', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC88';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Basic health unit: monthly attendance (illustrative)
Month: General / Dental / Eye
January: 320 / 162 / 42
February: 188 / 70 / 175
March: 210 / 133 / 98
April: 230 / 118 / 75
May: 471 / 63 / 57
June: 268 / 137 / 68

What fraction of the six-month attendance (all departments) is the Dental department, as a percentage to one decimal place?', null, '683 / 2885 x 100 = 23.7%.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC89', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '58.5', false, 1), ('B', '21.2', false, 2), ('C', '23.7', true, 3), ('D', '26.7', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC89';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Basic health unit: monthly attendance (illustrative)
Month: General / Dental / Eye
January: 320 / 162 / 42
February: 188 / 70 / 175
March: 210 / 133 / 98
April: 230 / 118 / 75
May: 471 / 63 / 57
June: 268 / 137 / 68

What was the total attendance in April across all departments?', null, 'Add the three departments: 423.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC90', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '413', false, 1), ('B', '423', true, 2), ('C', '448', false, 3), ('D', '433', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC90';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Health centre: monthly attendance (illustrative)
Month: General / Paediatrics / Antenatal
January: 253 / 121 / 100
February: 202 / 158 / 186
March: 333 / 145 / 101
April: 234 / 63 / 116
May: 183 / 179 / 152
June: 193 / 155 / 170

By what percentage did the total attendance change from April (lowest) to March (highest)? (to one decimal place)', null, '(579 - 413) / 413 x 100 = 40.2%.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC91', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '44.2', false, 1), ('B', '28.7', false, 2), ('C', '36.9', false, 3), ('D', '40.2', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NC91';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Health centre: monthly attendance (illustrative)
Month: General / Paediatrics / Antenatal
January: 253 / 121 / 100
February: 202 / 158 / 186
March: 333 / 145 / 101
April: 234 / 63 / 116
May: 183 / 179 / 152
June: 193 / 155 / 170

What fraction of the six-month attendance (all departments) is the Paediatrics department, as a percentage to one decimal place?', null, '821 / 3044 x 100 = 27.0%.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC92', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '24.5', false, 1), ('B', '27', true, 2), ('C', '45.9', false, 3), ('D', '30', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC92';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Health centre: monthly attendance (illustrative)
Month: General / Paediatrics / Antenatal
January: 253 / 121 / 100
February: 202 / 158 / 186
March: 333 / 145 / 101
April: 234 / 63 / 116
May: 183 / 179 / 152
June: 193 / 155 / 170

What was the total attendance in April across all departments?', null, 'Add the three departments: 413.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC93', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '413', true, 1), ('B', '423', false, 2), ('C', '403', false, 3), ('D', '438', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC93';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Health centre: monthly attendance (illustrative)
Month: General / Paediatrics / Antenatal
January: 253 / 121 / 100
February: 202 / 158 / 186
March: 333 / 145 / 101
April: 234 / 63 / 116
May: 183 / 179 / 152
June: 193 / 155 / 170

Which month had the highest total attendance?', null, 'The highest total is 579 in March.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC94', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'January', false, 1), ('B', 'March', true, 2), ('C', 'February', false, 3), ('D', 'April', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC94';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Health centre: monthly attendance (illustrative)
Month: General / Paediatrics / Antenatal
January: 253 / 121 / 100
February: 202 / 158 / 186
March: 333 / 145 / 101
April: 234 / 63 / 116
May: 183 / 179 / 152
June: 193 / 155 / 170

What was the average monthly attendance in the Paediatrics department?', null, '821 / 6 = 136.8.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC95', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '136.8', true, 1), ('B', '140.3', false, 2), ('C', '132.3', false, 3), ('D', '145.8', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC95';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Referral hospital OPD: monthly attendance (illustrative)
Month: General / Dental / Eye
January: 269 / 49 / 190
February: 347 / 138 / 185
March: 488 / 134 / 182
April: 332 / 134 / 99
May: 207 / 85 / 48
June: 397 / 66 / 135

What was the total attendance in April across all departments?', null, 'Add the three departments: 565.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC96', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '590', false, 1), ('B', '575', false, 2), ('C', '555', false, 3), ('D', '565', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NC96';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Referral hospital OPD: monthly attendance (illustrative)
Month: General / Dental / Eye
January: 269 / 49 / 190
February: 347 / 138 / 185
March: 488 / 134 / 182
April: 332 / 134 / 99
May: 207 / 85 / 48
June: 397 / 66 / 135

Which month had the highest total attendance?', null, 'The highest total is 804 in March.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC97', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'January', false, 1), ('B', 'February', false, 2), ('C', 'April', false, 3), ('D', 'March', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NC97';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Referral hospital OPD: monthly attendance (illustrative)
Month: General / Dental / Eye
January: 269 / 49 / 190
February: 347 / 138 / 185
March: 488 / 134 / 182
April: 332 / 134 / 99
May: 207 / 85 / 48
June: 397 / 66 / 135

What was the average monthly attendance in the Dental department?', null, '606 / 6 = 101.0.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC98', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '101', true, 1), ('B', '110', false, 2), ('C', '96.5', false, 3), ('D', '104.5', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC98';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Referral hospital OPD: monthly attendance (illustrative)
Month: General / Dental / Eye
January: 269 / 49 / 190
February: 347 / 138 / 185
March: 488 / 134 / 182
April: 332 / 134 / 99
May: 207 / 85 / 48
June: 397 / 66 / 135

In June, what percentage of all attendance was in the Dental department? (to one decimal place)', null, '66 / 598 x 100 = 11.0%.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC99', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '11', true, 1), ('B', '13.1', false, 2), ('C', '9.3', false, 3), ('D', '16.6', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC99';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Referral hospital OPD: monthly attendance (illustrative)
Month: General / Dental / Eye
January: 269 / 49 / 190
February: 347 / 138 / 185
March: 488 / 134 / 182
April: 332 / 134 / 99
May: 207 / 85 / 48
June: 397 / 66 / 135

How many more patients attended the General department than the Dental department over the six months?', null, '2040 - 606 = 1434.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC100', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1474', false, 1), ('B', '1434', true, 2), ('C', '1394', false, 3), ('D', '1534', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC100';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Serial haemoglobin (g/dL) of a pregnant woman
Day 1: 8.1
Day 2: 8.9
Day 3: 9.7
Day 4: 10.3
Day 5: 11.0

What was the mean of the five values?', null, 'Sum 48.0 / 5 = 9.6.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC101', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '10.3', false, 1), ('B', '9.83', false, 2), ('C', '9.25', false, 3), ('D', '9.6', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NC101';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Serial haemoglobin (g/dL) of a pregnant woman
Day 1: 8.1
Day 2: 8.9
Day 3: 9.7
Day 4: 10.3
Day 5: 11.0

On which day was the value highest?', null, 'The highest value is 11.0 on Day 5.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC102', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Day 5', true, 1), ('B', 'Day 2', false, 2), ('C', 'Day 3', false, 3), ('D', 'Day 1', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC102';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Serial haemoglobin (g/dL) of a pregnant woman
Day 1: 8.1
Day 2: 8.9
Day 3: 9.7
Day 4: 10.3
Day 5: 11.0

What was the difference between the highest and lowest values?', null, '11.0 - 8.1 = 2.9.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC103', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2.9', true, 1), ('B', '3.13', false, 2), ('C', '3.37', false, 3), ('D', '2.67', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC103';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Serial haemoglobin (g/dL) of a pregnant woman
Day 1: 8.1
Day 2: 8.9
Day 3: 9.7
Day 4: 10.3
Day 5: 11.0

How many of the five values were above 9.7?', null, 'Values above 9.7: 2.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC104', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '3', false, 1), ('B', '2', true, 2), ('C', '0', false, 3), ('D', '1', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC104';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Serial haemoglobin (g/dL) of a pregnant woman
Day 1: 8.1
Day 2: 8.9
Day 3: 9.7
Day 4: 10.3
Day 5: 11.0

What was the percentage change from Day 1 to Day 5 (to one decimal place; minus sign means a fall)?', null, '(11.0 - 8.1) / 8.1 x 100 = 35.8%.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC105', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '32.7', false, 1), ('B', '35.8', true, 2), ('C', '26.4', false, 3), ('D', '38.1', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC105';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Serial random blood glucose (mg/dL) of a diabetic patient on treatment
Day 1: 306
Day 2: 274
Day 3: 228
Day 4: 212
Day 5: 178

What was the difference between the highest and lowest values?', null, '306 - 178 = 128.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC106', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '128', true, 1), ('B', '148', false, 2), ('C', '138', false, 3), ('D', '118', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC106';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Serial random blood glucose (mg/dL) of a diabetic patient on treatment
Day 1: 306
Day 2: 274
Day 3: 228
Day 4: 212
Day 5: 178

How many of the five values were above 228?', null, 'Values above 228: 2.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC107', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2', true, 1), ('B', '3', false, 2), ('C', '1', false, 3), ('D', '0', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC107';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Serial random blood glucose (mg/dL) of a diabetic patient on treatment
Day 1: 306
Day 2: 274
Day 3: 228
Day 4: 212
Day 5: 178

What was the percentage change from Day 1 to Day 5 (to one decimal place; minus sign means a fall)?', null, '(178 - 306) / 306 x 100 = -41.8%.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC108', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '-71.9', false, 1), ('B', '-39.5', false, 2), ('C', '-44.9', false, 3), ('D', '-41.8', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NC108';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Serial random blood glucose (mg/dL) of a diabetic patient on treatment
Day 1: 306
Day 2: 274
Day 3: 228
Day 4: 212
Day 5: 178

Between which two consecutive days was the biggest change (up or down)?', null, 'Compare the four day-to-day differences.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC109', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Day 3 and Day 4', false, 1), ('B', 'Day 2 and Day 3', true, 2), ('C', 'Day 1 and Day 2', false, 3), ('D', 'Day 4 and Day 5', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC109';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Serial random blood glucose (mg/dL) of a diabetic patient on treatment
Day 1: 306
Day 2: 274
Day 3: 228
Day 4: 212
Day 5: 178

Which statement about the overall trend from Day 1 to Day 5 is correct?', null, 'Day 1 = 306, Day 5 = 178.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC110', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Stayed exactly the same', false, 1), ('B', 'Rose', false, 2), ('C', 'Fell', true, 3), ('D', 'Cannot be told from the data', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC110';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Serial platelet count (x1000 per microlitre) of a patient with dengue fever
Day 1: 120
Day 2: 91
Day 3: 64
Day 4: 77
Day 5: 102

What was the percentage change from Day 1 to Day 5 (to one decimal place; minus sign means a fall)?', null, '(102 - 120) / 120 x 100 = -15.0%.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC111', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '-12.7', false, 1), ('B', '-17.6', false, 2), ('C', '-15', true, 3), ('D', '-18.1', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC111';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Serial platelet count (x1000 per microlitre) of a patient with dengue fever
Day 1: 120
Day 2: 91
Day 3: 64
Day 4: 77
Day 5: 102

Between which two consecutive days was the biggest change (up or down)?', null, 'Compare the four day-to-day differences.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC112', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Day 4 and Day 5', false, 1), ('B', 'Day 3 and Day 4', false, 2), ('C', 'Day 1 and Day 2', true, 3), ('D', 'Day 2 and Day 3', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC112';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Serial platelet count (x1000 per microlitre) of a patient with dengue fever
Day 1: 120
Day 2: 91
Day 3: 64
Day 4: 77
Day 5: 102

Which statement about the overall trend from Day 1 to Day 5 is correct?', null, 'Day 1 = 120, Day 5 = 102.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC113', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Fell', true, 1), ('B', 'Rose', false, 2), ('C', 'Stayed exactly the same', false, 3), ('D', 'Cannot be told from the data', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC113';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Serial platelet count (x1000 per microlitre) of a patient with dengue fever
Day 1: 120
Day 2: 91
Day 3: 64
Day 4: 77
Day 5: 102

What was the mean of the values on Day 3, Day 4 and Day 5?', null, '(64 + 77 + 102) / 3 = 81.0.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC114', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '72.67', false, 1), ('B', '81', true, 2), ('C', '91.7', false, 3), ('D', '93.5', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC114';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Serial platelet count (x1000 per microlitre) of a patient with dengue fever
Day 1: 120
Day 2: 91
Day 3: 64
Day 4: 77
Day 5: 102

What was the mean of the five values?', null, 'Sum 454 / 5 = 90.8.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC115', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '115.8', false, 1), ('B', '90.8', true, 2), ('C', '78.3', false, 3), ('D', '99.13', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC115';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Serial serum creatinine (mg/dL) of a patient with kidney injury
Day 1: 2.7
Day 2: 2.4
Day 3: 2.1
Day 4: 1.7
Day 5: 1.4

Which statement about the overall trend from Day 1 to Day 5 is correct?', null, 'Day 1 = 2.7, Day 5 = 1.4.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC116', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Cannot be told from the data', false, 1), ('B', 'Fell', true, 2), ('C', 'Stayed exactly the same', false, 3), ('D', 'Rose', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC116';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Serial serum creatinine (mg/dL) of a patient with kidney injury
Day 1: 2.7
Day 2: 2.4
Day 3: 2.1
Day 4: 1.7
Day 5: 1.4

What was the mean of the values on Day 3, Day 4 and Day 5?', null, '(2.1 + 1.7 + 1.4) / 3 = 1.7.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC117', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1.7', true, 1), ('B', '1.88', false, 2), ('C', '2.4', false, 3), ('D', '1.58', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC117';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Serial serum creatinine (mg/dL) of a patient with kidney injury
Day 1: 2.7
Day 2: 2.4
Day 3: 2.1
Day 4: 1.7
Day 5: 1.4

What was the mean of the five values?', null, 'Sum 10.3 / 5 = 2.1.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC118', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1.93', false, 1), ('B', '2.45', false, 2), ('C', '2.1', true, 3), ('D', '2.22', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC118';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Serial serum creatinine (mg/dL) of a patient with kidney injury
Day 1: 2.7
Day 2: 2.4
Day 3: 2.1
Day 4: 1.7
Day 5: 1.4

On which day was the value highest?', null, 'The highest value is 2.7 on Day 1.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC119', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Day 3', false, 1), ('B', 'Day 4', false, 2), ('C', 'Day 2', false, 3), ('D', 'Day 1', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NC119';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Serial serum creatinine (mg/dL) of a patient with kidney injury
Day 1: 2.7
Day 2: 2.4
Day 3: 2.1
Day 4: 1.7
Day 5: 1.4

What was the difference between the highest and lowest values?', null, '2.7 - 1.4 = 1.3.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC120', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1.42', false, 1), ('B', '1.18', false, 2), ('C', '1.53', false, 3), ('D', '1.3', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NC120';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Serial white cell count (x1000 per microlitre) of a patient with appendicitis
Day 1: 17.1
Day 2: 15.1
Day 3: 12.5
Day 4: 10.8
Day 5: 9.2

What was the mean of the five values?', null, 'Sum 64.7 / 5 = 12.9.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC121', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '13.5', false, 1), ('B', '12.9', true, 2), ('C', '12', false, 3), ('D', '14.7', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC121';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Serial white cell count (x1000 per microlitre) of a patient with appendicitis
Day 1: 17.1
Day 2: 15.1
Day 3: 12.5
Day 4: 10.8
Day 5: 9.2

On which day was the value highest?', null, 'The highest value is 17.1 on Day 1.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC122', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Day 1', true, 1), ('B', 'Day 2', false, 2), ('C', 'Day 4', false, 3), ('D', 'Day 3', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC122';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Serial white cell count (x1000 per microlitre) of a patient with appendicitis
Day 1: 17.1
Day 2: 15.1
Day 3: 12.5
Day 4: 10.8
Day 5: 9.2

What was the difference between the highest and lowest values?', null, '17.1 - 9.2 = 7.9.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC123', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '9.1', false, 1), ('B', '7.3', false, 2), ('C', '8.5', false, 3), ('D', '7.9', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NC123';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Serial white cell count (x1000 per microlitre) of a patient with appendicitis
Day 1: 17.1
Day 2: 15.1
Day 3: 12.5
Day 4: 10.8
Day 5: 9.2

How many of the five values were above 12.5?', null, 'Values above 12.5: 2.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC124', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '3', false, 1), ('B', '0', false, 2), ('C', '1', false, 3), ('D', '2', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NC124';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Serial white cell count (x1000 per microlitre) of a patient with appendicitis
Day 1: 17.1
Day 2: 15.1
Day 3: 12.5
Day 4: 10.8
Day 5: 9.2

What was the percentage change from Day 1 to Day 5 (to one decimal place; minus sign means a fall)?', null, '(9.2 - 17.1) / 17.1 x 100 = -46.2%.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC125', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '-43.9', false, 1), ('B', '-46.2', true, 2), ('C', '-49.3', false, 3), ('D', '-85.9', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC125';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative weekly cases of diarrhoeal disease in a village of 5000 people
Week 1: 9
Week 2: 13
Week 3: 10
Week 4: 12
Week 5: 8
Week 6: 6

How many cases were reported in total in the six weeks?', null, 'Sum = 58.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC126', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '62', false, 1), ('B', '54', false, 2), ('C', '58', true, 3), ('D', '65', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC126';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative weekly cases of diarrhoeal disease in a village of 5000 people
Week 1: 9
Week 2: 13
Week 3: 10
Week 4: 12
Week 5: 8
Week 6: 6

What was the attack rate (total cases / population) as a percentage, to one decimal place?', null, '58 / 5000 x 100 = 1.2%.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC127', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2.3', false, 1), ('B', '1.2', true, 2), ('C', '0.6', false, 3), ('D', '12', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC127';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative weekly cases of diarrhoeal disease in a village of 5000 people
Week 1: 9
Week 2: 13
Week 3: 10
Week 4: 12
Week 5: 8
Week 6: 6

In which week did the number of cases peak?', null, 'Maximum 13 in Week 2.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC128', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Week 1', false, 1), ('B', 'Week 4', false, 2), ('C', 'Week 3', false, 3), ('D', 'Week 2', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NC128';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative weekly cases of diarrhoeal disease in a village of 5000 people
Week 1: 9
Week 2: 13
Week 3: 10
Week 4: 12
Week 5: 8
Week 6: 6

What was the mean number of cases per week?', null, '58 / 6 = 9.7.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC129', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '11.6', false, 1), ('B', '7.7', false, 2), ('C', '11.4', false, 3), ('D', '9.7', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NC129';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative weekly cases of diarrhoeal disease in a village of 5000 people
Week 1: 9
Week 2: 13
Week 3: 10
Week 4: 12
Week 5: 8
Week 6: 6

By what percentage did the cases change from Week 5 to Week 6? (to one decimal place; minus means a fall)', null, '(6 - 8) / 8 x 100.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC130', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '-33.3', false, 1), ('B', '-25', true, 2), ('C', '-29.2', false, 3), ('D', '-20', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC130';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative weekly cases of influenza-like illness in a village of 1200 people
Week 1: 22
Week 2: 8
Week 3: 17
Week 4: 2
Week 5: 34
Week 6: 9

In which week did the number of cases peak?', null, 'Maximum 34 in Week 5.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC131', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Week 1', false, 1), ('B', 'Week 2', false, 2), ('C', 'Week 5', true, 3), ('D', 'Week 3', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC131';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative weekly cases of influenza-like illness in a village of 1200 people
Week 1: 22
Week 2: 8
Week 3: 17
Week 4: 2
Week 5: 34
Week 6: 9

What was the mean number of cases per week?', null, '92 / 6 = 15.3.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC132', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '15.3', true, 1), ('B', '18.4', false, 2), ('C', '17', false, 3), ('D', '13.3', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC132';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative weekly cases of influenza-like illness in a village of 1200 people
Week 1: 22
Week 2: 8
Week 3: 17
Week 4: 2
Week 5: 34
Week 6: 9

By what percentage did the cases change from Week 1 to Week 2? (to one decimal place; minus means a fall)', null, '(8 - 22) / 22 x 100.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC133', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '-67.8', false, 1), ('B', '-58.6', false, 2), ('C', '-63.6', true, 3), ('D', '-175', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC133';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative weekly cases of influenza-like illness in a village of 1200 people
Week 1: 22
Week 2: 8
Week 3: 17
Week 4: 2
Week 5: 34
Week 6: 9

How many cumulative cases had been reported by the end of Week 4?', null, 'Sum of Weeks 1-4 = 49.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC134', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '55', false, 1), ('B', '46', false, 2), ('C', '52', false, 3), ('D', '49', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NC134';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative weekly cases of influenza-like illness in a village of 1200 people
Week 1: 22
Week 2: 8
Week 3: 17
Week 4: 2
Week 5: 34
Week 6: 9

What is the incidence per 1,000 population over the six weeks (to one decimal place)?', null, '92 / 1200 x 1000 = 76.7.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC135', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '7.7', false, 1), ('B', '74.7', false, 2), ('C', '76.7', true, 3), ('D', '79.7', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC135';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative weekly cases of dengue fever in a village of 2500 people
Week 1: 6
Week 2: 12
Week 3: 9
Week 4: 7
Week 5: 5
Week 6: 10

By what percentage did the cases change from Week 1 to Week 2? (to one decimal place; minus means a fall)', null, '(12 - 6) / 6 x 100.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC136', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '100', true, 1), ('B', '105', false, 2), ('C', '50', false, 3), ('D', '95.8', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC136';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative weekly cases of dengue fever in a village of 2500 people
Week 1: 6
Week 2: 12
Week 3: 9
Week 4: 7
Week 5: 5
Week 6: 10

How many cumulative cases had been reported by the end of Week 4?', null, 'Sum of Weeks 1-4 = 34.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC137', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '40', false, 1), ('B', '31', false, 2), ('C', '37', false, 3), ('D', '34', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NC137';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative weekly cases of dengue fever in a village of 2500 people
Week 1: 6
Week 2: 12
Week 3: 9
Week 4: 7
Week 5: 5
Week 6: 10

What is the incidence per 1,000 population over the six weeks (to one decimal place)?', null, '49 / 2500 x 1000 = 19.6.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC138', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2', false, 1), ('B', '17.6', false, 2), ('C', '19.6', true, 3), ('D', '22.6', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC138';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative weekly cases of dengue fever in a village of 2500 people
Week 1: 6
Week 2: 12
Week 3: 9
Week 4: 7
Week 5: 5
Week 6: 10

What fraction of all the cases occurred in the last three weeks, as a percentage to one decimal place?', null, '22 / 49 x 100 = 44.9%.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC139', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '44.9', true, 1), ('B', '48.9', false, 2), ('C', '55.1', false, 3), ('D', '41.9', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC139';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative weekly cases of dengue fever in a village of 2500 people
Week 1: 6
Week 2: 12
Week 3: 9
Week 4: 7
Week 5: 5
Week 6: 10

How many cases were reported in total in the six weeks?', null, 'Sum = 49.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC140', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '45', false, 1), ('B', '53', false, 2), ('C', '49', true, 3), ('D', '56', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC140';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative weekly cases of scabies in a village of 5000 people
Week 1: 17
Week 2: 10
Week 3: 6
Week 4: 12
Week 5: 7
Week 6: 2

What is the incidence per 1,000 population over the six weeks (to one decimal place)?', null, '54 / 5000 x 1000 = 10.8.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC141', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '8.8', false, 1), ('B', '13.8', false, 2), ('C', '1.1', false, 3), ('D', '10.8', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NC141';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative weekly cases of scabies in a village of 5000 people
Week 1: 17
Week 2: 10
Week 3: 6
Week 4: 12
Week 5: 7
Week 6: 2

What fraction of all the cases occurred in the last three weeks, as a percentage to one decimal place?', null, '21 / 54 x 100 = 38.9%.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC142', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '38.9', true, 1), ('B', '35.9', false, 2), ('C', '61.1', false, 3), ('D', '42.9', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC142';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative weekly cases of scabies in a village of 5000 people
Week 1: 17
Week 2: 10
Week 3: 6
Week 4: 12
Week 5: 7
Week 6: 2

How many cases were reported in total in the six weeks?', null, 'Sum = 54.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC143', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '58', false, 1), ('B', '61', false, 2), ('C', '54', true, 3), ('D', '50', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC143';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative weekly cases of scabies in a village of 5000 people
Week 1: 17
Week 2: 10
Week 3: 6
Week 4: 12
Week 5: 7
Week 6: 2

What was the attack rate (total cases / population) as a percentage, to one decimal place?', null, '54 / 5000 x 100 = 1.1%.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC144', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2.2', false, 1), ('B', '11', false, 2), ('C', '0.5', false, 3), ('D', '1.1', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NC144';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative weekly cases of scabies in a village of 5000 people
Week 1: 17
Week 2: 10
Week 3: 6
Week 4: 12
Week 5: 7
Week 6: 2

In which week did the number of cases peak?', null, 'Maximum 17 in Week 1.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC145', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Week 4', false, 1), ('B', 'Week 1', true, 2), ('C', 'Week 3', false, 3), ('D', 'Week 2', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC145';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative weekly cases of hepatitis A in a village of 2000 people
Week 1: 5
Week 2: 18
Week 3: 12
Week 4: 27
Week 5: 14
Week 6: 37

How many cases were reported in total in the six weeks?', null, 'Sum = 113.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC146', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '117', false, 1), ('B', '109', false, 2), ('C', '113', true, 3), ('D', '120', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC146';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative weekly cases of hepatitis A in a village of 2000 people
Week 1: 5
Week 2: 18
Week 3: 12
Week 4: 27
Week 5: 14
Week 6: 37

What was the attack rate (total cases / population) as a percentage, to one decimal place?', null, '113 / 2000 x 100 = 5.7%.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC147', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '57', false, 1), ('B', '5.1', false, 2), ('C', '5.7', true, 3), ('D', '6.8', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC147';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative weekly cases of hepatitis A in a village of 2000 people
Week 1: 5
Week 2: 18
Week 3: 12
Week 4: 27
Week 5: 14
Week 6: 37

In which week did the number of cases peak?', null, 'Maximum 37 in Week 6.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC148', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Week 3', false, 1), ('B', 'Week 2', false, 2), ('C', 'Week 6', true, 3), ('D', 'Week 1', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC148';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative weekly cases of hepatitis A in a village of 2000 people
Week 1: 5
Week 2: 18
Week 3: 12
Week 4: 27
Week 5: 14
Week 6: 37

What was the mean number of cases per week?', null, '113 / 6 = 18.8.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC149', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '22.6', false, 1), ('B', '20.5', false, 2), ('C', '18.8', true, 3), ('D', '16.8', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC149';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Illustrative weekly cases of hepatitis A in a village of 2000 people
Week 1: 5
Week 2: 18
Week 3: 12
Week 4: 27
Week 5: 14
Week 6: 37

By what percentage did the cases change from Week 3 to Week 4? (to one decimal place; minus means a fall)', null, '(27 - 12) / 12 x 100.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC150', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '130', false, 1), ('B', '55.6', false, 2), ('C', '120.8', false, 3), ('D', '125', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NC150';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Pie chart: causes of admission in a medical ward, total 800 (percentages)
Pneumonia 10%, Gastroenteritis 15%, Hypertension 25%, Diabetes 30%, Others 20%

How many were in the category ''Pneumonia''?', null, '10% of 800 = 80.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC151', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '64', false, 1), ('B', '80', true, 2), ('C', '96', false, 3), ('D', '88', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC151';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Pie chart: causes of admission in a medical ward, total 800 (percentages)
Pneumonia 10%, Gastroenteritis 15%, Hypertension 25%, Diabetes 30%, Others 20%

How many more were in ''Diabetes'' than in ''Pneumonia''?', null, '(30 - 10)% of 800.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC152', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '144', false, 1), ('B', '160', true, 2), ('C', '176', false, 3), ('D', '168', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC152';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Pie chart: causes of admission in a medical ward, total 800 (percentages)
Pneumonia 10%, Gastroenteritis 15%, Hypertension 25%, Diabetes 30%, Others 20%

What percentage is ''Pneumonia'' and ''Hypertension'' combined?', null, '10 + 25 = 35%.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC153', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '40', false, 1), ('B', '45', false, 2), ('C', '35', true, 3), ('D', '30', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC153';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Pie chart: causes of admission in a medical ward, total 800 (percentages)
Pneumonia 10%, Gastroenteritis 15%, Hypertension 25%, Diabetes 30%, Others 20%

If ''Gastroenteritis'' had 120 cases, what was the total?', null, '120 / 15% = 800.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC154', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '800', true, 1), ('B', '700', false, 2), ('C', '1600', false, 3), ('D', '900', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC154';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Pie chart: causes of admission in a medical ward, total 800 (percentages)
Pneumonia 10%, Gastroenteritis 15%, Hypertension 25%, Diabetes 30%, Others 20%

The angle of the sector for ''Hypertension'' on the pie chart is (degrees)', null, '25% of 360 = 90 degrees.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC155', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '90', true, 1), ('B', '72', false, 2), ('C', '108', false, 3), ('D', '75', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC155';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Pie chart: reasons for visiting the antenatal clinic, total 800 (percentages)
Routine check-up 30%, Anaemia 15%, Raised BP 25%, Bleeding 20%, Others 10%

What percentage is ''Routine check-up'' and ''Raised BP'' combined?', null, '30 + 25 = 55%.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC156', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '55', true, 1), ('B', '50', false, 2), ('C', '65', false, 3), ('D', '60', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC156';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Pie chart: reasons for visiting the antenatal clinic, total 800 (percentages)
Routine check-up 30%, Anaemia 15%, Raised BP 25%, Bleeding 20%, Others 10%

If ''Anaemia'' had 120 cases, what was the total?', null, '120 / 15% = 800.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC157', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1600', false, 1), ('B', '700', false, 2), ('C', '800', true, 3), ('D', '900', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC157';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Pie chart: reasons for visiting the antenatal clinic, total 800 (percentages)
Routine check-up 30%, Anaemia 15%, Raised BP 25%, Bleeding 20%, Others 10%

The angle of the sector for ''Raised BP'' on the pie chart is (degrees)', null, '25% of 360 = 90 degrees.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC158', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '108', false, 1), ('B', '75', false, 2), ('C', '90', true, 3), ('D', '72', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC158';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Pie chart: reasons for visiting the antenatal clinic, total 800 (percentages)
Routine check-up 30%, Anaemia 15%, Raised BP 25%, Bleeding 20%, Others 10%

Which category is the largest?', null, 'Routine check-up has 30%.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC159', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Routine check-up', true, 1), ('B', 'Anaemia', false, 2), ('C', 'Bleeding', false, 3), ('D', 'Raised BP', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC159';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Pie chart: reasons for visiting the antenatal clinic, total 800 (percentages)
Routine check-up 30%, Anaemia 15%, Raised BP 25%, Bleeding 20%, Others 10%

What is the ratio of ''Routine check-up'' to ''Bleeding'' in simplest form?', null, '30 : 20 reduced.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC160', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '35:20', false, 1), ('B', '30:25', false, 2), ('C', '3:2', true, 3), ('D', '2:3', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC160';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Pie chart: types of injuries seen in the emergency room, total 400 (percentages)
Falls 25%, Road accidents 30%, Burns 20%, Cuts 10%, Others 15%

The angle of the sector for ''Burns'' on the pie chart is (degrees)', null, '20% of 360 = 72 degrees.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC161', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '72', true, 1), ('B', '90', false, 2), ('C', '60', false, 3), ('D', '54', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC161';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Pie chart: types of injuries seen in the emergency room, total 400 (percentages)
Falls 25%, Road accidents 30%, Burns 20%, Cuts 10%, Others 15%

Which category is the largest?', null, 'Road accidents has 30%.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC162', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Falls', false, 1), ('B', 'Cuts', false, 2), ('C', 'Road accidents', true, 3), ('D', 'Burns', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC162';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Pie chart: types of injuries seen in the emergency room, total 400 (percentages)
Falls 25%, Road accidents 30%, Burns 20%, Cuts 10%, Others 15%

What is the ratio of ''Falls'' to ''Cuts'' in simplest form?', null, '25 : 10 reduced.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC163', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '25:15', false, 1), ('B', '30:10', false, 2), ('C', '2:5', false, 3), ('D', '5:2', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NC163';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Pie chart: types of injuries seen in the emergency room, total 400 (percentages)
Falls 25%, Road accidents 30%, Burns 20%, Cuts 10%, Others 15%

If the total increases to 600 and the share of ''Burns'' stays the same, how many will be in ''Burns''?', null, '20% of 600 = 120.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC164', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '140', false, 1), ('B', '112', false, 2), ('C', '128', false, 3), ('D', '120', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NC164';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Pie chart: types of injuries seen in the emergency room, total 400 (percentages)
Falls 25%, Road accidents 30%, Burns 20%, Cuts 10%, Others 15%

How many were in the category ''Falls''?', null, '25% of 400 = 100.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC165', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '92', false, 1), ('B', '100', true, 2), ('C', '108', false, 3), ('D', '104', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC165';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Pie chart: causes of referral from health centres, total 600 (percentages)
Obstetric 15%, Surgical 25%, Medical 30%, Paediatric 10%, Others 20%

What is the ratio of ''Obstetric'' to ''Paediatric'' in simplest form?', null, '15 : 10 reduced.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC166', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '15:15', false, 1), ('B', '3:2', true, 2), ('C', '2:3', false, 3), ('D', '20:10', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC166';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Pie chart: causes of referral from health centres, total 600 (percentages)
Obstetric 15%, Surgical 25%, Medical 30%, Paediatric 10%, Others 20%

If the total increases to 800 and the share of ''Medical'' stays the same, how many will be in ''Medical''?', null, '30% of 800 = 240.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC167', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '260', false, 1), ('B', '240', true, 2), ('C', '248', false, 3), ('D', '232', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC167';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Pie chart: causes of referral from health centres, total 600 (percentages)
Obstetric 15%, Surgical 25%, Medical 30%, Paediatric 10%, Others 20%

How many were in the category ''Obstetric''?', null, '15% of 600 = 90.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC168', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '102', false, 1), ('B', '96', false, 2), ('C', '90', true, 3), ('D', '78', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC168';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Pie chart: causes of referral from health centres, total 600 (percentages)
Obstetric 15%, Surgical 25%, Medical 30%, Paediatric 10%, Others 20%

How many more were in ''Medical'' than in ''Paediatric''?', null, '(30 - 10)% of 600.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC169', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '132', false, 1), ('B', '126', false, 2), ('C', '120', true, 3), ('D', '108', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC169';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Pie chart: causes of referral from health centres, total 600 (percentages)
Obstetric 15%, Surgical 25%, Medical 30%, Paediatric 10%, Others 20%

What percentage is ''Obstetric'' and ''Medical'' combined?', null, '15 + 30 = 45%.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC170', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '55', false, 1), ('B', '40', false, 2), ('C', '45', true, 3), ('D', '50', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC170';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Pie chart: sources of income of a hospital fund, total 1200 (percentages)
Government 35%, Donor 10%, Services 30%, Donations 20%, Others 5%

How many were in the category ''Government''?', null, '35% of 1200 = 420.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC171', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '444', false, 1), ('B', '420', true, 2), ('C', '432', false, 3), ('D', '396', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC171';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Pie chart: sources of income of a hospital fund, total 1200 (percentages)
Government 35%, Donor 10%, Services 30%, Donations 20%, Others 5%

How many more were in ''Government'' than in ''Others''?', null, '(35 - 5)% of 1200.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC172', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '372', false, 1), ('B', '336', false, 2), ('C', '384', false, 3), ('D', '360', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NC172';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Pie chart: sources of income of a hospital fund, total 1200 (percentages)
Government 35%, Donor 10%, Services 30%, Donations 20%, Others 5%

What percentage is ''Government'' and ''Services'' combined?', null, '35 + 30 = 65%.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC173', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '75', false, 1), ('B', '65', true, 2), ('C', '70', false, 3), ('D', '60', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC173';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Pie chart: sources of income of a hospital fund, total 1200 (percentages)
Government 35%, Donor 10%, Services 30%, Donations 20%, Others 5%

If ''Donor'' had 120 cases, what was the total?', null, '120 / 10% = 1200.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC174', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2400', false, 1), ('B', '1300', false, 2), ('C', '1200', true, 3), ('D', '1100', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC174';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Pie chart: sources of income of a hospital fund, total 1200 (percentages)
Government 35%, Donor 10%, Services 30%, Donations 20%, Others 5%

The angle of the sector for ''Services'' on the pie chart is (degrees)', null, '30% of 360 = 108 degrees.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC175', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '90', false, 1), ('B', '108', true, 2), ('C', '126', false, 3), ('D', '120', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC175';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hospital P: nurses on duty per shift (illustrative)
Unit: Morning / Evening / Night; patients admitted
Medical ward: 9 / 4 / 4; patients 28
Surgical ward: 4 / 3 / 5; patients 34
Emergency: 6 / 8 / 9; patients 39
Maternity: 5 / 8 / 8; patients 33

How many nurses are on duty in the Morning shift in total?', null, 'Add the Morning column: 24.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC176', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '22', false, 1), ('B', '26', false, 2), ('C', '24', true, 3), ('D', '28', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC176';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hospital P: nurses on duty per shift (illustrative)
Unit: Morning / Evening / Night; patients admitted
Medical ward: 9 / 4 / 4; patients 28
Surgical ward: 4 / 3 / 5; patients 34
Emergency: 6 / 8 / 9; patients 39
Maternity: 5 / 8 / 8; patients 33

What is the nurse-to-patient ratio in the Morning shift of the Medical ward (nurses : patients, simplest form)?', null, '9 : 28 reduced to lowest terms.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC177', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '28:9', false, 1), ('B', '9:28', true, 2), ('C', '10:28', false, 3), ('D', '9:31', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC177';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hospital P: nurses on duty per shift (illustrative)
Unit: Morning / Evening / Night; patients admitted
Medical ward: 9 / 4 / 4; patients 28
Surgical ward: 4 / 3 / 5; patients 34
Emergency: 6 / 8 / 9; patients 39
Maternity: 5 / 8 / 8; patients 33

Which shift has the fewest nurses in total?', null, 'Shift totals are [24, 23, 26].', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC178', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Evening', true, 1), ('B', 'All three shifts have the same total', false, 2), ('C', 'Morning', false, 3), ('D', 'Night', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC178';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hospital P: nurses on duty per shift (illustrative)
Unit: Morning / Evening / Night; patients admitted
Medical ward: 9 / 4 / 4; patients 28
Surgical ward: 4 / 3 / 5; patients 34
Emergency: 6 / 8 / 9; patients 39
Maternity: 5 / 8 / 8; patients 33

What percentage of all nurse-shifts in the table fall in the Night shift? (to one decimal place)', null, '26 / 73 x 100 = 35.6%.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC179', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '35.6', true, 1), ('B', '32.9', false, 2), ('C', '33.6', false, 3), ('D', '38.6', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC179';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hospital P: nurses on duty per shift (illustrative)
Unit: Morning / Evening / Night; patients admitted
Medical ward: 9 / 4 / 4; patients 28
Surgical ward: 4 / 3 / 5; patients 34
Emergency: 6 / 8 / 9; patients 39
Maternity: 5 / 8 / 8; patients 33

What is the average number of nurses per shift in the Surgical ward? (to one decimal place)', null, '12 / 3 = 4.0.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC180', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '4.7', false, 1), ('B', '3', false, 2), ('C', '3.4', false, 3), ('D', '4', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NC180';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hospital Q: nurses on duty per shift (illustrative)
Unit: Morning / Evening / Night; patients admitted
Medical ward: 4 / 3 / 3; patients 23
Surgical ward: 4 / 4 / 5; patients 30
Emergency: 6 / 5 / 4; patients 19
Maternity: 3 / 3 / 6; patients 31

Which shift has the fewest nurses in total?', null, 'Shift totals are [17, 15, 18].', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC181', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Evening', true, 1), ('B', 'All three shifts have the same total', false, 2), ('C', 'Morning', false, 3), ('D', 'Night', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC181';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hospital Q: nurses on duty per shift (illustrative)
Unit: Morning / Evening / Night; patients admitted
Medical ward: 4 / 3 / 3; patients 23
Surgical ward: 4 / 4 / 5; patients 30
Emergency: 6 / 5 / 4; patients 19
Maternity: 3 / 3 / 6; patients 31

What percentage of all nurse-shifts in the table fall in the Night shift? (to one decimal place)', null, '18 / 50 x 100 = 36.0%.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC182', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '36', true, 1), ('B', '34', false, 2), ('C', '33.3', false, 3), ('D', '39', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC182';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hospital Q: nurses on duty per shift (illustrative)
Unit: Morning / Evening / Night; patients admitted
Medical ward: 4 / 3 / 3; patients 23
Surgical ward: 4 / 4 / 5; patients 30
Emergency: 6 / 5 / 4; patients 19
Maternity: 3 / 3 / 6; patients 31

What is the average number of nurses per shift in the Emergency? (to one decimal place)', null, '15 / 3 = 5.0.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC183', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '5', true, 1), ('B', '4.4', false, 2), ('C', '3.8', false, 3), ('D', '5.7', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC183';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hospital Q: nurses on duty per shift (illustrative)
Unit: Morning / Evening / Night; patients admitted
Medical ward: 4 / 3 / 3; patients 23
Surgical ward: 4 / 4 / 5; patients 30
Emergency: 6 / 5 / 4; patients 19
Maternity: 3 / 3 / 6; patients 31

Which unit has the largest number of patients per Night-shift nurse?', null, 'Compute patients / Night nurses for each unit: Medical ward 7.67, Surgical ward 6.00, Emergency 4.75, Maternity 5.17.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC184', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Surgical ward', false, 1), ('B', 'Emergency', false, 2), ('C', 'Maternity', false, 3), ('D', 'Medical ward', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NC184';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hospital Q: nurses on duty per shift (illustrative)
Unit: Morning / Evening / Night; patients admitted
Medical ward: 4 / 3 / 3; patients 23
Surgical ward: 4 / 4 / 5; patients 30
Emergency: 6 / 5 / 4; patients 19
Maternity: 3 / 3 / 6; patients 31

How many more nurses work in the Morning than in the Night shift in the whole hospital?', null, '17 - 18 = -1.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC185', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '6', false, 1), ('B', '1', false, 2), ('C', '4', false, 3), ('D', '-1', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NC185';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hospital R: nurses on duty per shift (illustrative)
Unit: Morning / Evening / Night; patients admitted
Medical ward: 7 / 4 / 7; patients 22
Surgical ward: 8 / 9 / 5; patients 35
Emergency: 6 / 9 / 6; patients 21
Maternity: 7 / 4 / 7; patients 30

What is the average number of nurses per shift in the Maternity? (to one decimal place)', null, '18 / 3 = 6.0.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC186', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '6', true, 1), ('B', '6.7', false, 2), ('C', '5.4', false, 3), ('D', '4.5', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC186';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hospital R: nurses on duty per shift (illustrative)
Unit: Morning / Evening / Night; patients admitted
Medical ward: 7 / 4 / 7; patients 22
Surgical ward: 8 / 9 / 5; patients 35
Emergency: 6 / 9 / 6; patients 21
Maternity: 7 / 4 / 7; patients 30

Which unit has the largest number of patients per Night-shift nurse?', null, 'Compute patients / Night nurses for each unit: Medical ward 3.14, Surgical ward 7.00, Emergency 3.50, Maternity 4.29.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC187', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Maternity', false, 1), ('B', 'Emergency', false, 2), ('C', 'Surgical ward', true, 3), ('D', 'Medical ward', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC187';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hospital R: nurses on duty per shift (illustrative)
Unit: Morning / Evening / Night; patients admitted
Medical ward: 7 / 4 / 7; patients 22
Surgical ward: 8 / 9 / 5; patients 35
Emergency: 6 / 9 / 6; patients 21
Maternity: 7 / 4 / 7; patients 30

How many more nurses work in the Morning than in the Night shift in the whole hospital?', null, '28 - 25 = 3.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC188', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '8', false, 1), ('B', '-3', false, 2), ('C', '6', false, 3), ('D', '3', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NC188';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hospital R: nurses on duty per shift (illustrative)
Unit: Morning / Evening / Night; patients admitted
Medical ward: 7 / 4 / 7; patients 22
Surgical ward: 8 / 9 / 5; patients 35
Emergency: 6 / 9 / 6; patients 21
Maternity: 7 / 4 / 7; patients 30

How many patients are there in the four units together?', null, 'Add the patient figures: 108.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC189', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '113', false, 1), ('B', '116', false, 2), ('C', '103', false, 3), ('D', '108', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NC189';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hospital R: nurses on duty per shift (illustrative)
Unit: Morning / Evening / Night; patients admitted
Medical ward: 7 / 4 / 7; patients 22
Surgical ward: 8 / 9 / 5; patients 35
Emergency: 6 / 9 / 6; patients 21
Maternity: 7 / 4 / 7; patients 30

How many nurses are on duty in the Morning shift in total?', null, 'Add the Morning column: 28.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC190', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '30', false, 1), ('B', '32', false, 2), ('C', '26', false, 3), ('D', '28', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NC190';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hospital S: nurses on duty per shift (illustrative)
Unit: Morning / Evening / Night; patients admitted
Medical ward: 6 / 9 / 6; patients 20
Surgical ward: 5 / 4 / 9; patients 26
Emergency: 7 / 8 / 7; patients 29
Maternity: 3 / 3 / 3; patients 31

How many more nurses work in the Morning than in the Night shift in the whole hospital?', null, '21 - 25 = -4.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC191', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '7', false, 1), ('B', '-4', true, 2), ('C', '9', false, 3), ('D', '4', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC191';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hospital S: nurses on duty per shift (illustrative)
Unit: Morning / Evening / Night; patients admitted
Medical ward: 6 / 9 / 6; patients 20
Surgical ward: 5 / 4 / 9; patients 26
Emergency: 7 / 8 / 7; patients 29
Maternity: 3 / 3 / 3; patients 31

How many patients are there in the four units together?', null, 'Add the patient figures: 106.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC192', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '106', true, 1), ('B', '114', false, 2), ('C', '101', false, 3), ('D', '111', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC192';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hospital S: nurses on duty per shift (illustrative)
Unit: Morning / Evening / Night; patients admitted
Medical ward: 6 / 9 / 6; patients 20
Surgical ward: 5 / 4 / 9; patients 26
Emergency: 7 / 8 / 7; patients 29
Maternity: 3 / 3 / 3; patients 31

How many nurses are on duty in the Morning shift in total?', null, 'Add the Morning column: 21.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC193', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '23', false, 1), ('B', '25', false, 2), ('C', '21', true, 3), ('D', '19', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC193';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hospital S: nurses on duty per shift (illustrative)
Unit: Morning / Evening / Night; patients admitted
Medical ward: 6 / 9 / 6; patients 20
Surgical ward: 5 / 4 / 9; patients 26
Emergency: 7 / 8 / 7; patients 29
Maternity: 3 / 3 / 3; patients 31

What is the nurse-to-patient ratio in the Morning shift of the Maternity (nurses : patients, simplest form)?', null, '3 : 31 reduced to lowest terms.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC194', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '31:3', false, 1), ('B', '3:31', true, 2), ('C', '4:31', false, 3), ('D', '3:34', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC194';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hospital S: nurses on duty per shift (illustrative)
Unit: Morning / Evening / Night; patients admitted
Medical ward: 6 / 9 / 6; patients 20
Surgical ward: 5 / 4 / 9; patients 26
Emergency: 7 / 8 / 7; patients 29
Maternity: 3 / 3 / 3; patients 31

Which shift has the fewest nurses in total?', null, 'Shift totals are [21, 24, 25].', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC195', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'All three shifts have the same total', false, 1), ('B', 'Night', false, 2), ('C', 'Evening', false, 3), ('D', 'Morning', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NC195';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hospital T: nurses on duty per shift (illustrative)
Unit: Morning / Evening / Night; patients admitted
Medical ward: 4 / 5 / 3; patients 24
Surgical ward: 8 / 6 / 3; patients 19
Emergency: 8 / 3 / 9; patients 36
Maternity: 3 / 4 / 9; patients 22

How many nurses are on duty in the Morning shift in total?', null, 'Add the Morning column: 23.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC196', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '21', false, 1), ('B', '23', true, 2), ('C', '25', false, 3), ('D', '27', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC196';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hospital T: nurses on duty per shift (illustrative)
Unit: Morning / Evening / Night; patients admitted
Medical ward: 4 / 5 / 3; patients 24
Surgical ward: 8 / 6 / 3; patients 19
Emergency: 8 / 3 / 9; patients 36
Maternity: 3 / 4 / 9; patients 22

What is the nurse-to-patient ratio in the Morning shift of the Medical ward (nurses : patients, simplest form)?', null, '4 : 24 reduced to lowest terms.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC197', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '4:27', false, 1), ('B', '5:24', false, 2), ('C', '6:1', false, 3), ('D', '1:6', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NC197';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hospital T: nurses on duty per shift (illustrative)
Unit: Morning / Evening / Night; patients admitted
Medical ward: 4 / 5 / 3; patients 24
Surgical ward: 8 / 6 / 3; patients 19
Emergency: 8 / 3 / 9; patients 36
Maternity: 3 / 4 / 9; patients 22

Which shift has the fewest nurses in total?', null, 'Shift totals are [23, 18, 24].', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC198', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'All three shifts have the same total', false, 1), ('B', 'Night', false, 2), ('C', 'Evening', true, 3), ('D', 'Morning', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC198';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hospital T: nurses on duty per shift (illustrative)
Unit: Morning / Evening / Night; patients admitted
Medical ward: 4 / 5 / 3; patients 24
Surgical ward: 8 / 6 / 3; patients 19
Emergency: 8 / 3 / 9; patients 36
Maternity: 3 / 4 / 9; patients 22

What percentage of all nurse-shifts in the table fall in the Night shift? (to one decimal place)', null, '24 / 65 x 100 = 36.9%.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC199', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '36.9', true, 1), ('B', '39.9', false, 2), ('C', '34.9', false, 3), ('D', '35.4', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC199';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hospital T: nurses on duty per shift (illustrative)
Unit: Morning / Evening / Night; patients admitted
Medical ward: 4 / 5 / 3; patients 24
Surgical ward: 8 / 6 / 3; patients 19
Emergency: 8 / 3 / 9; patients 36
Maternity: 3 / 4 / 9; patients 22

What is the average number of nurses per shift in the Surgical ward? (to one decimal place)', null, '17 / 3 = 5.7.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC200', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '6.4', false, 1), ('B', '4.3', false, 2), ('C', '5.7', true, 3), ('D', '5.1', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC200';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'District store: stock for one month (illustrative)
Item: opening / received / issued
ORS packets: 450 / 230 / 390
Paracetamol tablets (strips): 270 / 160 / 330
Disposable gloves (boxes): 300 / 80 / 360
Syringes (boxes): 400 / 120 / 170

What is the closing stock of ORS packets?', null, '450 + 230 - 390 = 290.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC201', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '340', false, 1), ('B', '290', true, 2), ('C', '270', false, 3), ('D', '310', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC201';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'District store: stock for one month (illustrative)
Item: opening / received / issued
ORS packets: 450 / 230 / 390
Paracetamol tablets (strips): 270 / 160 / 330
Disposable gloves (boxes): 300 / 80 / 360
Syringes (boxes): 400 / 120 / 170

Which item had the largest quantity issued?', null, 'Issued: ORS packets 390, Paracetamol tablets (strips) 330, Disposable gloves (boxes) 360, Syringes (boxes) 170.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC202', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ORS packets', true, 1), ('B', 'Paracetamol tablets (strips)', false, 2), ('C', 'Disposable gloves (boxes)', false, 3), ('D', 'Syringes (boxes)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC202';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'District store: stock for one month (illustrative)
Item: opening / received / issued
ORS packets: 450 / 230 / 390
Paracetamol tablets (strips): 270 / 160 / 330
Disposable gloves (boxes): 300 / 80 / 360
Syringes (boxes): 400 / 120 / 170

What percentage of the available stock (opening + received) of Disposable gloves (boxes) was issued? (to one decimal place)', null, '360 / 380 x 100.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC203', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '99.7', false, 1), ('B', '94.7', true, 2), ('C', '120', false, 3), ('D', '90.7', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC203';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'District store: stock for one month (illustrative)
Item: opening / received / issued
ORS packets: 450 / 230 / 390
Paracetamol tablets (strips): 270 / 160 / 330
Disposable gloves (boxes): 300 / 80 / 360
Syringes (boxes): 400 / 120 / 170

How many items in total (all four items) were received during the month?', null, 'Add the ''received'' column.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC204', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '590', true, 1), ('B', '620', false, 2), ('C', '560', false, 3), ('D', '640', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC204';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'District store: stock for one month (illustrative)
Item: opening / received / issued
ORS packets: 450 / 230 / 390
Paracetamol tablets (strips): 270 / 160 / 330
Disposable gloves (boxes): 300 / 80 / 360
Syringes (boxes): 400 / 120 / 170

At the same monthly issue rate, for how many full months can the closing stock of ORS packets last?', null, '290 / 390 = 0.74, so 0 full month(s).', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC205', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '3', false, 1), ('B', '0', true, 2), ('C', '2', false, 3), ('D', '1', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC205';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Health centre store: stock for one month (illustrative)
Item: opening / received / issued
ORS packets: 440 / 230 / 250
Paracetamol tablets (strips): 470 / 80 / 270
Disposable gloves (boxes): 370 / 180 / 250
Syringes (boxes): 600 / 110 / 250

What percentage of the available stock (opening + received) of Syringes (boxes) was issued? (to one decimal place)', null, '250 / 710 x 100.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC206', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '40.2', false, 1), ('B', '35.2', true, 2), ('C', '31.2', false, 3), ('D', '41.7', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC206';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Health centre store: stock for one month (illustrative)
Item: opening / received / issued
ORS packets: 440 / 230 / 250
Paracetamol tablets (strips): 470 / 80 / 270
Disposable gloves (boxes): 370 / 180 / 250
Syringes (boxes): 600 / 110 / 250

How many items in total (all four items) were received during the month?', null, 'Add the ''received'' column.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC207', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '570', false, 1), ('B', '600', true, 2), ('C', '650', false, 3), ('D', '630', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC207';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Health centre store: stock for one month (illustrative)
Item: opening / received / issued
ORS packets: 440 / 230 / 250
Paracetamol tablets (strips): 470 / 80 / 270
Disposable gloves (boxes): 370 / 180 / 250
Syringes (boxes): 600 / 110 / 250

At the same monthly issue rate, for how many full months can the closing stock of Paracetamol tablets (strips) last?', null, '280 / 270 = 1.04, so 1 full month(s).', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC208', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1', true, 1), ('B', '2', false, 2), ('C', '3', false, 3), ('D', '0', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC208';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Health centre store: stock for one month (illustrative)
Item: opening / received / issued
ORS packets: 440 / 230 / 250
Paracetamol tablets (strips): 470 / 80 / 270
Disposable gloves (boxes): 370 / 180 / 250
Syringes (boxes): 600 / 110 / 250

What is the ratio of quantity received to quantity issued for Syringes (boxes) (simplest form)?', null, '110 : 250 divided by the common factor.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC209', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '11:25', true, 1), ('B', '11:27', false, 2), ('C', '25:11', false, 3), ('D', '12:25', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC209';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Health centre store: stock for one month (illustrative)
Item: opening / received / issued
ORS packets: 440 / 230 / 250
Paracetamol tablets (strips): 470 / 80 / 270
Disposable gloves (boxes): 370 / 180 / 250
Syringes (boxes): 600 / 110 / 250

Which item''s closing stock is the LOWEST?', null, 'Closing stocks: ORS packets 420, Paracetamol tablets (strips) 280, Disposable gloves (boxes) 300, Syringes (boxes) 460.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC210', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Paracetamol tablets (strips)', true, 1), ('B', 'Disposable gloves (boxes)', false, 2), ('C', 'ORS packets', false, 3), ('D', 'Syringes (boxes)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC210';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Ward store: stock for one month (illustrative)
Item: opening / received / issued
ORS packets: 390 / 140 / 520
Paracetamol tablets (strips): 230 / 220 / 180
Disposable gloves (boxes): 430 / 260 / 520
Syringes (boxes): 520 / 300 / 620

At the same monthly issue rate, for how many full months can the closing stock of Disposable gloves (boxes) last?', null, '170 / 520 = 0.33, so 0 full month(s).', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC211', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0', true, 1), ('B', '3', false, 2), ('C', '2', false, 3), ('D', '1', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC211';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Ward store: stock for one month (illustrative)
Item: opening / received / issued
ORS packets: 390 / 140 / 520
Paracetamol tablets (strips): 230 / 220 / 180
Disposable gloves (boxes): 430 / 260 / 520
Syringes (boxes): 520 / 300 / 620

What is the ratio of quantity received to quantity issued for ORS packets (simplest form)?', null, '140 : 520 divided by the common factor.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC212', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '15:52', false, 1), ('B', '14:54', false, 2), ('C', '26:7', false, 3), ('D', '7:26', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NC212';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Ward store: stock for one month (illustrative)
Item: opening / received / issued
ORS packets: 390 / 140 / 520
Paracetamol tablets (strips): 230 / 220 / 180
Disposable gloves (boxes): 430 / 260 / 520
Syringes (boxes): 520 / 300 / 620

Which item''s closing stock is the LOWEST?', null, 'Closing stocks: ORS packets 10, Paracetamol tablets (strips) 270, Disposable gloves (boxes) 170, Syringes (boxes) 200.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC213', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Paracetamol tablets (strips)', false, 1), ('B', 'Disposable gloves (boxes)', false, 2), ('C', 'ORS packets', true, 3), ('D', 'Syringes (boxes)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC213';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Ward store: stock for one month (illustrative)
Item: opening / received / issued
ORS packets: 390 / 140 / 520
Paracetamol tablets (strips): 230 / 220 / 180
Disposable gloves (boxes): 430 / 260 / 520
Syringes (boxes): 520 / 300 / 620

What is the mean quantity issued per item (over the four items)?', null, 'Total issued / 4.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC214', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '485', false, 1), ('B', '470', false, 2), ('C', '445', false, 3), ('D', '460', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NC214';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Ward store: stock for one month (illustrative)
Item: opening / received / issued
ORS packets: 390 / 140 / 520
Paracetamol tablets (strips): 230 / 220 / 180
Disposable gloves (boxes): 430 / 260 / 520
Syringes (boxes): 520 / 300 / 620

What is the closing stock of Disposable gloves (boxes)?', null, '430 + 260 - 520 = 170.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC215', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '170', true, 1), ('B', '150', false, 2), ('C', '220', false, 3), ('D', '190', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC215';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hospital pharmacy: stock for one month (illustrative)
Item: opening / received / issued
ORS packets: 420 / 170 / 490
Paracetamol tablets (strips): 520 / 200 / 170
Disposable gloves (boxes): 390 / 130 / 270
Syringes (boxes): 590 / 60 / 320

Which item''s closing stock is the LOWEST?', null, 'Closing stocks: ORS packets 100, Paracetamol tablets (strips) 550, Disposable gloves (boxes) 250, Syringes (boxes) 330.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC216', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ORS packets', true, 1), ('B', 'Paracetamol tablets (strips)', false, 2), ('C', 'Syringes (boxes)', false, 3), ('D', 'Disposable gloves (boxes)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC216';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hospital pharmacy: stock for one month (illustrative)
Item: opening / received / issued
ORS packets: 420 / 170 / 490
Paracetamol tablets (strips): 520 / 200 / 170
Disposable gloves (boxes): 390 / 130 / 270
Syringes (boxes): 590 / 60 / 320

What is the mean quantity issued per item (over the four items)?', null, 'Total issued / 4.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC217', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '312.5', true, 1), ('B', '322.5', false, 2), ('C', '337.5', false, 3), ('D', '297.5', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC217';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hospital pharmacy: stock for one month (illustrative)
Item: opening / received / issued
ORS packets: 420 / 170 / 490
Paracetamol tablets (strips): 520 / 200 / 170
Disposable gloves (boxes): 390 / 130 / 270
Syringes (boxes): 590 / 60 / 320

What is the closing stock of Syringes (boxes)?', null, '590 + 60 - 320 = 330.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC218', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '330', true, 1), ('B', '310', false, 2), ('C', '350', false, 3), ('D', '380', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC218';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hospital pharmacy: stock for one month (illustrative)
Item: opening / received / issued
ORS packets: 420 / 170 / 490
Paracetamol tablets (strips): 520 / 200 / 170
Disposable gloves (boxes): 390 / 130 / 270
Syringes (boxes): 590 / 60 / 320

Which item had the largest quantity issued?', null, 'Issued: ORS packets 490, Paracetamol tablets (strips) 170, Disposable gloves (boxes) 270, Syringes (boxes) 320.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC219', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Paracetamol tablets (strips)', false, 1), ('B', 'Disposable gloves (boxes)', false, 2), ('C', 'Syringes (boxes)', false, 3), ('D', 'ORS packets', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NC219';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hospital pharmacy: stock for one month (illustrative)
Item: opening / received / issued
ORS packets: 420 / 170 / 490
Paracetamol tablets (strips): 520 / 200 / 170
Disposable gloves (boxes): 390 / 130 / 270
Syringes (boxes): 590 / 60 / 320

What percentage of the available stock (opening + received) of Paracetamol tablets (strips) was issued? (to one decimal place)', null, '170 / 720 x 100.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC220', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '23.6', true, 1), ('B', '19.6', false, 2), ('C', '28.6', false, 3), ('D', '32.7', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC220';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Outreach clinic kit: stock for one month (illustrative)
Item: opening / received / issued
ORS packets: 420 / 110 / 180
Paracetamol tablets (strips): 270 / 270 / 300
Disposable gloves (boxes): 530 / 280 / 450
Syringes (boxes): 590 / 240 / 250

What is the closing stock of ORS packets?', null, '420 + 110 - 180 = 350.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC221', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '400', false, 1), ('B', '350', true, 2), ('C', '370', false, 3), ('D', '330', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC221';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Outreach clinic kit: stock for one month (illustrative)
Item: opening / received / issued
ORS packets: 420 / 110 / 180
Paracetamol tablets (strips): 270 / 270 / 300
Disposable gloves (boxes): 530 / 280 / 450
Syringes (boxes): 590 / 240 / 250

Which item had the largest quantity issued?', null, 'Issued: ORS packets 180, Paracetamol tablets (strips) 300, Disposable gloves (boxes) 450, Syringes (boxes) 250.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC222', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Disposable gloves (boxes)', true, 1), ('B', 'ORS packets', false, 2), ('C', 'Paracetamol tablets (strips)', false, 3), ('D', 'Syringes (boxes)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC222';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Outreach clinic kit: stock for one month (illustrative)
Item: opening / received / issued
ORS packets: 420 / 110 / 180
Paracetamol tablets (strips): 270 / 270 / 300
Disposable gloves (boxes): 530 / 280 / 450
Syringes (boxes): 590 / 240 / 250

What percentage of the available stock (opening + received) of Disposable gloves (boxes) was issued? (to one decimal place)', null, '450 / 810 x 100.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC223', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '51.6', false, 1), ('B', '84.9', false, 2), ('C', '60.6', false, 3), ('D', '55.6', true, 4)) as v(label, body, ok, pos) where me_q.key = 'NC223';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Outreach clinic kit: stock for one month (illustrative)
Item: opening / received / issued
ORS packets: 420 / 110 / 180
Paracetamol tablets (strips): 270 / 270 / 300
Disposable gloves (boxes): 530 / 280 / 450
Syringes (boxes): 590 / 240 / 250

How many items in total (all four items) were received during the month?', null, 'Add the ''received'' column.', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC224', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '870', false, 1), ('B', '900', true, 2), ('C', '950', false, 3), ('D', '930', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC224';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Outreach clinic kit: stock for one month (illustrative)
Item: opening / received / issued
ORS packets: 420 / 110 / 180
Paracetamol tablets (strips): 270 / 270 / 300
Disposable gloves (boxes): 530 / 280 / 450
Syringes (boxes): 590 / 240 / 250

At the same monthly issue rate, for how many full months can the closing stock of ORS packets last?', null, '350 / 180 = 1.94, so 1 full month(s).', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'nursing-data-interpretation'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Nursing): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'nursing'), null, null)
  returning id
)
insert into me_q select 'NC225', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '3', false, 1), ('B', '0', false, 2), ('C', '1', true, 3), ('D', '2', false, 4)) as v(label, body, ok, pos) where me_q.key = 'NC225';
commit;

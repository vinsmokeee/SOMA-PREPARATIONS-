-- ME Paper II (Technical, Traditional Medicine): new questions, batch 6: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'general-subject-knowledge'), 'traditional-medicine-general-subject-knowledge', 'Traditional Medicine: general subject knowledge' on conflict (subject_id, slug) do nothing;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྨན་རྫས་ཀུན་ འབྱུང་བ་ཆེན་པོ་ག་ཚད་ལས་སྐྱེ་བར་ རྒྱུད་འདིར་བཤད་ག།', null, 'All medicines arise from the five great elements. Source: Jorwa_mengi_ned PDF p.3 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༥', true, 1), ('B', '༤', false, 2), ('C', '༦', false, 3), ('D', '༣', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྨན་གྱི་གཞི་རྟེན་བྱེད་མི་ འབྱུང་བ་འདི་ག་འདི་ཨིན་ན།', null, 'Earth is the foundation, water moistens, fire warms, wind moves and space gives room. Source: Jorwa_mengi_ned PDF p.3 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ས།', true, 1), ('B', 'མེ།', false, 2), ('C', 'རླུང་།', false, 3), ('D', 'ཆུ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འབྱུང་བ་ལྔ་ནང་ སྨན་ལུ་བརླན་པ་བྱེད་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Water moistens the medicine (earth is the base, fire gives warmth). Source: Jorwa_mengi_ned PDF p.3 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ས།', false, 1), ('B', 'ནམ་མཁའ།', false, 2), ('C', 'མེ།', false, 3), ('D', 'ཆུ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རོ་མངར་བ་འདི་ འབྱུང་བ་ག་གཉིས་ཤས་ཆེ་བ་ལས་འབྱུང་ག།', null, 'Sweet: earth and water predominate. Source: Jorwa_mengi_ned PDF p.3 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ས་དང་ཆུ།', true, 1), ('B', 'ཆུ་དང་རླུང་།', false, 2), ('C', 'མེ་དང་ས།', false, 3), ('D', 'ཆུ་དང་མེ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རོ་སྐྱུར་བ་འདི་ འབྱུང་བ་ག་གཉིས་ཤས་ཆེ་བ་ལས་འབྱུང་ག།', null, 'Sour: fire and earth predominate. Source: Jorwa_mengi_ned PDF p.3 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མེ་དང་རླུང་།', false, 1), ('B', 'ས་དང་རླུང་།', false, 2), ('C', 'མེ་དང་ས།', true, 3), ('D', 'ས་དང་ཆུ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རོ་ལན་ཚྭ་འདི་ འབྱུང་བ་ག་གཉིས་ཤས་ཆེ་བ་ལས་འབྱུང་ག།', null, 'Salty: water and fire predominate. Source: Jorwa_mengi_ned PDF p.3 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཆུ་དང་མེ།', true, 1), ('B', 'ཆུ་དང་རླུང་།', false, 2), ('C', 'ས་དང་ཆུ།', false, 3), ('D', 'མེ་དང་རླུང་།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རོ་ཁ་བ་འདི་ འབྱུང་བ་ག་གཉིས་ཤས་ཆེ་བ་ལས་འབྱུང་ག།', null, 'Bitter: water and wind predominate. Source: Jorwa_mengi_ned PDF p.3 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཆུ་དང་མེ།', false, 1), ('B', 'ཆུ་དང་རླུང་།', true, 2), ('C', 'ས་དང་རླུང་།', false, 3), ('D', 'མེ་དང་ས།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རོ་ཚ་བ་འདི་ འབྱུང་བ་ག་གཉིས་ཤས་ཆེ་བ་ལས་འབྱུང་ག།', null, 'Pungent: fire and wind predominate. Source: Jorwa_mengi_ned PDF p.3 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ས་དང་རླུང་།', false, 1), ('B', 'ཆུ་དང་རླུང་།', false, 2), ('C', 'མེ་དང་ས།', false, 3), ('D', 'མེ་དང་རླུང་།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རོ་བསྐ་བ་འདི་ འབྱུང་བ་ག་གཉིས་ཤས་ཆེ་བ་ལས་འབྱུང་ག།', null, 'Astringent: earth and wind predominate. Source: Jorwa_mengi_ned PDF p.3 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_9', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ས་དང་ཆུ།', false, 1), ('B', 'ས་དང་རླུང་།', true, 2), ('C', 'ཆུ་དང་རླུང་།', false, 3), ('D', 'མེ་དང་རླུང་།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སའི་རང་བཞིན་ཤས་ཆེ་བའི་སྨན་གྱིས་ ཉེས་པ་ག་འདི་གཙོ་བོར་སེལ་ག།', null, 'Earth-type medicines mainly pacify rlung. Source: Jorwa_mengi_ned PDF p.4 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_10', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཉེས་པ་གསུམ་འདུས་པའི་ནད།', false, 1), ('B', 'མཁྲིས་པ།', false, 2), ('C', 'བད་ཀན།', false, 3), ('D', 'རླུང་།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཆུའི་རང་བཞིན་ཤས་ཆེ་བའི་སྨན་གྱིས་ ཉེས་པ་ག་འདི་གཙོ་བོར་སེལ་ག།', null, 'Water-type medicines mainly pacify mkhris-pa. Source: Jorwa_mengi_ned PDF p.4 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_11', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མཁྲིས་པ།', true, 1), ('B', 'རླུང་།', false, 2), ('C', 'ཉེས་པ་གསུམ་འདུས་པའི་ནད།', false, 3), ('D', 'བད་ཀན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མེའི་རང་བཞིན་ཤས་ཆེ་བའི་སྨན་གྱིས་ ཉེས་པ་ག་འདི་གཙོ་བོར་སེལ་ག།', null, 'Fire-type medicines mainly pacify bad-kan. Source: Jorwa_mengi_ned PDF p.4 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_12', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མཁྲིས་པ།', false, 1), ('B', 'རླུང་།', false, 2), ('C', 'བད་ཀན།', true, 3), ('D', 'ཉེས་པ་གསུམ་འདུས་པའི་ནད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ནམ་མཁའི་རང་བཞིན་ཤས་ཆེ་བའི་སྨན་གྱིས་ ནད་ག་འདི་སེལ་ག།', null, 'Space-type medicines open the cavities and pacify combined three-humour diseases. Source: Jorwa_mengi_ned PDF p.4 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_13', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རླུང་གི་ནད་རྐྱང་པ།', false, 1), ('B', 'ཉེས་པ་གསུམ་ག་འདུས་པའི་ནད།', true, 2), ('C', 'མཁྲིས་པའི་ནད་རྐྱང་པ།', false, 3), ('D', 'བད་ཀན་གྱི་ནད་རྐྱང་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མེའི་རང་བཞིན་ཤས་ཆེ་བའི་སྨན་ལུ་ ཚོར་གྱི་ཡུལ་ག་འདི་ཤས་ཆེ་ག།', null, 'Fire-type: form is strong; earth: smell; water: taste; wind: touch; space: sound. Source: Jorwa_mengi_ned PDF p.4 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_14', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'དྲི།', false, 1), ('B', 'གཟུགས།', true, 2), ('C', 'རོ།', false, 3), ('D', 'སྒྲ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རླུང་གི་རང་བཞིན་ཤས་ཆེ་བའི་སྨན་ལུ་ ཚོར་གྱི་ཡུལ་ག་འདི་ཤས་ཆེ་ག།', null, 'Wind-type medicines are strong in touch. Source: Jorwa_mengi_ned PDF p.4 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_15', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'དྲི།', false, 1), ('B', 'རོ།', false, 2), ('C', 'གཟུགས།', false, 3), ('D', 'རེག་བྱ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྨན་གྱི་ས་ཤས་ཆེ་བ་ལུ་ ཡུལ་ག་འདི་ཤས་ཆེ་ག།', null, 'Earth-type: smell is strong. Source: Jorwa_mengi_ned PDF p.4 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_16', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྒྲ།', false, 1), ('B', 'རེག་བྱ།', false, 2), ('C', 'དྲི།', true, 3), ('D', 'གཟུགས།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'གྱེན་དུ་འགྲོ་ཞིང་སྟོད་ནད་སེལ་མི་སྨན་ ཕལ་ཆེར་ འབྱུང་བ་འདི་ག་འདི་ཤས་ཆེ་ག།', null, 'Upward-moving (emetic) medicines are mostly fire and wind; downward-moving ones earth and water. Source: Jorwa_mengi_ned PDF p.4 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_17', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ས་དང་ཆུ།', false, 1), ('B', 'ས་དང་མེ།', false, 2), ('C', 'མེ་དང་རླུང་།', true, 3), ('D', 'ཆུ་དང་རླུང་།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཐུར་དུ་འགྲོ་ཞིང་འཁྲུ་བར་བྱེད་མི་སྨན་ ཕལ་ཆེར་ འབྱུང་བ་འདི་ག་འདི་ཤས་ཆེ་ག།', null, 'Downward-moving (purgative) medicines are mostly earth and water. Source: Jorwa_mengi_ned PDF p.4 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_18', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ས་དང་ཆུ།', true, 1), ('B', 'ཆུ་དང་རླུང་།', false, 2), ('C', 'མེ་དང་ས།', false, 3), ('D', 'མེ་དང་རླུང་།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཨ་རུ་ར་ལ་སོགས་པའི་ཁྲུ་སྨན་ ཕལ་ཆེར་ རོ་དྲུག་གི་དང་པོ་ག་འདི་ལས་བྱུང་ག།', null, 'Cleansing medicines such as a-ru-ra mostly come from the first taste, sweet. Source: Jorwa_mengi_ned PDF p.5 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_19', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མངར་བ།', true, 1), ('B', 'ཚ་བ།', false, 2), ('C', 'སྐྱུར་བ།', false, 3), ('D', 'ཁ་བ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རོ་དྲུག་གི་དང་པོ་འདི་ག་འདི་ཨིན་ན།', null, 'The order is sweet, sour, salty, bitter, pungent, astringent. Source: Jorwa_mengi_ned PDF p.6 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_20', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཚ་བ།', false, 1), ('B', 'མངར་བ།', true, 2), ('C', 'ཁ་བ།', false, 3), ('D', 'བསྐ་བ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རོ་དྲུག་གི་མཐའ་མ་འདི་ག་འདི་ཨིན་ན།', null, 'Astringent is the last of the six tastes. Source: Jorwa_mengi_ned PDF p.6 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_21', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཚ་བ།', false, 1), ('B', 'བསྐ་བ།', true, 2), ('C', 'ཁ་བ།', false, 3), ('D', 'ལན་ཚྭ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རོ་སྐྱུར་བའི་ཤུལ་ལུ་ རོ་ག་འདི་འོང་ག།', null, 'After sour comes salty. Source: Jorwa_mengi_ned PDF p.6 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_22', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མངར་བ།', false, 1), ('B', 'ཁ་བ།', false, 2), ('C', 'ཚ་བ།', false, 3), ('D', 'ལན་ཚྭ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རོ་ཁ་བའི་ཤུལ་ལུ་ རོ་ག་འདི་འོང་ག།', null, 'After bitter comes pungent. Source: Jorwa_mengi_ned PDF p.6 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_23', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྐྱུར་བ།', false, 1), ('B', 'ཚ་བ།', true, 2), ('C', 'ལན་ཚྭ།', false, 3), ('D', 'བསྐ་བ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རོ་དྲུག་གི་ནང་ འཚོ་བྱེད་ཀྱི་སྟོབས་ཤིན་ཏུ་ཆེ་ཤོས་འདི་ག་འདི་ཨིན་ན།', null, 'The nourishing strength is greatest in the earlier tastes, so sweet is strongest. Source: Jorwa_mengi_ned PDF p.6 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_24', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཚ་བ།', false, 1), ('B', 'བསྐ་བ།', false, 2), ('C', 'ཁ་བ།', false, 3), ('D', 'མངར་བ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རོ་ལུ་ "རོ" ཟེར་མི་འདི་ ག་ཅི་ལས་བརྟེན་ནམ།', null, 'It is called ro because it becomes clear on the tongue. Source: Jorwa_mengi_ned PDF p.6 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_25', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རྣ་བ་ལུ་ཁྱད་པར་གསལ་བར་འབྱུང་བ།', false, 1), ('B', 'ལྕེ་ལུ་ཁྱད་པར་གསལ་བར་འབྱུང་བ།', true, 2), ('C', 'སྣ་ལུ་ཁྱད་པར་གསལ་བར་འབྱུང་བ།', false, 3), ('D', 'མིག་ལུ་ཁྱད་པར་གསལ་བར་འབྱུང་བ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཁ་ལུ་ཡུན་རིང་ཆགས་ཞིང་ཞིམ་པས་ སྲེད་པ་སྐྱེད་མི་རོ་འདི་ག་འདི་ཨིན་ན།', null, 'Sweet clings long in the mouth, is pleasant and creates craving. Source: Jorwa_mengi_ned PDF p.6 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_26', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཁ་བ།', false, 1), ('B', 'ལན་ཚྭ།', false, 2), ('C', 'མངར་བ།', true, 3), ('D', 'ཚ་བ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སོ་བརྩེ་ཞིང་ཁ་ཆུ་འཛག་པར་བྱེད་མི་རོ་འདི་ག་འདི་ཨིན་ན།', null, 'Sour makes the teeth tingle and the saliva flow. Source: Jorwa_mengi_ned PDF p.6 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_27', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'བསྐ་བ།', false, 1), ('B', 'མངར་བ།', false, 2), ('C', 'སྐྱུར་བ།', true, 3), ('D', 'ཁ་བ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལྕེ་དང་རེག་པ་ན་ཚ་ཞིང་ མཆིལ་མ་འདུ་བར་བྱེད་མི་རོ་འདི་ག་འདི་ཨིན་ན།', null, 'Salty feels warm on the tongue and gathers saliva. Source: Jorwa_mengi_ned PDF p.6 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_28', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ལན་ཚྭ།', true, 1), ('B', 'སྐྱུར་བ།', false, 2), ('C', 'བསྐ་བ།', false, 3), ('D', 'ཚ་བ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཁའི་དྲི་མ་སྦྱོང་ཞིང་ཡི་ག་ལྡོག་པར་བྱེད་མི་རོ་འདི་ག་འདི་ཨིན་ན།', null, 'Bitter cleans the mouth and turns back aversion. Source: Jorwa_mengi_ned PDF p.6 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_29', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'བསྐ་བ།', false, 1), ('B', 'ཚ་བ།', false, 2), ('C', 'མངར་བ།', false, 3), ('D', 'ཁ་བ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཟོས་མ་ཐག་ཏུ་ཁ་ལྕེ་བསྲེག་ཅིང་ མིག་ཆུ་འཛག་པར་བྱེད་མི་རོ་འདི་ག་འདི་ཨིན་ན།', null, 'Pungent burns the tongue and brings tears. Source: Jorwa_mengi_ned PDF p.6 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_30', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྐྱུར་བ།', false, 1), ('B', 'ཚ་བ།', true, 2), ('C', 'ལན་ཚྭ།', false, 3), ('D', 'བསྐ་བ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལྕེ་རྐན་ལུ་ཆགས་ཏེ་ རྩུབ་པ་སྙམ་བྱེད་མི་རོ་འདི་ག་འདི་ཨིན་ན།', null, 'Astringent clings to the palate and feels rough. Source: Jorwa_mengi_ned PDF p.6 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_31', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'བསྐ་བ།', true, 1), ('B', 'ཁ་བ།', false, 2), ('C', 'མངར་བ།', false, 3), ('D', 'ལན་ཚྭ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_31';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མངར་བའི་སྡེ་ཚན་ལུ་གཏོགས་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Honey is in the sweet group; neem is bitter, long pepper pungent, rgyam-tsha salty. Source: Jorwa_mengi_ned PDF p.7 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_32', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'པི་པི་ལིང་།', false, 1), ('B', 'རྒྱམ་ཚྭ།', false, 2), ('C', 'སྦྲང་རྩི།', true, 3), ('D', 'ནིམ་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_32';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཁ་བའི་སྡེ་ཚན་ལུ་གཏོགས་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Neem is in the bitter group. Source: Jorwa_mengi_ned PDF p.7 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_33', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཀ་ར།', false, 1), ('B', 'རྒུན་འབྲུམ།', false, 2), ('C', 'ནིམ་པ།', true, 3), ('D', 'ཞོ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_33';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལན་ཚྭའི་སྡེ་ཚན་ལུ་གཏོགས་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Rgyam-tsha is in the salty group. Source: Jorwa_mengi_ned PDF p.7 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_34', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཞོ།', false, 1), ('B', 'རྒྱམ་ཚྭ།', true, 2), ('C', 'པི་པི་ལིང་།', false, 3), ('D', 'ནིམ་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_34';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བསྐ་བའི་སྡེ་ཚན་ལུ་གཏོགས་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Sandalwood, a-ru-ra and ba-ru-ra are in the astringent group. Source: Jorwa_mengi_ned PDF p.8 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_35', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཞོ།', false, 1), ('B', 'ན་ལེ་ཤམ།', false, 2), ('C', 'ཀ་ར།', false, 3), ('D', 'ཙན་དན།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_35';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཚ་བའི་སྡེ་ཚན་ལུ་གཏོགས་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Long pepper is in the pungent group. Source: Jorwa_mengi_ned PDF p.8 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_36', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'བུ་རམ།', false, 1), ('B', 'པི་པི་ལིང་།', true, 2), ('C', 'ཙན་དན།', false, 3), ('D', 'ཨུཏྤལ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_36';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྐྱུར་བའི་སྡེ་ཚན་ལུ་གཏོགས་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Yoghurt is in the sour group. Source: Jorwa_mengi_ned PDF p.7 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_37', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གུར་ཀུམ།', false, 1), ('B', 'ཞོ།', true, 2), ('C', 'ནིམ་པ།', false, 3), ('D', 'ཐལ་ཚྭ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_37';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རླུང་སེལ་མི་རོ་བཞི་འདི་ག་འདི་ཨིན་ན།', null, 'Sweet, sour, salty and pungent pacify rlung. Source: Jorwa_mengi_ned PDF p.9 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_38', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མངར་བ་ སྐྱུར་བ་ ལན་ཚྭ་ ཚ་བ།', true, 1), ('B', 'ཁ་བ་ མངར་བ་ བསྐ་བ་ སྐྱུར་བ།', false, 2), ('C', 'མངར་བ་ ཁ་བ་ བསྐ་བ་ ཚ་བ།', false, 3), ('D', 'ཁ་བ་ ཚ་བ་ བསྐ་བ་ ལན་ཚྭ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_38';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མཁྲིས་པ་སེལ་མི་རོ་གསུམ་འདི་ག་འདི་ཨིན་ན།', null, 'Bitter, sweet and astringent pacify mkhris-pa. Source: Jorwa_mengi_ned PDF p.9 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_39', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མངར་བ་ སྐྱུར་བ་ ཚ་བ།', false, 1), ('B', 'ཁ་བ་ མངར་བ་ བསྐ་བ།', true, 2), ('C', 'ཚ་བ་ སྐྱུར་བ་ ལན་ཚྭ།', false, 3), ('D', 'ཁ་བ་ ཚ་བ་ ལན་ཚྭ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_39';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བད་ཀན་སེལ་མི་རོ་གསུམ་འདི་ག་འདི་ཨིན་ན།', null, 'Pungent, sour and salty pacify bad-kan. Source: Jorwa_mengi_ned PDF p.9 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_40', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཚ་བ་ སྐྱུར་བ་ ལན་ཚྭ།', true, 1), ('B', 'ཁ་བ་ མངར་བ་ ལན་ཚྭ།', false, 2), ('C', 'མངར་བ་ ཁ་བ་ བསྐ་བ།', false, 3), ('D', 'མངར་བ་ སྐྱུར་བ་ བསྐ་བ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_40';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མངར་བ་བསྟེན་དྲགས་ན་ ག་ཅི་སྐྱེད་ག།', null, 'Too much sweet increases bad-kan and fat, lowers the digestive heat and gives goitre and boils. Source: Jorwa_mengi_ned PDF p.9 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_41', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྐྲ་དཀར་བ་དང་གཉེར་མ།', false, 1), ('B', 'བད་ཀན་དང་ཚིལ་བུ།', true, 2), ('C', 'བེ་སྣབས་འཁྱིལ་བ་དང་བཤང་བ་སྲི་བ།', false, 3), ('D', 'ཁྲག་དང་མཁྲིས་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_41';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྐྱུར་བ་བསྟེན་དྲགས་ན་ ག་ཅི་སྐྱེད་ག།', null, 'Too much sour increases blood and mkhris-pa and causes dim sight, dizziness and fever. Source: Jorwa_mengi_ned PDF p.9 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_42', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྐྲ་དཀར་བ་དང་གཉེར་མ།', false, 1), ('B', 'བེ་སྣབས་འཁྱིལ་བ་དང་བཤང་བ་སྲི་བ།', false, 2), ('C', 'བད་ཀན་དང་ཚིལ་བུ།', false, 3), ('D', 'ཁྲག་དང་མཁྲིས་པ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_42';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལན་ཚྭ་བསྟེན་དྲགས་ན་ ག་ཅི་སྐྱེད་ག།', null, 'Too much salt makes hair fall and turn grey, with wrinkles, weakness and thirst. Source: Jorwa_mengi_ned PDF p.10 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_43', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'བེ་སྣབས་འཁྱིལ་བ་དང་བཤང་བ་སྲི་བ།', false, 1), ('B', 'བད་ཀན་དང་ཚིལ་བུ།', false, 2), ('C', 'ཁྲག་དང་མཁྲིས་པ་ཁོ་ན།', false, 3), ('D', 'སྐྲ་འབྱི་བ་དང་སྐྲ་དཀར་བ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_43';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཚ་བ་བསྟེན་དྲགས་ན་ ག་ཅི་སྐྱེད་ག།', null, 'Too much pungent exhausts semen and strength, causes trembling, fainting and back pain. Source: Jorwa_mengi_ned PDF p.10 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_44', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'བེ་སྣབས་འཁྱིལ་བ་དང་བཤང་བ་སྲི་བ།', false, 1), ('B', 'ཁུ་བ་དང་སྟོབས་ཟད་ཅིང་ལུས་འདར་བ།', true, 2), ('C', 'བད་ཀན་དང་ཚིལ་བུ།', false, 3), ('D', 'སྐྲ་འབྱི་བ་དང་སྐྲ་དཀར་བ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_44';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བསྐ་བ་བསྟེན་དྲགས་ན་ ག་ཅི་སྐྱེད་ག།', null, 'Too much astringent causes constipation, belly swelling and heart disease and blocks the channels. Source: Jorwa_mengi_ned PDF p.11 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_45', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཁྲག་དང་མཁྲིས་པ།', false, 1), ('B', 'བད་ཀན་དང་ཚིལ་བུ།', false, 2), ('C', 'བེ་སྣབས་འཁྱིལ་བ་དང་བཤང་བ་སྲི་བ།', true, 3), ('D', 'ཁུ་བ་དང་སྟོབས་ཟད་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_45';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཁ་བ་བསྟེན་དྲགས་ན་ ག་ཅི་སྐྱེད་ག།', null, 'Too much bitter wastes the body constituents and increases rlung and bad-kan. Source: Jorwa_mengi_ned PDF p.10 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_46', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཁྲག་དང་མཁྲིས་པ་སྐྱེད་པ།', false, 1), ('B', 'བད་ཀན་དང་ཚིལ་བུ་སྐྱེད་པ།', false, 2), ('C', 'ལུས་ཟུངས་འཛད་ཅིང་རླུང་དང་བད་ཀན་སྐྱེད་པ།', true, 3), ('D', 'སྐྲ་འབྱི་ཞིང་སྐྲ་དཀར་བ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_46';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཁ་བས་ ནད་ག་འདི་སེལ་ག།', null, 'Bitter overcomes worms, thirst, poison, leprosy, fainting and fevers. Source: Jorwa_mengi_ned PDF p.10 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_47', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྲིན་བུ་དང་སྐོམ་དད་དང་མཛེ་ནད།', true, 1), ('B', 'ཁུ་བ་ཟད་པ་དང་ལུས་འདར་བ།', false, 2), ('C', 'ལྦ་བ་དང་རྨེན་བུ།', false, 3), ('D', 'མགོ་འཁོར་དང་རབ་རིབ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_47';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བསྐ་བས་ རྨ་ལ་ག་ཅི་བྱེད་ག།', null, 'Astringent heals wounds; pungent opens (breaks) them. Source: Jorwa_mengi_ned PDF p.11 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_48', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རྨ་ལ་གནོད་པ།', false, 1), ('B', 'རྨ་འཚོ་བ།', true, 2), ('C', 'རྨ་སྦོ་བ།', false, 3), ('D', 'རྨ་འཇིག་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_48';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྐྱུར་བས་ ཟས་ལ་ག་ཅི་བྱེད་ག།', null, 'Sour kindles digestive warmth, helps digestion and opens the appetite. Source: Jorwa_mengi_ned PDF p.9 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_49', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཟས་འཇུ་བ་དང་ཡི་ག་འབྱེད་པ།', true, 1), ('B', 'ཟས་སྐེམ་ཞིང་བཤང་གཅི་སྐེམ་པ།', false, 2), ('C', 'ཟུངས་སྟོབས་སྐྱེད་ཅིང་བརྟས་པ།', false, 3), ('D', 'རྨ་འཇིག་ཅིང་ཚིལ་སྐེམ་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_49';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྐྱུར་བས་ མཁྲིས་པ་སྐྱེད་རུང་ ཁྲག་མཁྲིས་ཚ་བ་སེལ་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Skyu-ru-ra is the sour exception that pacifies blood, mkhris and heat. Source: Jorwa_mengi_ned PDF p.11 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_50', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སེ་འབྲུ།', false, 1), ('B', 'ཆང་།', false, 2), ('C', 'ཞོ།', false, 3), ('D', 'སྐྱུ་རུ་ར།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_50';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལན་ཚྭ་ཕལ་ཆེར་ མཁྲིས་པ་སྐྱེད་རུང་ མི་གནོད་མི་གཉིས་འདི་ག་འདི་ཨིན་ན།', null, 'Lce-myang-tsha and rgyam-tsha are very sweet after digestion and do not harm. Source: Jorwa_mengi_ned PDF p.11 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_51', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རྒྱ་ཚྭ་དང་ ཁ་རུ་ཚྭ།', false, 1), ('B', 'ཐལ་ཚྭ་དང་ ལྦ་ཚྭ།', false, 2), ('C', 'མཛེ་ཚྭ་དང་ ཙབས་རུ་ཚྭ།', false, 3), ('D', 'ལྕེ་མྱང་ཚྭ་དང་ རྒྱམ་ཚྭ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_51';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཁ་བས་ མཁྲིས་པ་སེལ་རུང་ བད་རླུང་སེལ་མི་ཁ་བ་གཉིས་འདི་ག་འདི་ཨིན་ན།', null, 'Karanja and sle-tres are bitter but warm in essence and pacify bad-rlung. Source: Jorwa_mengi_ned PDF p.11 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_52', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གུར་ཀུམ་དང་ ཙན་དན།', false, 1), ('B', 'བ་ཤ་ཀ་དང་ ག་དུར།', false, 2), ('C', 'གླ་རྩི་དང་ ཏིག་ཏ།', false, 3), ('D', 'ཀ་རཉྫ་དང་ སླེ་ཏྲེས།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_52';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བསྐ་བ་ཕལ་ཆེར་ བད་རླུང་ལ་གནོད་རུང་ མི་གནོད་མི་གཉིས་འདི་ག་འདི་ཨིན་ན།', null, 'A-ru-ra and ba-ru-ra are the astringent exceptions. Source: Jorwa_mengi_ned PDF p.11 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_53', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཨ་རུ་ར་དང་ བ་རུ་ར།', true, 1), ('B', 'ཙན་དན་དང་ ཨུཏྤལ།', false, 2), ('C', 'ག་དུར་དང་ མོན་ཆ་ར།', false, 3), ('D', 'སྨག་དང་ འོམ་བུ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_53';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྨན་གྱི་ཞུ་རྗེས་ ག་ཚད་ཡོད་ག།', null, 'There are three post-digestive tastes: sweet, sour and bitter. Source: Jorwa_mengi_ned PDF p.12 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_54', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༢', false, 1), ('B', '༤', false, 2), ('C', '༣', true, 3), ('D', '༦', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_54';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མངར་བ་དང་ལན་ཚྭ་ཟོས་པའི་ཞུ་རྗེས་ ག་འདི་ཨིན་ན།', null, 'Sweet and salty become sweet after digestion. Source: Jorwa_mengi_ned PDF p.12 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_55', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མངར་བ།', true, 1), ('B', 'སྐྱུར་བ།', false, 2), ('C', 'ཚ་བ།', false, 3), ('D', 'ཁ་བ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_55';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཁ་བ་དང་ཚ་བ་དང་བསྐ་བ་ཟོས་པའི་ཞུ་རྗེས་ ག་འདི་ཨིན་ན།', null, 'Bitter, pungent and astringent become bitter after digestion. Source: Jorwa_mengi_ned PDF p.12 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_56', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཁ་བ།', true, 1), ('B', 'སྐྱུར་བ།', false, 2), ('C', 'མངར་བ།', false, 3), ('D', 'བསྐ་བ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_56';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྐྱུར་བ་ཟོས་པའི་ཞུ་རྗེས་ ག་འདི་ཨིན་ན།', null, 'Sour stays sour after digestion. Source: Jorwa_mengi_ned PDF p.12 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_57', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྐྱུར་བ།', true, 1), ('B', 'ཚ་བ།', false, 2), ('C', 'ཁ་བ།', false, 3), ('D', 'མངར་བ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_57';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཞུ་རྗེས་མངར་བས་ ཉེས་པ་ག་གཉིས་སེལ་ག།', null, 'Sweet post-digestive taste pacifies rlung and mkhris-pa. Source: Jorwa_mengi_ned PDF p.12 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_58', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རླུང་དང་བད་ཀན།', false, 1), ('B', 'མཁྲིས་པ་དང་བད་ཀན།', false, 2), ('C', 'ཁྲག་དང་མཁྲིས་པ།', false, 3), ('D', 'རླུང་དང་མཁྲིས་པ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_58';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཞུ་རྗེས་སྐྱུར་བས་ ཉེས་པ་ག་གཉིས་སེལ་ག།', null, 'Sour post-digestive taste pacifies bad-kan and rlung. Source: Jorwa_mengi_ned PDF p.12 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_59', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རླུང་དང་མཁྲིས་པ།', false, 1), ('B', 'མཁྲིས་པ་དང་བད་ཀན།', false, 2), ('C', 'ཁྲག་དང་མཁྲིས་པ།', false, 3), ('D', 'བད་ཀན་དང་རླུང་།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_59';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཞུ་རྗེས་ཁ་བས་ ཉེས་པ་ག་གཉིས་སེལ་ག།', null, 'Bitter post-digestive taste pacifies bad-kan and mkhris-pa. Source: Jorwa_mengi_ned PDF p.12 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_60', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'བད་ཀན་དང་མཁྲིས་པ།', true, 1), ('B', 'རླུང་དང་བད་ཀན།', false, 2), ('C', 'ཁྲག་དང་རླུང་།', false, 3), ('D', 'རླུང་དང་མཁྲིས་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_60';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རོ་དང་ཞུ་རྗེས་བསྟན་པའི་ལེའུ་འདི་ བཤད་རྒྱུད་ཀྱི་ལེའུ་ག་ཚད་པ་ཨིན་ན།', null, 'The chapter on taste and post-digestive taste is chapter 19 of the Explanatory Tantra. Source: Jorwa_mengi_ned PDF p.12 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_61', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༢༠', false, 1), ('B', '༡༨', false, 2), ('C', '༢༡', false, 3), ('D', '༡༩', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_61';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྨན་གྱི་ནུས་པ་བསྟན་པའི་ལེའུ་འདི་ བཤད་རྒྱུད་ཀྱི་ལེའུ་ག་ཚད་པ་ཨིན་ན།', null, 'The chapter on the potency of medicines is chapter 20. Source: Jorwa_mengi_ned PDF p.12 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_62', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༡༩', false, 1), ('B', '༢༠', true, 2), ('C', '༢༡', false, 3), ('D', '༡༨', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_62';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྨན་གྱི་ནུས་པ་ ག་ཚད་དུ་བཤད་ག།', null, 'There are eight potencies. Source: Jorwa_mengi_ned PDF p.13 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_63', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༡༠', false, 1), ('B', '༨', true, 2), ('C', '༤', false, 3), ('D', '༦', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_63';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ནུས་པ་བརྒྱད་ནང་ དང་པོ་བཞི་འདི་ག་འདི་ཨིན་ན།', null, 'The first four are heavy, oily, cool and dull; the other four are their opposites. Source: Jorwa_mengi_ned PDF p.13 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_64', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ལྕི་བ་ ཚ་བ་ སྣུམ་པ་ རྣོ་བ།', false, 1), ('B', 'ལྕི་བ་ སྣུམ་པ་ བསིལ་བ་ རྟུལ་བ།', true, 2), ('C', 'ཡང་བ་ རྩུབ་པ་ ཚ་བ་ རྣོ་བ།', false, 3), ('D', 'ཡང་བ་ སྣུམ་པ་ བསིལ་བ་ རྣོ་བ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_64';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལྕི་བ་དང་སྣུམ་པའི་ནུས་པ་གཉིས་ཀྱིས་ ཉེས་པ་ག་འདི་སེལ་ག།', null, 'Heavy and oily pacify rlung. Source: Jorwa_mengi_ned PDF p.13 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_65', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མཁྲིས་པ།', false, 1), ('B', 'ཉེས་པ་གསུམ་ག', false, 2), ('C', 'བད་ཀན།', false, 3), ('D', 'རླུང་།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_65';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བསིལ་བ་དང་རྟུལ་བའི་ནུས་པ་གཉིས་ཀྱིས་ ཉེས་པ་ག་འདི་སེལ་ག།', null, 'Cool and dull pacify mkhris-pa. Source: Jorwa_mengi_ned PDF p.13 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_66', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཁྲག', false, 1), ('B', 'བད་ཀན།', false, 2), ('C', 'རླུང་།', false, 3), ('D', 'མཁྲིས་པ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_66';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཡང་བ་ རྩུབ་པ་ ཚ་བ་ རྣོ་བའི་ནུས་པ་བཞིས་ ཉེས་པ་ག་འདི་སེལ་ག།', null, 'Light, rough, hot and sharp pacify bad-kan. Source: Jorwa_mengi_ned PDF p.13 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_67', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'བད་ཀན།', true, 1), ('B', 'ཁྲག', false, 2), ('C', 'མཁྲིས་པ།', false, 3), ('D', 'རླུང་།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_67';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རླུང་སྐྱེད་མི་ནུས་པ་གསུམ་འདི་ག་འདི་ཨིན་ན།', null, 'Light, rough and cool increase rlung. Source: Jorwa_mengi_ned PDF p.13 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_68', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཚ་བ་ རྣོ་བ་ སྣུམ་པ།', false, 1), ('B', 'ཡང་བ་ རྩུབ་པ་ བསིལ་བ།', true, 2), ('C', 'ལྕི་བ་ སྣུམ་པ་ བསིལ་བ།', false, 3), ('D', 'ལྕི་བ་ སྣུམ་པ་ རྟུལ་བ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_68';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མཁྲིས་པ་སྐྱེད་མི་ནུས་པ་གསུམ་འདི་ག་འདི་ཨིན་ན།', null, 'Hot, sharp and oily increase mkhris-pa. Source: Jorwa_mengi_ned PDF p.13 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_69', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཚ་བ་ རྣོ་བ་ སྣུམ་པ།', true, 1), ('B', 'ལྕི་བ་ སྣུམ་པ་ བསིལ་བ།', false, 2), ('C', 'ལྕི་བ་ རྟུལ་བ་ བསིལ་བ།', false, 3), ('D', 'ཡང་བ་ རྩུབ་པ་ བསིལ་བ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_69';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བད་ཀན་སྐྱེད་མི་ནུས་པ་བཞི་འདི་ག་འདི་ཨིན་ན།', null, 'Heavy, oily, cool and dull increase bad-kan. Source: Jorwa_mengi_ned PDF p.13 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_70', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ལྕི་བ་ ཚ་བ་ སྣུམ་པ་ རྣོ་བ།', false, 1), ('B', 'ཡང་བ་ སྣུམ་པ་ བསིལ་བ་ རྣོ་བ།', false, 2), ('C', 'ཡང་བ་ རྩུབ་པ་ ཚ་བ་ རྣོ་བ།', false, 3), ('D', 'ལྕི་བ་ སྣུམ་པ་ བསིལ་བ་ རྟུལ་བ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_70';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྨན་གྱི་སྟོབས་ ག་ཚད་ཡོད་ག།', null, 'There are two strengths: cool (moon-like) and hot (sun-like). Source: Jorwa_mengi_ned PDF p.14 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_71', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༤', false, 1), ('B', '༢ (བསིལ་བ་དང་ཚ་བ།)', true, 2), ('C', '༣', false, 3), ('D', '༡', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_71';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཚ་བའི་སྟོབས་ཅན་གྱི་སྨན་གྱིས་ ནད་ག་འདི་སེལ་ག།', null, 'Hot-strength medicines overcome cold diseases. Source: Jorwa_mengi_ned PDF p.14 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_72', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཚ་བའི་ནད།', false, 1), ('B', 'མཁྲིས་པའི་ནད།', false, 2), ('C', 'ཁྲག་གི་ནད།', false, 3), ('D', 'གྲང་བའི་ནད།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_72';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བསིལ་བའི་སྟོབས་ཅན་གྱི་སྨན་གྱིས་ ནད་ག་འདི་སེལ་ག།', null, 'Cool-strength medicines overcome hot diseases. Source: Jorwa_mengi_ned PDF p.14 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_73', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རླུང་གི་ནད་རྐྱང་པ།', false, 1), ('B', 'ཚ་བའི་ནད།', true, 2), ('C', 'བད་ཀན་གྱི་ནད་རྐྱང་པ།', false, 3), ('D', 'གྲང་བའི་ནད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_73';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྨན་གྱི་ཡོན་ཏན་ ག་ཚད་ཡོད་ག།', null, 'There are 17 qualities of medicine. Source: Jorwa_mengi_ned PDF p.14 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_74', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༢༠', false, 1), ('B', '༡༠', false, 2), ('C', '༡༧', true, 3), ('D', '༡༢', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_74';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཡོན་ཏན་བཅུ་བདུན་གྱིས་ ནད་ཀྱི་མཚན་ཉིད་ ག་ཚད་འཇོམས་ག།', null, 'The 17 qualities overcome the 20 characteristics of disease. Source: Jorwa_mengi_ned PDF p.14 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_75', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༡༢', false, 1), ('B', '༡༧', false, 2), ('C', '༢༠', true, 3), ('D', '༡༨', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_75';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རླུང་ནད་ཀྱི་མཚན་ཉིད་ ག་ཚད་ཡོད་ག།', null, 'Rlung has six characteristics: rough, light, cold, fine, hard, mobile. Source: Jorwa_mengi_ned PDF p.15 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_76', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༦', true, 1), ('B', '༥', false, 2), ('C', '༧', false, 3), ('D', '༨', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_76';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མཁྲིས་པའི་མཚན་ཉིད་ ག་ཚད་ཡོད་ག།', null, 'Mkhris-pa has seven characteristics. Source: Jorwa_mengi_ned PDF p.15 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_77', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༦', false, 1), ('B', '༧', true, 2), ('C', '༥', false, 3), ('D', '༨', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_77';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བད་ཀན་གྱི་མཚན་ཉིད་ ག་ཚད་ཡོད་ག།', null, 'Bad-kan has seven characteristics. Source: Jorwa_mengi_ned PDF p.15 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_78', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༦', false, 1), ('B', '༤', false, 2), ('C', '༧', true, 3), ('D', '༨', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_78';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རླུང་གི་མཚན་ཉིད་ནང་ མི་ཚུད་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Oily belongs to mkhris-pa and bad-kan, not to rlung. Source: Jorwa_mengi_ned PDF p.15 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_79', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གཡོ་བ།', false, 1), ('B', 'གྲང་བ།', false, 2), ('C', 'སྣུམ་པ།', true, 3), ('D', 'རྩུབ་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_79';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མཁྲིས་པའི་མཚན་ཉིད་ནང་ མི་ཚུད་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Stable is a bad-kan characteristic. Source: Jorwa_mengi_ned PDF p.15 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_80', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'བརྟན་པ།', true, 1), ('B', 'ཚ་བ།', false, 2), ('C', 'སྣུམ་པ།', false, 3), ('D', 'རྣོ་བ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_80';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བད་ཀན་གྱི་མཚན་ཉིད་ནང་ མི་ཚུད་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Sharp belongs to mkhris-pa; bad-kan is oily, cool, heavy, dull, soft, stable and sticky. Source: Jorwa_mengi_ned PDF p.15 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_81', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ལྕི་བ།', false, 1), ('B', 'རྣོ་བ།', true, 2), ('C', 'འབྱར་བག་ཅན།', false, 3), ('D', 'བརྟན་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_81';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རླུང་དང་མཁྲིས་པའི་ཡང་བ་གཉིས་ཀྱི་གཉེན་པོ་འདི་ག་འདི་ཨིན་ན།', null, 'The antidote to light is heavy. Source: Jorwa_mengi_ned PDF p.15 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_82', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རྣོ་བ།', false, 1), ('B', 'གྲང་བ།', false, 2), ('C', 'ལྕི་བ།', true, 3), ('D', 'རྩུབ་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_82';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བད་ཀན་གྱི་འཇམ་པ་དང་འབྱར་བག་གཉིས་ཀྱི་གཉེན་པོ་འདི་ག་འདི་ཨིན་ན།', null, 'Rough is the antidote to soft and sticky. Source: Jorwa_mengi_ned PDF p.15 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_83', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'བསིལ་བ།', false, 1), ('B', 'སྣུམ་པ།', false, 2), ('C', 'ལྕི་བ།', false, 3), ('D', 'རྩུབ་པ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_83';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བད་ཀན་དང་མཁྲིས་པའི་སྣུམ་པ་གཉིས་ཀྱི་གཉེན་པོ་འདི་ག་འདི་ཨིན་ན།', null, 'The antidote to the oily quality of bad-kan and mkhris-pa is dry (skya-ba). Source: Jorwa_mengi_ned PDF p.15 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_84', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཡང་བ།', false, 1), ('B', 'སྐྱ་བ།', true, 2), ('C', 'ཚ་བ།', false, 3), ('D', 'ལྕི་བ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_84';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལྕི་བའི་ནུས་པ་ཅན་གྱི་རོ་གསུམ་འདི་ག་འདི་ཨིན་ན།', null, 'Salty, astringent and sweet are heavy, each later one heavier. Source: Jorwa_mengi_ned PDF p.15 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_85', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྐྱུར་བ་ ཚ་བ་ ཁ་བ།', false, 1), ('B', 'ལན་ཚྭ་ སྐྱུར་བ་ ཁ་བ།', false, 2), ('C', 'ལན་ཚྭ་ བསྐ་བ་ མངར་བ།', true, 3), ('D', 'ཚ་བ་ བསྐ་བ་ ཁ་བ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_85';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཚ་བ་དང་རྣོ་བའི་ནུས་པ་ཅན་གྱི་རོ་གསུམ་འདི་ག་འདི་ཨིན་ན།', null, 'Pungent, sour and salty are hot and sharp. Source: Jorwa_mengi_ned PDF p.15 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_86', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཚ་བ་ སྐྱུར་བ་ ལན་ཚྭ།', true, 1), ('B', 'ཁ་བ་ བསྐ་བ་ མངར་བ།', false, 2), ('C', 'ཁ་བ་ ཚ་བ་ བསྐ་བ།', false, 3), ('D', 'མངར་བ་ ལན་ཚྭ་ བསྐ་བ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_86';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཡང་ལ་རྩུབ་པའི་ནུས་པ་ཅན་གྱི་རོ་གསུམ་འདི་ག་འདི་ཨིན་ན།', null, 'Sour, pungent and bitter are light and rough. Source: Jorwa_mengi_ned PDF p.15 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_87', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'བསྐ་བ་ ཁ་བ་ མངར་བ།', false, 1), ('B', 'མངར་བ་ ལན་ཚྭ་ བསྐ་བ།', false, 2), ('C', 'ཚ་བ་ སྐྱུར་བ་ ལན་ཚྭ།', false, 3), ('D', 'སྐྱུར་བ་ ཚ་བ་ ཁ་བ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_87';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རོ་དང་ནུས་པ་མི་མཐུན་པའི་ཚེ་ ག་ཅི་འགྱུར་ག།', null, 'When they disagree, the later one (potency, then post-digestive taste) overpowers the earlier (taste). Source: Jorwa_mengi_ned PDF p.16 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_88', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གཉིས་ཀ་ཕན་ཚུན་མི་གནོན།', false, 1), ('B', 'ནུས་པས་རོ་ཟིལ་གྱིས་གནོན།', true, 2), ('C', 'གཉིས་ཀ་ཞུ་རྗེས་ལུ་ཟད།', false, 3), ('D', 'རོས་ནུས་པ་ཟིལ་གྱིས་གནོན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_88';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཀ་རཉྫ་འདི་ རོའི་ཐད་ལས་ བད་རླུང་སྐྱེད་རུང་ ཁོ་ལུ་ནུས་པ་ག་འདི་ཡོད་པའི་ཁར་ བད་རླུང་སེལ་ག།', null, 'Its warm potency overrides its bitter taste, so it pacifies bad-rlung. Source: Jorwa_mengi_ned PDF p.16 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_89', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རྟུལ་བ།', false, 1), ('B', 'བསིལ་བ།', false, 2), ('C', 'ལྕི་བ།', false, 3), ('D', 'དྲོ་བ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_89';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ངོ་བོ་རྫས་རེ་རེའི་སྨན་གྱི་དབྱེ་བ་ སྤྱིར་བཏང་ག་ཚད་དུ་བཤད་ག། (ཚྭ་མ་གཏོགས་)', null, 'Eight groups (nine with salts): precious, earth, stone, wood, herb, decoction, green herb and animal. Source: Jorwa_mengi_ned PDF p.16 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_90', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༧', false, 1), ('B', '༡༠', false, 2), ('C', '༦', false, 3), ('D', '༨', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_90';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྨན་གྱི་དབྱེ་བ་བརྒྱད་ནང་ མི་ཚུད་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Water medicine is not one of the eight groups. Source: Jorwa_mengi_ned PDF p.16 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_91', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཆུའི་སྨན།', true, 1), ('B', 'ཐང་སྨན།', false, 2), ('C', 'སྲོག་ཆགས་ཀྱི་སྨན།', false, 3), ('D', 'རྡོའི་སྨན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_91';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རིན་པོ་ཆེའི་སྨན་ནང་ ཚེ་རིང་བར་བྱེད་ཅིང་ དུག་སེལ་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Gold gives long life and removes poison. Source: Jorwa_mengi_ned PDF p.17 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_92', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གསེར།', true, 1), ('B', 'ཟངས།', false, 2), ('C', 'ལྕགས།', false, 3), ('D', 'དངུལ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_92';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'གསེར་འཐུངས་པས་ དུག་ཡན་ལག་ལུ་མི་ཆགས་པ་འདི་ དཔེ་ག་འདི་དང་འདྲ་ག།', null, 'The text compares it to water not clinging to a lotus petal. Source: Jorwa_mengi_ned PDF p.17 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_93', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ས་ལུ་ཆུ་ཆུད་པ།', false, 1), ('B', 'པདྨའི་འདབ་མ་ལུ་ཆུ་མི་ཆགས་པ།', true, 2), ('C', 'མེ་ལུ་ཤིང་བསྲེགས་པ།', false, 3), ('D', 'མཚོ་ལུ་ཆུ་འདྲེས་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_93';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'གསེར་གྱི་རོ་དང་ཞུ་རྗེས་ ག་འདི་ཨིན་ན།', null, 'Gold is astringent in taste and cool after digestion. Source: Jorwa_mengi_ned PDF p.17 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_94', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྐྱུར་བ་དང་ཚ་བ།', false, 1), ('B', 'ཚ་བ་དང་དྲོ་བ།', false, 2), ('C', 'མངར་བ་དང་ཚ་བ།', false, 3), ('D', 'བསྐ་བ་དང་བསིལ་བ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_94';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལྕགས་ཀྱིས་ ནད་ག་འདི་སེལ་ག།', null, 'Iron overcomes liver poison and eye disease (cataract). Source: Jorwa_mengi_ned PDF p.18 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_95', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རུས་ཚད་དང་འགྱིངས་པ།', false, 1), ('B', 'རྣག་སྐེམ་པ་དང་གློ་ཚད།', false, 2), ('C', 'མཆིན་དུག་དང་མིག་གི་སྐྱ་རྦབ།', true, 3), ('D', 'ཚེ་རིང་བ་དང་རྒས་སྲ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_95';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཟངས་ཀྱིས་ ནད་ག་འདི་སེལ་ག།', null, 'Copper dries pus and pacifies lung and liver heat. Source: Jorwa_mengi_ned PDF p.17 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_96', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མཆིན་དུག་དང་སྐྱ་རྦབ།', false, 1), ('B', 'རྣག་སྐེམ་པ་དང་གློ་མཆིན་ཚ་བ།', true, 2), ('C', 'ཀླད་པ་འཛག་པ་དང་དུག་ནད།', false, 3), ('D', 'ཚེ་རིང་བ་དང་དབྱིག་དུག', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_96';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཆུ་སེར་ནད་དང་རྣག་ཁྲག་སྐེམ་མི་རིན་པོ་ཆེ་འདི་ག་འདི་ཨིན་ན།', null, 'Silver dries serous fluid and pus-blood. Source: Jorwa_mengi_ned PDF p.17 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_97', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གསེར།', false, 1), ('B', 'གཡུ།', false, 2), ('C', 'ལྕགས།', false, 3), ('D', 'དངུལ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_97';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བཞུ་བའི་ཁམས་ཟེར་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Gold, silver, copper and iron are the meltable group. Source: Jorwa_mengi_ned PDF p.18 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_98', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གཡུ་ མུ་ཏིག་ དུང་ བྱུ་རུ', false, 1), ('B', 'ཟངས་ ལྕགས་ གཡུ་ དུང་།', false, 2), ('C', 'གསེར་ དངུལ་ ཟངས་ ལྕགས།', true, 3), ('D', 'གསེར་ དངུལ་ གཡུ་ མུ་ཏིག', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_98';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མི་བཞུ་བའི་ཁམས་ཟེར་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Turquoise and crystal types are called the non-meltable group. Source: Jorwa_mengi_ned PDF p.18 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_99', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གསེར་དང་དངུལ་གྱི་རིགས།', false, 1), ('B', 'གཡུ་དང་རྡོ་ཤེལ་གྱི་རིགས།', true, 2), ('C', 'ཟངས་དང་ལྕགས་ཀྱི་རིགས།', false, 3), ('D', 'ཤིང་དང་རྩྭའི་རིགས།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_99';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'གཡུས་ ནད་ག་འདི་སེལ་ག།', null, 'Turquoise removes poison and liver heat. Source: Jorwa_mengi_ned PDF p.18 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_100', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཆུ་སེར་དང་རྣག་ཁྲག', false, 1), ('B', 'རུས་ཚད་དང་འགྱིངས་པ།', false, 2), ('C', 'སྐྱ་རྦབ་དང་མིག་ནད།', false, 3), ('D', 'དུག་དང་མཆིན་པའི་ཚ་བ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_100';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རུས་ཚད་དང་འགྱིངས་པ་སེལ་མི་རིན་པོ་ཆེ་འདི་ག་འདི་ཨིན་ན།', null, 'Conch dries pus, opens swellings and removes bone heat. Source: Jorwa_mengi_ned PDF p.19 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_101', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གཡུ།', false, 1), ('B', 'མུ་ཏིག', false, 2), ('C', 'དུང་།', true, 3), ('D', 'བྱུ་རུ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_101';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བྱུ་རུས་ ཚད་པ་ག་འདི་སེལ་ག།', null, 'Coral overcomes liver heat, channel heat and poison heat. Source: Jorwa_mengi_ned PDF p.19 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_102', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རུས་ཚད་དང་གློ་ཚད།', false, 1), ('B', 'ཕོ་ཚད་དང་མཁལ་ཚད།', false, 2), ('C', 'སྙིང་ཚད་དང་མཆེར་ཚད།', false, 3), ('D', 'མཆིན་ཚད་ རྩ་ཚད་ དུག་ཚད།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_102';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མུ་ཏིག་གིས་ ག་འདི་གཅོད་ག།', null, 'Pearl stops leaking of the brain fluid and removes poison diseases. Source: Jorwa_mengi_ned PDF p.19 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_103', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'བཤང་བ་འཛག་པ།', false, 1), ('B', 'ཁྲག་འཛག་པ།', false, 2), ('C', 'གཅིན་འཛག་པ།', false, 3), ('D', 'ཀླད་པ་འཛག་པ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_103';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མཛེ་ནད་དང་དུག་ཆུ་སེར་སེལ་མི་རིན་པོ་ཆེ་འདི་ག་འདི་ཨིན་ན།', null, 'Mu-men (lapis-type stone) removes poison, serous fluid and leprosy. Source: Jorwa_mengi_ned PDF p.19 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_104', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'བྱུ་རུ།', false, 1), ('B', 'དུང་།', false, 2), ('C', 'གཡུ།', false, 3), ('D', 'མུ་མེན།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_104';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མདེའུ་ལ་སོགས་པ་ ཁོང་པར་སོང་བ་འབྱིན་མི་རྡོའི་སྨན་འདི་ག་འདི་ཨིན་ན།', null, 'Khab-len (magnet) draws out arrows and the like. Source: Jorwa_mengi_ned PDF p.21 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_105', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཁབ་ལེན།', true, 1), ('B', 'ཕག་མགོ།', false, 2), ('C', 'གངས་ཐིགས།', false, 3), ('D', 'མཉྫི་ར།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_105';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རུས་པ་སྦྱོར་ཞིང་ རྨེན་པ་གཅོད་པ་དང་ ཤའུ་སྐྱེད་མི་རྡོའི་སྨན་འདི་ག་འདི་ཨིན་ན།', null, 'Be-snabs joins bone, cuts boils and grows flesh. Source: Jorwa_mengi_ned PDF p.21 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_106', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཁབ་ལེན།', false, 1), ('B', 'དངུལ་རྡོ།', false, 2), ('C', 'གངས་ཐིགས།', false, 3), ('D', 'བེ་སྣབས།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_106';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མཆིན་པའི་ཚ་བ་སེལ་མི་རྡོའི་སྨན་འདི་ག་འདི་ཨིན་ན།', null, 'Gangs-thigs removes liver heat. Source: Jorwa_mengi_ned PDF p.20 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_107', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གངས་ཐིགས།', true, 1), ('B', 'བེ་སྣབས།', false, 2), ('C', 'ཕག་མགོ།', false, 3), ('D', 'ཁབ་ལེན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_107';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རུས་པའི་ཚད་པ་སེལ་མི་རྡོའི་སྨན་འདི་ག་འདི་ཨིན་ན།', null, 'Manjira removes bone heat. Source: Jorwa_mengi_ned PDF p.21 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_108', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གསེར་རྡོ།', false, 1), ('B', 'ཁབ་ལེན།', false, 2), ('C', 'གངས་ཐིགས།', false, 3), ('D', 'མཉྫི་ར།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_108';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'གསེར་རྡོ་དང་དངུལ་རྡོས་ ག་ཅི་བྱེད་ག།', null, 'Gold-stone and silver-stone draw out serous fluid. Source: Jorwa_mengi_ned PDF p.21 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_109', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཆུ་སེར་འདྲེན་པ།', true, 1), ('B', 'རུས་པ་སྦྱོར་བ།', false, 2), ('C', 'མདེའུ་འབྱིན་པ།', false, 3), ('D', 'ཀླད་པ་སྡོམ་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_109';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འཁྲུ་བ་གཅོད་ཅིང་ བད་ཀན་གྱི་ཚ་བ་སེལ་མི་རྡོའི་སྨན་འདི་ག་འདི་ཨིན་ན།', null, 'Cong-zhi (borax) stops diarrhoea and pacifies bad-kan heat. Source: Jorwa_mengi_ned PDF p.23 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_110', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རྡོ་ཐལ།', false, 1), ('B', 'མཚལ།', false, 2), ('C', 'ཅོང་ཞི།', true, 3), ('D', 'ཧ་ཤིག།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_110';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྡོ་ཐལ་གྱིས་ ག་འདི་གཅོད་ག།', null, 'Rdo-thal cuts knotted bad-kan in the stomach. Source: Jorwa_mengi_ned PDF p.23 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_111', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྐྱུག་པ།', false, 1), ('B', 'ཁྲག་འཛག་པ།', false, 2), ('C', 'ཕོ་བ་ནང་གི་བད་ཀན་འདྲིལ་བ།', true, 3), ('D', 'ཀླད་པ་འཛག་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_111';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྩ་ཁ་སྡོམ་པ་མ་གཏོགས་ རྩ་སྦྱོང་བའི་རྡོའི་སྨན་འདི་ག་འདི་ཨིན་ན།', null, 'Ha-shig cleanses the channels and helps wounds. Source: Jorwa_mengi_ned PDF p.23 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_112', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཅོང་ཞི།', false, 1), ('B', 'ཧ་ཤིག།', true, 2), ('C', 'ཁབ་ལེན།', false, 3), ('D', 'རྡོ་ཐལ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_112';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ས་སྨན་ནང་ གསེར་གྱི་བྱེ་མས་ ནད་ག་འདི་སེལ་ག།', null, 'Gold sand overcomes kidney disease and urine retention. Source: Jorwa_mengi_ned PDF p.24 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_113', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྙིང་ནད་དང་ཁྲག་ཚད།', false, 1), ('B', 'མཁལ་ནད་དང་ཆུ་འགགས་པ།', true, 2), ('C', 'གློ་ནད་དང་ཚད་པ།', false, 3), ('D', 'མཆིན་ནད་དང་གག་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_113';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མེས་ཚིག་པའི་རྨ་ལ་ཕན་ཞིང་ རྣག་ཁྲག་སྐེམ་མི་ས་སྨན་འདི་ག་འདི་ཨིན་ན།', null, 'Sindhura dries pus-blood and helps burn wounds. Source: Jorwa_mengi_ned PDF p.24 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_114', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཟེ་ཚྭ།', false, 1), ('B', 'བུལ་ཏོག།', false, 2), ('C', 'སིནྡྷུ་ར།', true, 3), ('D', 'བྲག་ཞུན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_114';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྡེའུ་དང་རྡོ་སྐྲན་བཤིག་མི་ས་སྨན་འདི་ག་འདི་ཨིན་ན།', null, 'Ze-tsha dissolves stones and kidney or bladder stones. Source: Jorwa_mengi_ned PDF p.24 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_115', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མུ་ཟི།', false, 1), ('B', 'ཡ་བཀྵ་ར།', false, 2), ('C', 'ཟེ་ཚྭ།', true, 3), ('D', 'བུལ་ཏོག།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_115';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ས་སྨན་ནང་ ཚད་པའི་ནད་ཀུན་ལུ་ཕན་ཞིང་ བཅུད་ལེན་གྱི་མཆོག་འགྱུར་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Brag-zhun (shilajit) helps all heat diseases and is the best for rejuvenation. Source: Jorwa_mengi_ned PDF p.25 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_116', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'བྲག་ཞུན།', true, 1), ('B', 'ཟེ་ཚྭ།', false, 2), ('C', 'མུ་ཟི།', false, 3), ('D', 'སིནྡྷུ་ར།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_116';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཤིང་སྨན་ལུ་ཡན་ལག་ ག་ཚད་ཡོད་ག།', null, 'Wood medicine has ten parts. Source: Jorwa_mengi_ned PDF p.26 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_117', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༥', false, 1), ('B', '༡༢', false, 2), ('C', '༡༠', true, 3), ('D', '༧', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_117';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྩི་སྨན་ ག་ཚད་ལས་འབྱུང་ག།', null, 'Herb medicine comes from three: grass, wood and animals. Source: Jorwa_mengi_ned PDF p.26 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_118', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༣ (རྩྭ་ ཤིང་ སྲོག་ཆགས།)', true, 1), ('B', '༥', false, 2), ('C', '༢', false, 3), ('D', '༤', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_118';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཐང་སྨན་ལུ་ཡན་ལག་ ག་ཚད་ཡོད་ག།', null, 'Decoction medicine has five parts: root, stem, leaf, flower and fruit. Source: Jorwa_mengi_ned PDF p.26 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_119', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༦', false, 1), ('B', '༤', false, 2), ('C', '༥', true, 3), ('D', '༣', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_119';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཐང་སྨན་གྱི་ཡན་ལག་ལྔ་ནང་ མི་ཚུད་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Bark is a part of wood medicine, not of the five parts of decoction medicine. Source: Jorwa_mengi_ned PDF p.26 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_120', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ལོ་མ།', false, 1), ('B', 'འབྲས་བུ།', false, 2), ('C', 'ཤུན་པ།', true, 3), ('D', 'མེ་ཏོག', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_120';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཙན་དན་དཀར་པོས་ ག་འདི་སེལ་ག།', null, 'White sandalwood overcomes disturbed heat of lung and heart. Source: Jorwa_mengi_ned PDF p.28 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_121', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཁྲག་གི་ཚད་པ།', false, 1), ('B', 'གློ་བ་དང་སྙིང་གི་འཁྲུགས་ཚད།', true, 2), ('C', 'མཁལ་མའི་ཚད་པ།', false, 3), ('D', 'རུས་པའི་ཚད་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_121';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཁྲག་གི་ཚད་པ་སེལ་མི་ཙན་དན་འདི་ག་འདི་ཨིན་ན།', null, 'Red sandalwood removes blood heat. Source: Jorwa_mengi_ned PDF p.28 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_122', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཨུཏྤལ།', false, 1), ('B', 'ཙན་དན་དམར་པོ།', true, 2), ('C', 'སྟབ་སེང་།', false, 3), ('D', 'ཙན་དན་དཀར་པོ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_122';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྙིང་དང་སྲོག་རྩའི་ཚ་བ་སེལ་མི་ཤིང་སྨན་འདི་ག་འདི་ཨིན་ན།', null, 'Agarwood removes heat of the heart and the life channel. Source: Jorwa_mengi_ned PDF p.28 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_123', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སུག་སྨེལ།', false, 1), ('B', 'ཅུ་གང་།', false, 2), ('C', 'ཨ་ག་རུ།', true, 3), ('D', 'ཀ་ཀོ་ལ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_123';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རིམས་དུག་དང་མཆིན་ཚད་སྣོད་ཚད་སེལ་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Gi-wam (bezoar) overcomes epidemic poison, liver heat and vessel heat. Source: Jorwa_mengi_ned PDF p.29 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_124', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཛཱ་ཏི།', false, 1), ('B', 'གི་ཝཾ།', true, 2), ('C', 'གླ་རྩི།', false, 3), ('D', 'གུར་ཀུམ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_124';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'གློ་བའི་ནད་ཀུན་སེལ་ཞིང་ རྨ་ཚད་གཅོག་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Chu-gang (bamboo manna) overcomes all lung diseases and wound heat. Source: Jorwa_mengi_ned PDF p.29 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_125', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སུག་སྨེལ།', false, 1), ('B', 'ཅུ་གང་།', true, 2), ('C', 'གུར་ཀུམ།', false, 3), ('D', 'ཙན་དན་དམར་པོ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_125';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མཆིན་པའི་ནད་ཀུན་སེལ་ཞིང་ རྩ་ཁ་སྡོམ་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Saffron overcomes all liver diseases and closes the channel mouths. Source: Jorwa_mengi_ned PDF p.29 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_126', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གུར་ཀུམ།', true, 1), ('B', 'ཅུ་གང་།', false, 2), ('C', 'ལི་ཤི།', false, 3), ('D', 'ཛཱ་ཏི།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_126';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མཁལ་མའི་ནད་དང་གྲང་བ་སེལ་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Cardamom (sug-smel) overcomes kidney disease and cold. Source: Jorwa_mengi_ned PDF p.29 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_127', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཙན་དན་དཀར་པོ།', false, 1), ('B', 'ཅུ་གང་།', false, 2), ('C', 'སུག་སྨེལ།', true, 3), ('D', 'གུར་ཀུམ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_127';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རླུང་འཇོམས་ཤིང་ སྙིང་གི་ནད་སེལ་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Nutmeg (dza-ti) subdues rlung and heart disease. Source: Jorwa_mengi_ned PDF p.30 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_128', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གླ་རྩི།', false, 1), ('B', 'ལི་ཤི།', false, 2), ('C', 'ཛཱ་ཏི།', true, 3), ('D', 'ཀ་ཀོ་ལ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_128';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྲོག་རྩའི་ནད་དང་ གྲང་རླུང་སྐད་འགགས་སེལ་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Li-shi overcomes life-channel disease and cold rlung. Source: Jorwa_mengi_ned PDF p.30 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_129', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ལི་ཤི།', true, 1), ('B', 'ཀ་ཀོ་ལ།', false, 2), ('C', 'ཟི་ར་དཀར་པོ།', false, 3), ('D', 'ཅུ་གང་།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_129';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཕོ་བ་དང་མཆེར་པའི་གྲང་བ་སེལ་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Ka-ko-la overcomes cold of the stomach and spleen. Source: Jorwa_mengi_ned PDF p.30 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_130', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཀ་ཀོ་ལ།', true, 1), ('B', 'གི་ཝཾ།', false, 2), ('C', 'ཨུཏྤལ།', false, 3), ('D', 'ཙན་དན་དཀར་པོ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_130';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'དུག་དང་སྲིན་བུ་ མཁལ་མཆིན་གྱི་ནད་སེལ་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Musk (gla-rtsi) overcomes poison, worms, kidney and liver diseases. Source: Jorwa_mengi_ned PDF p.30 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_131', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཨུཏྤལ།', false, 1), ('B', 'གླ་རྩི།', true, 2), ('C', 'ཟི་ར་དཀར་པོ།', false, 3), ('D', 'དོམ་མཁྲིས།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_131';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྩ་ཁ་སྡོམ་ཞིང་ རུལ་གཅོད་པ་དང་ ཤའུ་སྐྱེད་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Bear bile closes the channel mouths, cuts decay and grows flesh. Source: Jorwa_mengi_ned PDF p.30 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_132', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཨུཏྤལ།', false, 1), ('B', 'ཟི་ར་དཀར་པོ།', false, 2), ('C', 'དོམ་མཁྲིས།', true, 3), ('D', 'གླ་རྩི།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_132';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'གློ་བ་དང་མཆིན་པའི་ཚད་པ་མ་ལུས་པ་སེལ་མི་མེ་ཏོག་འདི་ག་འདི་ཨིན་ན།', null, 'Utpala (blue lotus) overcomes all lung and liver heat. Source: Jorwa_mengi_ned PDF p.30 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_133', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སོ་མ་ར་ཛ།', false, 1), ('B', 'གསེར་གྱི་མེ་ཏོག།', false, 2), ('C', 'ཨུཏྤལ།', true, 3), ('D', 'ལ་ལ་ཕུད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_133';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཟི་ར་དཀར་པོས་ ག་འདི་སེལ་ག།', null, 'White cumin overcomes lung heat. Source: Jorwa_mengi_ned PDF p.31 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_134', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གློ་བའི་ཚད་པ།', true, 1), ('B', 'མཁལ་མའི་ཚད་པ།', false, 2), ('C', 'རྩའི་ཚད་པ།', false, 3), ('D', 'རུས་པའི་ཚད་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_134';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཕོ་བའི་ནད་གྲང་བ་སེལ་མི་འདི་ག་འདི་ཨིན་ན།', null, 'La-la-phud overcomes cold stomach disease. Source: Jorwa_mengi_ned PDF p.31 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_135', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཨུཏྤལ།', false, 1), ('B', 'ལ་ལ་ཕུད།', true, 2), ('C', 'ཙན་དན་དམར་པོ།', false, 3), ('D', 'ཟི་ར་དཀར་པོ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_135';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལྤགས་པའི་ནད་དང་ཆུ་སེར་སེལ་མི་འདི་ག་འདི་ཨིན་ན།', null, 'So-ma-ra-dza overcomes skin disease and serous fluid. Source: Jorwa_mengi_ned PDF p.31 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_136', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཛཱ་ཏི།', false, 1), ('B', 'ཀ་ཀོ་ལ།', false, 2), ('C', 'སོ་མ་ར་ཛ།', true, 3), ('D', 'ལི་ཤི།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_136';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མཁྲིས་པ་སེལ་ཞིང་ ཚ་བའི་འཁྲུ་བ་གཅོད་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Dug-mo-nyung pacifies mkhris-pa and stops hot diarrhoea. Source: Jorwa_mengi_ned PDF p.32 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_137', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'དུག་མོ་ཉུང་།', true, 1), ('B', 'རྒུན་འབྲུམ།', false, 2), ('C', 'འུ་སུ།', false, 3), ('D', 'སྟར་བུ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_137';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'གློ་བའི་ནད་སེལ་ཞིང་ ཚད་པ་སྦྱོང་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Grape/raisin (rgun-''brum) overcomes lung disease and clears heat. Source: Jorwa_mengi_ned PDF p.32 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_138', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སེ་འབྲུ།', false, 1), ('B', 'བསེ་ཡབ།', false, 2), ('C', 'འུ་སུ།', false, 3), ('D', 'རྒུན་འབྲུམ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_138';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཕོ་བའི་བད་ཀན་གྱི་ཚ་བ་སེལ་མི་འདི་ག་འདི་ཨིན་ན།', null, '''U-su overcomes bad-kan heat of the stomach. Source: Jorwa_mengi_ned PDF p.32 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_139', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྟར་བུ།', false, 1), ('B', 'རྒུན་འབྲུམ།', false, 2), ('C', 'འུ་སུ།', true, 3), ('D', 'ཙན་དན་དམར་པོ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_139';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'གློ་བ་བརྐོ་ཞིང་ ཁྲག་འཇུ་བ་དང་བད་ཀན་གཅོད་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Star-bu clears the lungs, digests blood and cuts bad-kan. Source: Jorwa_mengi_ned PDF p.33 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_140', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'འུ་སུ།', false, 1), ('B', 'བསེ་ཡབ།', false, 2), ('C', 'དུག་མོ་ཉུང་།', false, 3), ('D', 'སྟར་བུ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_140';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཕོ་བའི་ནད་རྣམས་མ་ལུས་པར་སེལ་ཞིང་ མེ་དྲོད་སྐྱེད་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Se-''bru overcomes stomach diseases and kindles warmth. Source: Jorwa_mengi_ned PDF p.33 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_141', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཟི་ར་དཀར་པོ།', false, 1), ('B', 'དུག་མོ་ཉུང་།', false, 2), ('C', 'རྒུན་འབྲུམ།', false, 3), ('D', 'སེ་འབྲུ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_141';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བད་ཀན་གྱི་གྲང་བ་སེལ་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Na-le-sham overcomes bad-kan cold. Source: Jorwa_mengi_ned PDF p.33 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_142', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཨུཏྤལ།', false, 1), ('B', 'ཙན་དན་དམར་པོ།', false, 2), ('C', 'ན་ལེ་ཤམ།', true, 3), ('D', 'རྒུན་འབྲུམ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_142';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'གྲང་བའི་ནད་མ་ལུས་པ་སེལ་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Long pepper overcomes all cold diseases. Source: Jorwa_mengi_ned PDF p.33 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_143', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'པི་པི་ལིང་།', true, 1), ('B', 'ཨུཏྤལ།', false, 2), ('C', 'ཙན་དན་དཀར་པོ།', false, 3), ('D', 'དུག་མོ་ཉུང་།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_143';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྟོབས་མེ་དང་འདྲ་བའི་ དྲོད་སྐྱེད་མི་ཤིང་སྨན་འདི་ག་འདི་ཨིན་ན།', null, 'Tsi-tra-ka is as strong as fire and kindles warmth; it also helps haemorrhoids, worms and leprosy. Source: Jorwa_mengi_ned PDF p.34 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_144', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཨུཏྤལ།', false, 1), ('B', 'ཙི་ཏྲ་ཀ།', true, 2), ('C', 'དུག་མོ་ཉུང་།', false, 3), ('D', 'ཙན་དན་དམར་པོ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_144';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཕོ་བ་དང་མཆིན་པའི་གྲང་རླུང་སེལ་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Shing-tsha overcomes cold rlung of the stomach and liver. Source: Jorwa_mengi_ned PDF p.34 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_145', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཤིང་ཚ།', true, 1), ('B', 'གི་ཝཾ།', false, 2), ('C', 'ཙན་དན་དཀར་པོ།', false, 3), ('D', 'ཨུཏྤལ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_145';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཕོ་བའི་མེ་དྲོད་སྐྱེད་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Karanja kindles the warmth of the stomach. Source: Jorwa_mengi_ned PDF p.34 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_146', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཙན་དན་དམར་པོ།', false, 1), ('B', 'ཨུཏྤལ།', false, 2), ('C', 'དུག་མོ་ཉུང་།', false, 3), ('D', 'ཀ་རཉྫ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_146';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྲིན་འཇོམས་ཞིང་ གྲང་ནད་དང་སྙིང་རླུང་སེལ་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Shing-kun overcomes worms, cold disease and heart rlung. Source: Jorwa_mengi_ned PDF p.34 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_147', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཤིང་ཀུན།', true, 1), ('B', 'ཙན་དན་དམར་པོ།', false, 2), ('C', 'ཟི་ར་དཀར་པོ།', false, 3), ('D', 'ཨུཏྤལ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_147';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ས་གདོན་དང་ལྷོག་པ་གཉན་གཟེར་འཇོམས་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Guggul overcomes earth spirits, relapsing fever and sharp-pain diseases. Source: Jorwa_mengi_ned PDF p.36 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_148', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གུ་གུལ།', true, 1), ('B', 'སྤོས་དཀར།', false, 2), ('C', 'རྒྱ་ཚྭ།', false, 3), ('D', 'ཤེལ་ཏ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_148';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལྷ་བ་དང་རུས་པའི་བར་གྱི་ཆུ་སེར་ཟིན་ནས་བཙོན་དུ་འཛིན་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Shel-ta holds the serous fluid between the sinews and bones. Source: Jorwa_mengi_ned PDF p.36 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_149', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཀ་ཀོ་ལ།', false, 1), ('B', 'ཤེལ་ཏ།', true, 2), ('C', 'གུ་གུལ།', false, 3), ('D', 'སྤོས་དཀར།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_149';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཨ་རུ་རའི་རོ་ ལན་ཚྭ་མ་གཏོགས་ ག་ཚད་ལྡན་ག།', null, 'A-ru-ra has all tastes except salty, that is five. Source: Jorwa_mengi_ned PDF p.27 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_150', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༤', false, 1), ('B', '༦', false, 2), ('C', '༥', true, 3), ('D', '༣', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_150';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཨ་རུ་རས་ ནད་ག་འདི་ཀུན་འཇོམས་ག།', null, 'A-ru-ra overcomes all diseases arising from rlung, mkhris-pa and bad-kan. Source: Jorwa_mengi_ned PDF p.27 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_151', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རླུང་གི་ནད་རྐྱང་པ།', false, 1), ('B', 'བད་ཀན་གྱི་ནད་རྐྱང་པ།', false, 2), ('C', 'མཁྲིས་པའི་ནད་རྐྱང་པ།', false, 3), ('D', 'རླུང་མཁྲིས་བད་ཀན་ལས་གྱུར་པའི་ནད་ཀུན།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_151';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཨ་རུ་རའི་རིགས་རགས་པར་ ག་ཚད་དུ་བཤད་ག།', null, 'Five main kinds: rnam-rgyal, ''jigs-med, bdud-rtsi, ''phel-byed and skem-po. Source: Jorwa_mengi_ned PDF p.38 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_152', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༣', false, 1), ('B', '༦', false, 2), ('C', '༥', true, 3), ('D', '༡༠', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_152';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཨ་རུ་རའི་རིགས་ལྔ་ནང་ མི་ཚུད་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Skyu-ru-ra is a separate fruit of the three fruits, not one of the five kinds of a-ru-ra. Source: Jorwa_mengi_ned PDF p.38 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_153', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རྣམ་རྒྱལ།', false, 1), ('B', 'བདུད་རྩི།', false, 2), ('C', 'སྐྱུ་རུ་ར།', true, 3), ('D', 'འཇིགས་མེད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_153';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཟུར་ལྔ་ཡོད་པའི་ནག་པོ་ཨ་རུ་ར་འདི་ གང་ལུ་བསྔགས་ག།', null, '''Jigs-med (five-angled, black) is praised for eye disease and spirit harm. Source: Jorwa_mengi_ned PDF p.38 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_154', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རྨ་ནད།', false, 1), ('B', 'མིག་ནད་དང་གདོན་རིགས།', true, 2), ('C', 'ལུས་སྐེམ་པོ་ལུ་ཤ་འཕེལ་བ།', false, 3), ('D', 'བྱིས་པའི་མཁྲིས་ནད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_154';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལུས་སྐེམ་པོ་རྣམས་ལུ་ ཤ་འཕེལ་བར་བྱེད་མི་ཨ་རུ་ར་འདི་ག་འདི་ཨིན་ན།', null, 'Bdud-rtsi is thick and yellow and makes thin people gain flesh. Source: Jorwa_mengi_ned PDF p.38 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_155', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'འཇིགས་མེད།', false, 1), ('B', 'སྐེམ་པོ།', false, 2), ('C', 'འཕེལ་བྱེད།', false, 3), ('D', 'བདུད་རྩི།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_155';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཟླུམ་པོ་བུམ་པ་འདྲ་བའི་ཨ་རུ་ར་ གང་ལུ་བསྔགས་ག།', null, '''Phel-byed, round like a pot, is praised for wounds. Source: Jorwa_mengi_ned PDF p.38 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_156', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མིག་ནད།', false, 1), ('B', 'ལུས་སྐེམ་པོ།', false, 2), ('C', 'བྱིས་པའི་མཁྲིས་ནད།', false, 3), ('D', 'རྨའི་རིགས།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_156';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བྱིས་པའི་མཁྲིས་ནད་སེལ་མི་ཨ་རུ་ར་འདི་ག་འདི་ཨིན་ན།', null, 'Skem-po is thin and wrinkled and overcomes mkhris disease of children. Source: Jorwa_mengi_ned PDF p.39 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_157', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྐེམ་པོ།', true, 1), ('B', 'འཕེལ་བྱེད།', false, 2), ('C', 'བདུད་རྩི།', false, 3), ('D', 'འཇིགས་མེད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_157';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བད་མཁྲིས་དང་ཆུ་སེར་སེལ་མི་ འབྲས་བུ་གསུམ་ནང་གི་འདི་ག་འདི་ཨིན་ན།', null, 'Ba-ru-ra overcomes bad-kan, mkhris-pa and serous fluid. Source: Jorwa_mengi_ned PDF p.27 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_158', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཀ་ཀོ་ལ།', false, 1), ('B', 'ཛཱ་ཏི།', false, 2), ('C', 'སུག་སྨེལ།', false, 3), ('D', 'བ་རུ་ར།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_158';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བད་མཁྲིས་དང་ཁྲག་ནད་སེལ་མི་ འབྲས་བུ་གསུམ་ནང་གི་འདི་ག་འདི་ཨིན་ན།', null, 'Skyu-ru-ra overcomes bad-kan, mkhris-pa and blood disease. Source: Jorwa_mengi_ned PDF p.27 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_159', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སུག་སྨེལ།', false, 1), ('B', 'ཀ་ཀོ་ལ།', false, 2), ('C', 'ཛཱ་ཏི།', false, 3), ('D', 'སྐྱུ་རུ་ར།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_159';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྙིང་ཚད་སེལ་མི་ཞོ་ཤ་འདི་ག་འདི་ཨིན་ན།', null, 'Snying-zho-sha overcomes heart heat. Source: Jorwa_mengi_ned PDF p.39 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_160', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྙིང་ཞོ་ཤ།', true, 1), ('B', 'ཨ་འབྲས།', false, 2), ('C', 'མཁལ་མ་ཞོ་ཤ།', false, 3), ('D', 'གླ་གོར་ཞོ་ཤ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_160';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མཆེར་པའི་ཚད་པ་སེལ་མི་ཞོ་ཤ་འདི་ག་འདི་ཨིན་ན།', null, 'Gla-gor-zho-sha overcomes spleen heat; kidney zho-sha overcomes kidney heat. Source: Jorwa_mengi_ned PDF p.39 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_161', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མཁལ་མ་ཞོ་ཤ།', false, 1), ('B', 'གླ་གོར་ཞོ་ཤ།', true, 2), ('C', 'སྙིང་ཞོ་ཤ།', false, 3), ('D', 'ཨ་འབྲས།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_161';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཨ་འབྲས་ སྲ་འབྲས་ འཇམ་འབྲས་གསུམ་གྱིས་ ནད་ག་འདི་སེལ་ག།', null, 'These three overcome kidney disease. Source: Jorwa_mengi_ned PDF p.27 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_162', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མཁལ་མའི་ནད།', true, 1), ('B', 'གློ་བའི་ནད།', false, 2), ('C', 'མཆིན་པའི་ནད།', false, 3), ('D', 'སྙིང་གི་ནད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_162';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བོང་ང་ནག་པོ་འདི་ ག་འདི་ཨིན་ན།', null, 'Black bong-nga is both medicine and poison. Source: Jorwa_mengi_ned PDF p.42 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_163', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྨན་རྐྱང་པ།', false, 1), ('B', 'དུག་རྐྱང་པ།', false, 2), ('C', 'སྨན་ཡང་ཨིན་ དུག་ཡང་ཨིན།', true, 3), ('D', 'སྨན་ཡང་མིན་ དུག་ཡང་མིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_163';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བོང་ང་རིགས་བཞི་ལས་ སྨན་རྐྱང་པ་ཨིན་མི་ ག་ཚད་ཡོད་ག།', null, 'White, red and yellow are medicines; black is both medicine and poison. Source: Jorwa_mengi_ned PDF p.42 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_164', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༤', false, 1), ('B', '༢', false, 2), ('C', '༣', true, 3), ('D', '༡', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_164';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བོང་ང་དཀར་པོས་ ག་འདི་སེལ་ག།', null, 'White bong-nga overcomes epidemic poison and mkhris heat. Source: Jorwa_mengi_ned PDF p.42 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_165', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྐྱ་རྦབ་དང་མིག་ནད།', false, 1), ('B', 'ཁུ་བ་ཟད་པ་དང་འདར་བ།', false, 2), ('C', 'རྣག་ཁྲག་དང་ཆུ་སེར།', false, 3), ('D', 'རིམས་དུག་དང་མཁྲིས་ཚད།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_165';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཤིང་སྨན་ནང་ ནད་ཀུན་སེལ་ཞིང་ བཅུད་ལེན་རྣམས་ཀྱི་མཆོག་ཏུ་བརྗོད་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Sle-tres is called the best of rejuvenating medicines. Source: Jorwa_mengi_ned PDF p.43 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_166', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སླེ་ཏྲེས།', true, 1), ('B', 'ག་དུར།', false, 2), ('C', 'ཏིག་ཏ།', false, 3), ('D', 'བ་ཤ་ཀ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_166';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མཁྲིས་པའི་ཚད་པ་མ་ལུས་པ་སེལ་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Tig-ta overcomes all mkhris heat. Source: Jorwa_mengi_ned PDF p.43 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_167', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'བ་ཤ་ཀ།', false, 1), ('B', 'ཏིག་ཏ།', true, 2), ('C', 'བ་ལེ་ཀ།', false, 3), ('D', 'ག་དུར།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_167';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཁྲག་གི་ཚད་པ་མ་ལུས་པ་སེལ་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Ba-sha-ka overcomes all blood heat. Source: Jorwa_mengi_ned PDF p.43 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_168', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'བ་ཤ་ཀ།', true, 1), ('B', 'ཏིག་ཏ།', false, 2), ('C', 'བ་ལེ་ཀ།', false, 3), ('D', 'ག་དུར།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_168';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རུས་པ་ཆག་པ་སྦྱོར་ཞིང་ རུས་ཚད་སེལ་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Stab-seng joins broken bones and removes bone heat. Source: Jorwa_mengi_ned PDF p.44 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_169', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྒྲོན་ཤིང་།', false, 1), ('B', 'སྐྱེར་པ།', false, 2), ('C', 'སེང་ལྡེང་།', false, 3), ('D', 'སྟབ་སེང་།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_169';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བད་རླུང་དང་ཆུ་སེར་གྲང་བ་སེལ་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Sgron-shing overcomes bad-rlung and cold serous fluid. Source: Jorwa_mengi_ned PDF p.44 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_170', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྒྲོན་ཤིང་།', true, 1), ('B', 'སྟབ་སེང་།', false, 2), ('C', 'སེང་ལྡེང་།', false, 3), ('D', 'སྐྱེར་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_170';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཁྲག་དང་ཆུ་སེར་སྐེམ་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Seng-ldeng dries blood and serous fluid. Source: Jorwa_mengi_ned PDF p.45 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_171', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སོ་ཆ།', false, 1), ('B', 'སེང་ལྡེང་།', true, 2), ('C', 'སྒྲོན་ཤིང་།', false, 3), ('D', 'སྟབ་སེང་།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_171';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྐྱུགས་སྨན་ཀུན་གྱི་གཙོ་བོ་ཨིན་མི་འདི་ག་འདི་ཨིན་ན།', null, 'So-cha is the chief of all emetic medicines. Source: Jorwa_mengi_ned PDF p.45 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_172', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སེང་ལྡེང་།', false, 1), ('B', 'དོང་ག།', false, 2), ('C', 'དན་རོག', false, 3), ('D', 'སོ་ཆ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_172';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མཆིན་ནད་སེལ་ཞིང་ འཇམ་པོར་འཁྲུ་བར་བྱེད་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Dong-ga overcomes liver disease and purges gently. Source: Jorwa_mengi_ned PDF p.27 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_173', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སོ་ཆ།', false, 1), ('B', 'ཏིག་ཏ།', false, 2), ('C', 'དོང་ག།', true, 3), ('D', 'སེང་ལྡེང་།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_173';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལྦ་བའི་ནད་འཇོམས་མི་ཚྭ་འདི་ག་འདི་ཨིན་ན།', null, 'Lba-tsha overcomes goitre. Source: Jorwa_mengi_ned PDF p.27 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_174', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མཛེ་ཚྭ།', false, 1), ('B', 'ལྦ་ཚྭ།', true, 2), ('C', 'ཐལ་ཚྭ།', false, 3), ('D', 'རྒྱ་ཚྭ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_174';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'དུག་དང་སྲིན་བུ་གསོད་ཅིང་ ཆུ་འགགས་འབིགས་མི་ཚྭ་འདི་ག་འདི་ཨིན་ན།', null, 'Rgya-tsha kills poison and worms and opens urine retention. Source: Jorwa_mengi_ned PDF p.27 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_175', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མཛེ་ཚྭ།', false, 1), ('B', 'རྒྱམ་ཚྭ།', false, 2), ('C', 'རྒྱ་ཚྭ།', true, 3), ('D', 'ལྦ་ཚྭ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_175';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བད་རླུང་དང་མ་ཞུ་བའི་གྲང་བ་སེལ་མི་ཚྭ་འདི་ག་འདི་ཨིན་ན།', null, 'Rgyam-tsha overcomes bad-rlung and cold indigestion. Source: Jorwa_mengi_ned PDF p.27 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_176', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མཛེ་ཚྭ།', false, 1), ('B', 'ར་ཚྭ།', false, 2), ('C', 'རྒྱམ་ཚྭ།', true, 3), ('D', 'ལྦ་ཚྭ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_176';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཁ་རུ་ཚྭ་དང་ཙབས་རུ་ཚྭ་གཉིས་ཀྱིས་ ག་ཅི་བྱེད་ག།', null, 'Kha-ru-tsha and tsabs-ru-tsha give warmth and overcome swelling and bad-rlung. Source: Jorwa_mengi_ned PDF p.27 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6_177', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རྨ་འདྲུབ་ཅིང་ ཁྲག་འཇུ།', false, 1), ('B', 'ལྦ་བ་འཇོམས།', false, 2), ('C', 'དྲོད་སྐྱེད་ཅིང་ འགྱིངས་པ་དང་བད་རླུང་འཇོམས།', true, 3), ('D', 'ཁྲག་འཇུ་ཞིང་ རྨའི་ཆུ་སེར་འདྲེན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6_177';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'སྨན་གྱི་ནུས་པ་བརྒྱད་ཀྱི་མིང་དང་ དེ་རེ་རེས་ཉེས་པ་ག་འདི་སེལ་ག་འཁོད། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): ལྕི། སྣུམ། བསིལ། རྟུལ། ཡང་། རྩུབ། ཚ། རྣོ། ལྕི་བ་དང་སྣུམ་པས་རླུང་། བསིལ་བ་དང་རྟུལ་བས་མཁྲིས་པ། རྩུབ་ཚ་རྣོ་ཡང་བཞིས་བད་ཀན་སེལ། (PDF p.13) (Source: Jorwa_mengi_ned PDF pp.3-45.)', null, '[{"point": "Answer marked by a Drungtsho against the textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD6_1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD6_1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD6_1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD6_1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'རོ་དྲུག་གི་མིང་དང་ རེ་རེ་འབྱུང་བ་ག་གཉིས་ཤས་ཆེ་བ་ལས་སྐྱེས་ཚུལ་བྲིས། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): མངར་བ་ས་ཆུ། སྐྱུར་བ་མེ་ས། ལན་ཚྭ་ཆུ་མེ། ཁ་བ་ཆུ་རླུང་། ཚ་བ་མེ་རླུང་། བསྐ་བ་ས་རླུང་། (PDF p.3) (Source: Jorwa_mengi_ned PDF pp.3-45.)', null, '[{"point": "Answer marked by a Drungtsho against the textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD6_2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD6_2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD6_2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD6_2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'རོ་དྲུག་གིས་ ཉེས་པ་གསུམ་སེལ་ཚུལ་བྲིས། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): མངར་སྐྱུར་ལན་ཚྭ་ཚ་བའི་རོ་བཞིས་རླུང་སེལ། ཁ་མངར་བསྐ་གསུམ་གྱིས་མཁྲིས་པ་སེལ། ཚ་སྐྱུར་ལན་ཚྭ་གསུམ་གྱིས་བད་ཀན་སེལ། (PDF p.9) (Source: Jorwa_mengi_ned PDF pp.3-45.)', null, '[{"point": "Answer marked by a Drungtsho against the textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD6_3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD6_3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD6_3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD6_3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'ཞུ་རྗེས་གསུམ་གྱི་མིང་དང་ དེ་རེ་རེ་རོ་ག་འདི་ཟོས་པའི་རྗེས་ལས་འབྱུང་ཚུལ་བྲིས། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): མངར་བ་དང་ལན་ཚྭ་ཟོས་པས་ཞུ་རྗེས་མངར་བ། སྐྱུར་བས་སྐྱུར་བ། ཁ་བ་ཚ་བ་བསྐ་བ་གསུམ་གྱིས་ཁ་བ། ཞུ་རྗེས་མངར་བས་རླུང་མཁྲིས། སྐྱུར་བས་བད་རླུང་། ཁ་བས་བད་མཁྲིས་སེལ། (PDF p.12) (Source: Jorwa_mengi_ned PDF pp.3-45.)', null, '[{"point": "Answer marked by a Drungtsho against the textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD6_4', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD6_4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD6_4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD6_4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'ནད་ཀྱི་མཚན་ཉིད་ཉི་ཤུ་པོ་ ཉེས་པ་རེ་རེར་ག་ཚད་ཡོད་པ་དང་ རླུང་གི་མཚན་ཉིད་བྲིས། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): རླུང་དྲུག མཁྲིས་པ་བདུན བད་ཀན་བདུན། རླུང་གི་མཚན་ཉིད་རྩུབ། ཡང་། གྲང་། ཕྲ། སྲ། གཡོ། (PDF p.15) (Source: Jorwa_mengi_ned PDF pp.3-45.)', null, '[{"point": "Answer marked by a Drungtsho against the textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD6_5', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD6_5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD6_5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD6_5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'རོ་དྲུག་པོ་ བསྟེན་དྲགས་པའི་སྐྱོན་ ཞིབ་ཆ་གསུམ་བྲིས། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): མངར་བས་བད་ཀན་ཚིལ། སྐྱུར་བས་ཁྲག་མཁྲིས། ལན་ཚྭས་སྐྲ་འབྱི་སྐྲ་དཀར། ཚ་བས་ཁུ་བ་དང་སྟོབས་ཟད། བསྐ་བས་བཤང་བ་སྲི་བ་དང་ལྟོ་སྦོ། ཁ་བས་ལུས་ཟུངས་འཛད། (PDF pp.9-11) (Source: Jorwa_mengi_ned PDF pp.3-45.)', null, '[{"point": "Answer marked by a Drungtsho against the textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD6_6', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD6_6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD6_6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD6_6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'ཨ་རུ་རའི་ཁྱད་ཆོས་དང་ རིགས་ལྔའི་མིང་དང་རེ་རེའི་ནུས་པ་བྲིས། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): ཨ་རུ་རས་ལན་ཚྭ་མ་གཏོགས་རོ་ལྔ་ལྡན། རླུང་མཁྲིས་བད་ཀན་གྱི་ནད་ཀུན་སེལ། རིགས་ལྔ། རྣམ་རྒྱལ། འཇིགས་མེད་མིག་ནད་གདོན། བདུད་རྩི་ལུས་ཤ་འཕེལ། འཕེལ་བྱེད་རྨ། སྐེམ་པོ་བྱིས་པའི་མཁྲིས་ནད། (PDF pp.27, 38-39) (Source: Jorwa_mengi_ned PDF pp.3-45.)', null, '[{"point": "Answer marked by a Drungtsho against the textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD6_7', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD6_7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD6_7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD6_7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'སྨན་གྱི་དབྱེ་བ་བརྒྱད་བཀོད་ཞིནམ་ལས་ རིན་པོ་ཆེའི་སྨན་གཉིས་ཀྱི་ནུས་པ་བྲིས། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): རིན་པོ་ཆེ། ས། རྡོ། ཤིང་། རྩི། ཐང་། སྔོ། སྲོག་ཆགས། ཚྭ་དང་བཅས་དགུ། གསེར་ཚེ་རིང་དུག་སེལ། དངུལ་ཆུ་སེར་རྣག་ཁྲག་སྐེམ། ལྕགས་མཆིན་དུག་སྐྱ་རྦབ། (PDF pp.16-18) (Source: Jorwa_mengi_ned PDF pp.3-45.)', null, '[{"point": "Answer marked by a Drungtsho against the textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 6", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD6_8', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD6_8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD6_8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD6_8';
commit;

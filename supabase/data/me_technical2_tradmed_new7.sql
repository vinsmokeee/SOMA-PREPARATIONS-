-- ME Paper II (Technical, Traditional Medicine): new questions, batch 7: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'general-subject-knowledge'), 'traditional-medicine-general-subject-knowledge', 'Traditional Medicine: general subject knowledge' on conflict (subject_id, slug) do nothing;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རོ་གཉིས་སྦྱར་བའི་སྦྱོར་བ་ཁྱོན་བསྡོམས་ག་ཚད་ཨིན་ན།', null, 'Two-taste combinations total 15 (sweet 5, sour 4, salty 3, bitter 2, hot 1). Source: Jorwa_mengi_ned PDF p.85 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༦', false, 1), ('B', '༢༠', false, 2), ('C', '༡༥', true, 3), ('D', '༡༠', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རོ་གསུམ་སྦྱར་བའི་སྦྱོར་བ་ཁྱོན་བསྡོམས་ག་ཚད་ཨིན་ན།', null, 'Three-taste combinations total 20 (sweet 10, sour 6, salty 3, bitter 1). Source: Jorwa_mengi_ned PDF p.86 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༡༥', false, 1), ('B', '༦', false, 2), ('C', '༡༠', false, 3), ('D', '༢༠', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རོ་བཞི་སྦྱར་བའི་སྦྱོར་བ་ཁྱོན་བསྡོམས་ག་ཚད་ཨིན་ན།', null, 'Four-taste combinations total 15 (sweet 10, sour 4, salty 1). Source: Jorwa_mengi_ned PDF p.86 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༡', false, 1), ('B', '༢༠', false, 2), ('C', '༡༠', false, 3), ('D', '༡༥', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རོ་ལྔ་སྦྱར་བའི་སྦྱོར་བ་ཁྱོན་བསྡོམས་ག་ཚད་ཨིན་ན།', null, 'Five-taste combinations total 6 (sweet 5, sour 1). Source: Jorwa_mengi_ned PDF p.86 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༢༠', false, 1), ('B', '༦', true, 2), ('C', '༡༥', false, 3), ('D', '༡༠', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རོ་དྲུག་ཆ་ཚང་སྦྱར་བའི་སྦྱོར་བ་ག་ཚད་ཨིན་ན།', null, 'There is only one six-taste combination. Source: Jorwa_mengi_ned PDF p.87 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༡༥', false, 1), ('B', '༢༠', false, 2), ('C', '༡', true, 3), ('D', '༦', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རོ་སྡེབས་སྦྱོར་བ་ཁྱོན་བསྡོམས་ (རྐྱང་པ་མ་གཏོགས་པ་) ག་ཚད་ཨིན་ན།', null, 'The combined tastes total 57 (15+20+15+6+1); with the 6 single tastes they make 63. Source: Jorwa_mengi_ned PDF p.87 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༥༧', true, 1), ('B', '༦༣', false, 2), ('C', '༢༠', false, 3), ('D', '༧༤', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རོ་རྐྱང་པ་དྲུག་དང་ རོ་སྡེབས་སྦྱོར་བ་བསྡོམས་པའི་རོ་སྦྱོར་ག་ཚད་ཨིན་ན།', null, '57 combinations plus 6 single tastes give 63. Source: Jorwa_mengi_ned PDF p.87 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༡༥', false, 1), ('B', '༧༤', false, 2), ('C', '༦༣', true, 3), ('D', '༥༧', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འཕེལ་ཟད་ཀྱི་གཉེན་པོར་སྦྱོར་དགོ་མི་གྲངས་ག་ཚད་ཨིན་ན།', null, 'The 63 taste combinations are used against 74 types of increase and decrease. Source: Jorwa_mengi_ned PDF p.87 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༧༤', true, 1), ('B', '༥༧', false, 2), ('C', '༡༠༠', false, 3), ('D', '༦༣', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རོ་གཉིས་སྦྱོར་ནང་ མངར་བ་དང་སྦྱར་བའི་སྦྱོར་བ་ག་ཚད་ཡོད་ག', null, 'Sweet joins sour, salty, bitter, hot and astringent in two-taste combinations: 5. Source: Jorwa_mengi_ned PDF p.85 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_9', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༤', false, 1), ('B', '༦', false, 2), ('C', '༣', false, 3), ('D', '༥', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རོ་གཉིས་སྦྱོར་ནང་ སྐྱུར་བ་དང་སྦྱར་བའི་སྦྱོར་བ་ག་ཚད་ཡོད་ག', null, 'Sour combines with salty, bitter, hot and astringent: 4. Source: Jorwa_mengi_ned PDF p.85 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_10', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༥', false, 1), ('B', '༣', false, 2), ('C', '༢', false, 3), ('D', '༤', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རོ་གཉིས་སྦྱོར་ནང་ ལན་ཚྭ་དང་སྦྱར་བའི་སྦྱོར་བ་ག་ཚད་ཡོད་ག', null, 'Salty combines with bitter, hot and astringent: 3. Source: Jorwa_mengi_ned PDF p.85 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_11', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༤', false, 1), ('B', '༣', true, 2), ('C', '༢', false, 3), ('D', '༥', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རོ་གསུམ་སྦྱོར་ནང་ མངར་བ་དང་སྦྱར་བའི་སྦྱོར་བ་ག་ཚད་ཡོད་ག', null, 'Three-taste combinations beginning with sweet number 10. Source: Jorwa_mengi_ned PDF p.86 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_12', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༦', false, 1), ('B', '༣', false, 2), ('C', '༡༥', false, 3), ('D', '༡༠', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རོ་གསུམ་སྦྱོར་ནང་ སྐྱུར་བ་དང་སྦྱར་བའི་སྦྱོར་བ་ག་ཚད་ཡོད་ག', null, 'Three-taste combinations beginning with sour number 6. Source: Jorwa_mengi_ned PDF p.86 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_13', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༡༠', false, 1), ('B', '༣', false, 2), ('C', '༦', true, 3), ('D', '༡', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རོ་བཞི་སྦྱོར་ནང་ མངར་བ་དང་སྦྱར་བའི་སྦྱོར་བ་ག་ཚད་ཡོད་ག', null, 'Four-taste combinations beginning with sweet number 10 (sour 4, salty 1). Source: Jorwa_mengi_ned PDF p.86 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_14', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༡༠', true, 1), ('B', '༡', false, 2), ('C', '༦', false, 3), ('D', '༤', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ནུས་པར་སྦྱོར་བའི་ཐབས་གཉིས་ཀྱི་མིང་ག་འདི་ཨིན་ན།', null, 'Potency combinations are of two kinds: pacifying and purging. Source: Jorwa_mengi_ned PDF p.87 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_15', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཞི་བྱེད་དང་སྦྱོང་བྱེད།', true, 1), ('B', 'མངར་བ་དང་ཁ་བ།', false, 2), ('C', 'ཚ་བ་དང་གྲང་བ།', false, 3), ('D', 'རོ་དང་རྗེས་རོ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཞི་བྱེད་སྨན་སྦྱོར་ལྔ་ལུ་ སྨན་ཆང་དང་འབྲི་ཏ་གཉིས་བསྣན་པ་ཅིན་ ག་ཚད་འགྱུར་ག', null, 'Five pacifying forms plus medicinal wine and ''bri-ta (khanda) make seven. Source: Jorwa_mengi_ned PDF p.87 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_16', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༩', false, 1), ('B', '༦', false, 2), ('C', '༧', true, 3), ('D', '༨', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཞི་བྱེད་སྨན་སྦྱོར་ལྔའི་ནང་ མི་ཚུདཔ་ག་འདི་ཨིན་ན།', null, 'The five pacifying forms: decoction, powder, pill, paste (lde-gu) and medicinal butter. Enema (ni-ru-ha) belongs to purging. Source: Jorwa_mengi_ned PDF p.87 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_17', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཐང་།', false, 1), ('B', 'རིལ་བུ།', false, 2), ('C', 'ནི་རུ་ཧ།', true, 3), ('D', 'ཕྱེ་མ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྦྱོང་བྱེད་ཀྱིས་ ཉེས་པ་གསུམ་ག་སེལ་ཞིནམ་ཁྱད་པར་དུ་ག་དེ་རྩ་བ་ནས་འབྱིན་ག', null, 'Purging clears all three humours and especially draws out combined-humour head disease from the root. Source: Jorwa_mengi_ned PDF p.87 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_18', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མཆིན་ནད།', false, 1), ('B', 'གློ་ནད།', false, 2), ('C', 'མིག་ནད།', false, 3), ('D', 'འདུས་པའི་མགོ་ནད།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྨན་གྱི་སྡེ་ཚན་དང་སྦྱར་ཐབས་བསྟན་པའི་ལེའུ་འདི་ ལེའུ་ག་ཚད་པ་ཨིན་ན།', null, 'The chapter on medicine groups and methods of combining is chapter 21. Source: Jorwa_mengi_ned PDF p.81 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_19', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༢༡ པ།', true, 1), ('B', '༡༩ པ།', false, 2), ('C', '༢༠ པ།', false, 3), ('D', '༢༢ པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཚ་ཚད་སེལ་བའི་སྨན་སྡེ་ཚན་ཚུ་ག་ཚད་ཡོད་ག', null, 'Eight groups: general heat, mkhris, blood, epidemic, poison, lung, rlung and bad-kan heat. Source: Jorwa_mengi_ned PDF p.81 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_20', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༡༠', false, 1), ('B', '༦', false, 2), ('C', '༥', false, 3), ('D', '༨', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཚ་གྲང་གཉིས་ཀ་སེལ་བའི་སྨན་སྡེ་ཚན་ཚུ་ག་ཚད་ཡོད་ག', null, 'Six groups: ascites, worms, diarrhoea-stopping, diuretic, emetic and purgative. Source: Jorwa_mengi_ned PDF p.84 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_21', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༨', false, 1), ('B', '༤', false, 2), ('C', '༣', false, 3), ('D', '༦', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཚ་བ་ཐུན་མོང་དུ་སེལ་བའི་སྨན་སྡེ་ནང་ཚུདཔ་ག་འདི་ཨིན་ན།', null, 'White sandalwood is in the general heat group; aguru is in the rlung group, pippali in the bad-kan cold group, a-krong in the lung group. Source: Jorwa_mengi_ned PDF p.81 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_22', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཨ་ཀྲོང༌།', false, 1), ('B', 'ཙནྡན་དཀར་པོ།', true, 2), ('C', 'ཨ་ག་རུ།', false, 3), ('D', 'པི་པི་ལིང༌།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཁྲག་ཚད་སེལ་བའི་སྨན་སྡེ་ནང་ཚུདཔ་ག་འདི་ཨིན་ན།', null, 'Hong-len is in the blood-heat group. Source: Jorwa_mengi_ned PDF p.82 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_23', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྒོག་སྐྱ།', false, 1), ('B', 'ཨ་ཀྲོང༌།', false, 2), ('C', 'ཐང་ཕྲོམ།', false, 3), ('D', 'ཧོང་ལེན།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མཁྲིས་ཚད་སེལ་བའི་སྨན་སྡེ་ནང་ཚུདཔ་ག་འདི་ཨིན་ན།', null, 'G.ya''-kyi-ma is in the mkhris-heat group. Source: Jorwa_mengi_ned PDF p.82 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_24', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྒོག་སྐྱ།', false, 1), ('B', 'ལྕེ་ཚ།', false, 2), ('C', 'གཡའ་ཀྱི་མ།', true, 3), ('D', 'ཐང་ཕྲོམ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རིམས་ཚད་སེལ་བའི་སྨན་སྡེ་ནང་ཚུདཔ་ག་འདི་ཨིན་ན།', null, 'Par-pa-ta is in the epidemic-heat group. Source: Jorwa_mengi_ned PDF p.82 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_25', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཐང་ཕྲོམ།', false, 1), ('B', 'ཀ་ཀོ་ལ།', false, 2), ('C', 'པར་པ་ཏ།', true, 3), ('D', 'ཨ་ག་རུ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'དུག་ནད་སེལ་བའི་སྨན་སྡེ་ནང་ཚུདཔ་ག་འདི་ཨིན་ན།', null, 'Stag-sha is in the poison group. Source: Jorwa_mengi_ned PDF p.82 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_26', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྟག་ཤ།', true, 1), ('B', 'ཀ་ཀོ་ལ།', false, 2), ('C', 'དབྱི་མོང༌།', false, 3), ('D', 'ཨ་ག་རུ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'གློ་ནད་སེལ་བའི་སྨན་སྡེ་ནང་ཚུདཔ་ག་འདི་ཨིན་ན།', null, 'A-krong is in the lung-disease group. Source: Jorwa_mengi_ned PDF p.83 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_27', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཀ་པེད།', false, 1), ('B', 'ཨ་ཀྲོང༌།', true, 2), ('C', 'སྲུབ་ཀ།', false, 3), ('D', 'ལྕེ་ཚ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རླུང་ཚད་སེལ་བའི་སྨན་སྡེ་ནང་ཚུདཔ་ག་འདི་ཨིན་ན།', null, 'Aguru is in the rlung-heat group. Source: Jorwa_mengi_ned PDF p.83 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_28', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཨ་ག་རུ།', true, 1), ('B', 'ད་ཏྲིག', false, 2), ('C', 'ཀ་པེད།', false, 3), ('D', 'ཙནྡན་དཀར་པོ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བད་ཀན་ཚད་སེལ་བའི་སྨན་སྡེ་ནང་ཚུདཔ་ག་འདི་ཨིན་ན།', null, 'Bse-yab is in the bad-kan-heat group. Source: Jorwa_mengi_ned PDF p.83 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_29', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཨ་ཀྲོང༌།', false, 1), ('B', 'བསེ་ཡབ།', true, 2), ('C', 'ཧོང་ལེན།', false, 3), ('D', 'གི་ཝཾ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བད་རླུང་སེལ་བའི་སྨན་སྡེ་ནང་ཚུདཔ་ག་འདི་ཨིན་ན།', null, 'Kha-ru-tsha is in the bad-rlung (cold) group. Source: Jorwa_mengi_ned PDF p.83 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_30', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཨ་ཀྲོང༌།', false, 1), ('B', 'ཙནྡན་དཀར་པོ།', false, 2), ('C', 'ཁ་རུ་ཚྭ།', true, 3), ('D', 'ཀ་པེད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བད་ཀན་གྲང་བ་སེལ་བའི་སྨན་སྡེ་ནང་ཚུདཔ་ག་འདི་ཨིན་ན།', null, 'Black cumin is in the bad-kan cold group. Source: Jorwa_mengi_ned PDF p.83 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_31', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཟི་ར་ནག་པོ།', true, 1), ('B', 'ཧོང་ལེན།', false, 2), ('C', 'ཙནྡན་དཀར་པོ།', false, 3), ('D', 'ཨ་ཀྲོང༌།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_31';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རླུང་ནད་སེལ་བའི་སྨན་སྡེ་ནང་ཚུདཔ་ག་འདི་ཨིན་ན།', null, 'Dza-ti (nutmeg) is in the rlung-disease group. Source: Jorwa_mengi_ned PDF p.84 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_32', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཙནྡན་དཀར་པོ།', false, 1), ('B', 'ཀ་པེད།', false, 2), ('C', 'ཧོང་ལེན།', false, 3), ('D', 'ཛཱ་ཏི།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_32';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཆུ་སེར་སེལ་བའི་སྨན་སྡེ་ནང་ཚུདཔ་ག་འདི་ཨིན་ན།', null, 'Thal-ka is in the ascites (chu-ser) group. Source: Jorwa_mengi_ned PDF p.84 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_33', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཁྲོན་བུ།', false, 1), ('B', 'ཀ་པེད།', false, 2), ('C', 'ཐལ་ཀ།', true, 3), ('D', 'ཤིང་ཀུན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_33';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྲིན་ནད་སེལ་བའི་སྨན་སྡེ་ནང་ཚུདཔ་ག་འདི་ཨིན་ན།', null, 'Thang-phrom is in the worm group. Source: Jorwa_mengi_ned PDF p.84 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_34', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མཛོ་མོ།', false, 1), ('B', 'ཙནྡན་དཀར་པོ།', false, 2), ('C', 'ཐང་ཕྲོམ།', true, 3), ('D', 'ཀ་པེད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_34';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འཁྲུ་གཅོད་ཀྱི་སྨན་སྡེ་ནང་ཚུདཔ་ག་འདི་ཨིན་ན།', null, 'Da-trig is in the diarrhoea-stopping group. Source: Jorwa_mengi_ned PDF p.84 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_35', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཐང་ཕྲོམ།', false, 1), ('B', 'ཨ་ག་རུ།', false, 2), ('C', 'གི་ཝཾ།', false, 3), ('D', 'ད་ཏྲིག', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_35';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཆུ་སྨན་ (ཆུ་སྐྱེད་) ཀྱི་སྡེ་ཚན་ནང་ཚུདཔ་ག་འདི་ཨིན་ན།', null, 'Nyi-dga'' (lcam-pa leaves) is in the diuretic group. Source: Jorwa_mengi_ned PDF p.84 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_36', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཉི་དགའ།', true, 1), ('B', 'ཐར་ནུ།', false, 2), ('C', 'ཀ་པེད།', false, 3), ('D', 'ཐང་ཕྲོམ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_36';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྐྱུགས་སྨན་གྱི་སྡེ་ཚན་ནང་ཚུདཔ་ག་འདི་ཨིན་ན།', null, 'Ri-sho is in the emetic group. Source: Jorwa_mengi_ned PDF p.84 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_37', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཙན་དན།', false, 1), ('B', 'ད་ཏྲིག', false, 2), ('C', 'ཐང་ཕྲོམ།', false, 3), ('D', 'རི་ཤོ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_37';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འཁྲུ་སྨན་ (བཤལ་སྨན་) གྱི་སྡེ་ཚན་ནང་ཚུདཔ་ག་འདི་ཨིན་ན།', null, 'Thar-nu is in the purgative group. Source: Jorwa_mengi_ned PDF p.85 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_38', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ད་ཏྲིག', false, 1), ('B', 'ཐང་ཕྲོམ།', false, 2), ('C', 'ཐར་ནུ།', true, 3), ('D', 'རི་ཤོ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_38';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྨན་རྟ་གསུམ་ནང་ བུ་རམ་གྱིས་ག་དེ་སེལ་ག', null, 'Molasses (bu-ram) is the medicine-carrier for cold and rlung diseases. Source: Jorwa_mengi_ned PDF p.80 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_39', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྲིན་ནད།', false, 1), ('B', 'གྲང་བ་དང་རླུང་ནད།', true, 2), ('C', 'ཆུ་སེར་དང་བད་ཀན།', false, 3), ('D', 'ཁྲག་དང་མཁྲིས་པའི་ཚ་བ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_39';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྨན་རྟ་གསུམ་ནང་ ཀ་ར་གྱིས་ག་དེ་སེལ་ག', null, 'Sugar (ka-ra) carries medicine for blood and mkhris heat. Source: Jorwa_mengi_ned PDF p.80 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_40', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཆུ་སེར་དང་བད་ཀན།', false, 1), ('B', 'ཁྲག་དང་མཁྲིས་པ་ལས་གྱུར་པའི་ཚ་བ།', true, 2), ('C', 'སྲིན་ནད།', false, 3), ('D', 'གྲང་བ་དང་རླུང་ནད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_40';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྨན་རྟ་གསུམ་ནང་ སྦྲང་རྩིས་ག་དེ་སེལ་ག', null, 'Honey (sbrang-rtsi) carries medicine for chu-ser and bad-kan. Source: Jorwa_mengi_ned PDF p.80 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_41', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྲིན་ནད།', false, 1), ('B', 'གྲང་བ་དང་རླུང་ནད།', false, 2), ('C', 'ཁྲག་དང་མཁྲིས་པ།', false, 3), ('D', 'ཆུ་སེར་དང་བད་ཀན།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_41';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྨན་རྟ་ཟེར་མི་འདི་ག་ཚད་ཡོད་ག', null, 'Three medicine-carriers: molasses, sugar and honey. Source: Jorwa_mengi_ned PDF p.80 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_42', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༤', false, 1), ('B', '༣', true, 2), ('C', '༦', false, 3), ('D', '༢', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_42';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཤིང་གཞན་ལ་འཁྲིལ་ནས་སྐྱེ་ཞིནམ་ མཆིན་པའི་ནད་སེལ་མི་སྨན་འདི་ག་འདི་ཨིན་ན།', null, 'Dong-ga grows twining on other trees and clears liver diseases. Source: Jorwa_mengi_ned PDF p.46 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_43', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྨག', false, 1), ('B', 'ཀ་པེད།', false, 2), ('C', 'ད་ཏྲིག', false, 3), ('D', 'དོང་ག', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_43';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཀ་པེད་ཀྱི་འབྲས་བུ་ གང་དང་འདྲ་ག', null, 'The ka-ped fruit resembles a child''s skull. Source: Jorwa_mengi_ned PDF p.46 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_44', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ར་མགོ།', false, 1), ('B', 'ལུག་ཤིག་གི་སྒོ་ང༌།', false, 2), ('C', 'བྱིས་པའི་ཐོད་པ།', true, 3), ('D', 'སྲན་ཆུང༌།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_44';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཀ་པེད་ཀྱིས་གཙོ་བོར་སེལ་མི་ནད་འདི་ག་འདི་ཨིན་ན།', null, 'Ka-ped heals wounds and lung disease. Source: Jorwa_mengi_ned PDF p.46 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_45', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མཁལ་ནད་དང་ཆུ་འགགས།', false, 1), ('B', 'མིག་ནད་དང་རྣ་ནད།', false, 2), ('C', 'མགོ་ཆག་དང་རུས་ཆག', false, 3), ('D', 'རྨ་དང་གློ་ནད།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_45';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ད་ཏྲིག་གི་འབྲས་བུ་ གང་དང་འདྲ་ག', null, 'The da-trig fruit is like a sheep-louse egg. Source: Jorwa_mengi_ned PDF p.46 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_46', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'བྱིས་པའི་ཐོད་པ།', false, 1), ('B', 'ལུག་ཤིག་གི་སྒོ་ང༌།', true, 2), ('C', 'ཏིལ།', false, 3), ('D', 'ར་མགོ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_46';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ད་ཏྲིག་གིས་ག་དེ་གཅོད་ག', null, 'Da-trig stops diarrhoea. Source: Jorwa_mengi_ned PDF p.46 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_47', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'འཁྲུ་བ།', true, 1), ('B', 'ཆུ་འགགས།', false, 2), ('C', 'མིག་ནད།', false, 3), ('D', 'ཆུ་སེར།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_47';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཧོང་ལེན་གྱིས་གཙོ་བོར་སེལ་མི་ནད་ཀྱི་རིགས་ག་འདི་ཨིན་ན།', null, 'Hong-len dries blood and clears blood-heat disorders. Source: Jorwa_mengi_ned PDF p.47 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_48', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྐྱུག་པ།', false, 1), ('B', 'ཁྲག་གི་ནད།', true, 2), ('C', 'མིག་ནད།', false, 3), ('D', 'རྣ་བའི་ནད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_48';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྲོ་ལོ་དང་སུག་འདྲས་ཀྱིས་ག་ཚད་སེལ་ག', null, 'Sro-lo and sug-''dra clear lung heat. Source: Jorwa_mengi_ned PDF p.47 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_49', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྙིང་ཚད།', false, 1), ('B', 'གློའི་ཚད་པ།', true, 2), ('C', 'མཆིན་ཚད།', false, 3), ('D', 'མཁལ་ཚད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_49';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཕང་མའི་འབྲས་བུས་ག་ཚད་སེལ་ག', null, 'The phang-ma fruit clears heart heat. Source: Jorwa_mengi_ned PDF p.66 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_50', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གློ་ཚད།', false, 1), ('B', 'མཆིན་ཚད།', false, 2), ('C', 'མཁལ་ཚད།', false, 3), ('D', 'སྙིང་ཚད།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_50';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བྲེ་གས་ག་ཚད་སེལ་ག', null, 'Bre-ga clears heat of the lungs and kidneys. Source: Jorwa_mengi_ned PDF p.48 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_51', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མཆིན་པའི་ཚད།', false, 1), ('B', 'སྙིང་གི་ཚད།', false, 2), ('C', 'གློ་དང་མཁལ་མའི་ཚ་བ།', true, 3), ('D', 'མིག་གི་ནད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_51';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཨ་ཀྲོང་གིས་ག་ཚད་སེལ་ག', null, 'A-krong clears lung heat. Source: Jorwa_mengi_ned PDF p.47 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_52', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མཁལ་ཚད།', false, 1), ('B', 'སྙིང་ཚད།', false, 2), ('C', 'མཆིན་ཚད།', false, 3), ('D', 'གློའི་ཚད་པ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_52';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'གཡའ་ཀྱི་མས་ག་དེ་ཞི་བ་དང་སྦྱོང་བར་བྱེད་ག', null, 'G.ya''-kyi-ma pacifies and purges mkhris. Source: Jorwa_mengi_ned PDF p.47 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_53', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མཁྲིས་པ།', true, 1), ('B', 'བད་ཀན།', false, 2), ('C', 'རླུང་།', false, 3), ('D', 'རྣག་ཁྲག།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_53';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བྱི་ཚེར་གྱིས་སེལ་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Byi-tser clears epidemic poison and kidney heat. Source: Jorwa_mengi_ned PDF p.48 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_54', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཁྲག་ཤོར་དང་རུས་ཆག', false, 1), ('B', 'མིག་ནད་དང་རྣ་ནད།', false, 2), ('C', 'རིམས་དུག་དང་མཁལ་མའི་ཚ་བ།', true, 3), ('D', 'སྙིང་ཚད་དང་གློ་ཚད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_54';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བྱ་པོ་ཙི་ཙིས་ག་དེ་གཅོད་ག', null, 'Bya-po-tsi-tsi stops excess menstrual bleeding. Source: Jorwa_mengi_ned PDF p.47 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_55', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྐྱུག་པ།', false, 1), ('B', 'འཁྲུ་བ།', false, 2), ('C', 'བུད་མེད་ཀྱི་ཟླ་མཚན་འཛག་པ།', true, 3), ('D', 'རྣ་བའི་ནད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_55';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྒྱལ་པོ་རེ་རལ་ཟེར་མི་འདི་ཐ་སྙད་གཞན་ག་འདི་ཨིན་ན།', null, 'Rgyal-po re-ral is ldum-bu re-ral. Source: Jorwa_mengi_ned PDF p.65 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_56', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ལྡུམ་བུ་རེ་རལ།', true, 1), ('B', 'སྤང་སྤོས།', false, 2), ('C', 'བྲག་སྤོས།', false, 3), ('D', 'བྲག་སྐྱ་ཧ་བོ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_56';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བཙུན་མོ་རེ་རལ་ཟེར་མི་སྨན་འདི་ག་འདི་ཨིན་ན།', null, 'Btsun-mo re-ral is brag-spos. Source: Jorwa_mengi_ned PDF p.65 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_57', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'བྲག་སྤོས།', true, 1), ('B', 'བྲག་སྐྱ་ཧ་བོ།', false, 2), ('C', 'ལྡུམ་བུ་རེ་རལ།', false, 3), ('D', 'སྤང་སྤོས།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_57';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བློན་པོ་རེ་རལ་ཟེར་མི་སྨན་འདི་ག་འདི་ཨིན་ན།', null, 'Blon-po re-ral is brag-skya ha-bo. Source: Jorwa_mengi_ned PDF p.65 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_58', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ལྡུམ་བུ་རེ་རལ།', false, 1), ('B', 'བྲག་སྤོས།', false, 2), ('C', 'སྤང་སྤོས།', false, 3), ('D', 'བྲག་སྐྱ་ཧ་བོ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_58';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྩ་བ་ལྔ་ཟེར་མི་ནང་ མི་ཚུདཔ་ག་འདི་ཨིན་ན།', null, 'The five roots: lcha-ba, nye-shing, ra-mnye, a-sho-gandha and the gze-ma fruit. Source: Jorwa_mengi_ned PDF p.74 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_59', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཧོང་ལེན།', true, 1), ('B', 'ར་མཉེ།', false, 2), ('C', 'ཉེ་ཤིང༌།', false, 3), ('D', 'ལྕ་བ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_59';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལྕ་བ། ཉེ་ཤིང༌། ར་མཉེ། ཨ་ཤོ་གནྡྷ་བཞི་ལུ་ ག་འདི་བསྣན་པ་ཅིན་ རྩ་བ་ལྔ་སྦེ་ཟེར་ག', null, 'Adding the gze-ma fruit to the four roots makes the five roots. Source: Jorwa_mengi_ned PDF p.74 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_60', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གཟེ་མའི་འབྲས་བུ།', true, 1), ('B', 'ཐང་ཕྲོམ།', false, 2), ('C', 'དབྱི་མོང༌།', false, 3), ('D', 'ལྕེ་ཚ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_60';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'གཟེ་མས་གཙོ་བོར་ག་དེ་སེལ་ག', null, 'Gze-ma relieves retention of urine, kidney and rlung disorders. Source: Jorwa_mengi_ned PDF p.74 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_61', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྙིང་ཚད།', false, 1), ('B', 'མིག་ནད།', false, 2), ('C', 'གཅིན་སྲི་བ།', true, 3), ('D', 'སྐྱུག་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_61';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཨ་ཤོ་གནྡྷས་ལུས་ཀྱི་ག་ཚན་གྱི་གྲང་རླུང་སེལ་ག', null, 'A-sho-gandha warms the lower body and clears cold rlung of the lower part. Source: Jorwa_mengi_ned PDF p.74 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_62', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མིག་གི་', false, 1), ('B', 'སྨད་ཀྱི་', true, 2), ('C', 'མགོ་བོའི་', false, 3), ('D', 'སྟོད་ཀྱི་', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_62';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཚེར་སྔོན་གྱིས་རུས་པ་ཆག་པ་གསོ་ཞིནམ་ ག་དེ་འདེགས་ག', null, 'Tsher-sngon heals fractured bones and lifts the callus (lha-ba). Source: Jorwa_mengi_ned PDF p.54 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_63', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཁྲག', false, 1), ('B', 'ལྷ་བ།', true, 2), ('C', 'སྐྲ།', false, 3), ('D', 'སྨིན་མ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_63';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རུས་པ་ཆག་པ་གསོ་ཞིནམ་ལྷ་བ་འདེགས་མི་ཚེར་མ་ཅན་གྱི་སྨན་འདི་ག་འདི་ཨིན་ན།', null, 'Tsher-sngon (thorny) heals bone fractures; a-byag is for head fractures. Source: Jorwa_mengi_ned PDF p.54 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_64', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཚེར་སྔོན།', true, 1), ('B', 'ཀ་པེད།', false, 2), ('C', 'ཨ་བྱག།', false, 3), ('D', 'སྲོ་ལོ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_64';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཨ་བྱག་གིས་མགོ་ཆག་གསོ་ཞིནམ་ ག་དེ་སྐེམ་ག', null, 'A-byag heals head fractures and dries chu-ser. Source: Jorwa_mengi_ned PDF p.54 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_65', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྐྲ།', false, 1), ('B', 'ཆུ་སེར།', true, 2), ('C', 'སྐྱུག་པ།', false, 3), ('D', 'མིག་ནད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_65';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཡུ་མོ་མདེའུ་འབྱིན་གྱིས་ག་དེ་འབྱིན་ག', null, 'Yu-mo mde''u-''byin draws out arrows/splinters and sharp pain, and a dead fetus. Source: Jorwa_mengi_ned PDF p.51 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_66', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མདེའུ་དང་ཟུག་རྔུ།', true, 1), ('B', 'ཆུ་སེར་དང་རྣག།', false, 2), ('C', 'སྲིན་ནད།', false, 3), ('D', 'སྐྲ་དང་སེན་མོ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_66';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྤང་རྒྱན་དཀར་པོས་ག་དེ་སེལ་ག', null, 'White spang-rgyan clears throat poison and epidemic heat. Source: Jorwa_mengi_ned PDF p.53 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_67', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གྲེ་བའི་དུག་ཚད།', true, 1), ('B', 'རྣ་ནད།', false, 2), ('C', 'སྙིང་ནད།', false, 3), ('D', 'མིག་ནད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_67';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འབམ་པོས་ག་དེ་འཇོམས་ག', null, '''Bam-po subdues swelling and lhog-pa and breaks up internal abscesses. Source: Jorwa_mengi_ned PDF p.63 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_68', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྐྱུག་པ།', false, 1), ('B', 'མིག་ནད།', false, 2), ('C', 'སྐྲངས་པ་དང་ལྷོག་པ།', true, 3), ('D', 'སྙིང་ནད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_68';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཆུ་མ་རྩི་ཡིས་ག་དེ་སྦྱོང་ག', null, 'Chu-ma-rtsi purges chu-ser and dmu-chu. Source: Jorwa_mengi_ned PDF p.63 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_69', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཆུ་སེར་དང་དམུ་ཆུ།', true, 1), ('B', 'སྐྲ་བ།', false, 2), ('C', 'མིག་ནད།', false, 3), ('D', 'སྙིང་ཚད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_69';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཟངས་རྩི་བས་ཁྱད་པར་དུ་ག་དེ་སེལ་ག', null, 'Zangs-rtsi-ba clears mkhris disorders, especially yellow eyes. Source: Jorwa_mengi_ned PDF p.67 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_70', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཁྲག་ཤོར།', false, 1), ('B', 'རྣ་ནད།', false, 2), ('C', 'མིག་སེར།', true, 3), ('D', 'སྐྱུག་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_70';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཨུག་ཆོས་ཀྱིས་ག་དེ་སེལ་ག', null, 'Ug-chos clears ear disease and cleans the ear. Source: Jorwa_mengi_ned PDF p.68 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_71', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྙིང་ནད།', false, 1), ('B', 'རྣ་བའི་ནད།', true, 2), ('C', 'མཁལ་ནད།', false, 3), ('D', 'མིག་ནད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_71';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཞིམ་ཐིག་ལེས་སེལ་མི་ནད་འདི་ག་འདི་ཨིན་ན།', null, 'Zhim-thig-le clears eye disease and eye opacity (ling-thog). Source: Jorwa_mengi_ned PDF p.59 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_72', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མཁལ་ནད།', false, 1), ('B', 'སྙིང་ནད།', false, 2), ('C', 'རྣ་ནད།', false, 3), ('D', 'མིག་གི་ནད་དང་ལིང་ཐོག', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_72';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལུག་རུ་སྨུག་པོའི་ཁྱད་ཆོས་ག་འདི་ཨིན་ན།', null, 'Purple lug-ru grows hair and turns white hair black, and collects poison. Source: Jorwa_mengi_ned PDF p.55 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_73', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རྣ་བ་ཁ་འབྱེད།', false, 1), ('B', 'མིག་སེར་སྐྱེད།', false, 2), ('C', 'སྐྲ་ཐལ་ཅིང་སྐྱུག་པ་སྐྱེད།', false, 3), ('D', 'སྐྲ་སྐྱེད་ཅིང་སྐྲ་དཀར་ནག་པོར་གཏོང་།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_73';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཐར་ནུ་བསྲེགས་པའི་ཐལ་བས་ག་དེ་གཅོད་ག', null, 'The ash of burnt thar-nu stops vomiting. Source: Jorwa_mengi_ned PDF p.72 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_74', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཆུ་འགགས།', false, 1), ('B', 'སྐྱུག་པ།', true, 2), ('C', 'མིག་ནད།', false, 3), ('D', 'འཁྲུ་བ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_74';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'གྲ་མའི་རྩ་བས་སེལ་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Gra-ma root clears flesh heat and vessel heat. Source: Jorwa_mengi_ned PDF p.66 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_75', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྐྱུག་པ།', false, 1), ('B', 'རྣ་ནད།', false, 2), ('C', 'མིག་ནད།', false, 3), ('D', 'ཤ་ཚད་དང་རྩ་ཚད།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_75';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མཛོ་མོས་ག་དེ་འཇུ་ག', null, 'Mdzo-mo dissolves clotted blood and clears blood heat. Source: Jorwa_mengi_ned PDF p.66 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_76', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཁྲག་འཁྱགས།', true, 1), ('B', 'སྐྲ།', false, 2), ('C', 'ཤ་བ།', false, 3), ('D', 'རྣག་ཆུ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_76';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འདམ་བུ་ཀ་རས་སེལ་མི་འདི་ག་འདི་ཨིན་ན།', null, '''Dam-bu-ka-ra clears liver heat, bone heat and lung disease from weapon wounds. Source: Jorwa_mengi_ned PDF p.60 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_77', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྐྲ་དང་སེན་མོའི་ནད།', false, 1), ('B', 'མཆིན་ཚད་དང་རུས་ཚད།', true, 2), ('C', 'སྐྱུག་པ་དང་འཁྲུ་བ།', false, 3), ('D', 'མིག་ནད་དང་རྣ་ནད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_77';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཤུ་མོ་ཟ་ཡིས་སེལ་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Shu-mo-za clears lung pus and diarrhoea. Source: Jorwa_mengi_ned PDF p.61 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_78', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མིག་ནད།', false, 1), ('B', 'གློའི་རྣག་དང་འཁྲུ་བ།', true, 2), ('C', 'སྐྱུག་པ།', false, 3), ('D', 'རྣ་ནད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_78';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'གང་ག་ཆུང་གིས་སེལ་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Gang-ga-chung stops poison- and heat-caused diarrhoea. Source: Jorwa_mengi_ned PDF p.51 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_79', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'དུག་དང་ཚད་པའི་འཁྲུ་བ།', true, 1), ('B', 'སྐྲ་དང་སེན་མོའི་ནད།', false, 2), ('C', 'མིག་ནད་དང་རྣ་ནད།', false, 3), ('D', 'ཁྲག་ཤོར།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_79';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བྱ་རྒོད་སྤོས་ཀྱིས་སེལ་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Bya-rgod-spos clears spirit afflictions, poison and epidemics. Source: Jorwa_mengi_ned PDF p.51 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_80', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མཁལ་ནད་དང་ཆུ་འགགས།', false, 1), ('B', 'འབྱུང་པོའི་གདོན་དང་དུག་རིམས།', true, 2), ('C', 'འཁྲུ་བ་དང་སྐྱུག་པ།', false, 3), ('D', 'མིག་ནད་དང་རྣ་ནད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_80';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལྕམ་པའི་འབྲས་བུས་ག་དེ་སེལ་ག', null, 'Lcam-pa fruit clears urine retention, thirst and diarrhoea. Source: Jorwa_mengi_ned PDF p.65 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_81', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མིག་ནད།', false, 1), ('B', 'སྐྲ་ནད།', false, 2), ('C', 'ཁྲག་ཤོར།', false, 3), ('D', 'ཆུ་འགགས་དང་འཁྲུ་བ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_81';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྲོག་ཆགས་ལས་བྱུང་བའི་སྨན་གྱི་སྡེ་ཚན་ཚུ་ག་ཚད་ཨིན་ན།', null, 'Thirteen kinds: horn, bone, flesh, blood, gall, fat, brain, skin, nail, hair/feather, water, dung and whole body. Source: Jorwa_mengi_ned PDF p.74 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_82', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༡༠', false, 1), ('B', '༡༣', true, 2), ('C', '༡༥', false, 3), ('D', '༡༢', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_82';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྲོག་ཆགས་ལས་བྱུང་བའི་སྨན་བཅུ་གསུམ་ནང་ མི་ཚུདཔ་ག་འདི་ཨིན་ན།', null, 'Leaves are plant medicine; horn, fat and hair are among the 13 animal products. Source: Jorwa_mengi_ned PDF p.74 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_83', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ལོ་མ།', true, 1), ('B', 'ཚིལ།', false, 2), ('C', 'རྭ།', false, 3), ('D', 'སྤུ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_83';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བསེ་རུའི་རྭས་ག་དེ་སྐེམ་ག', null, 'Rhinoceros horn dries pus-blood and chu-ser of the chest cavity. Source: Jorwa_mengi_ned PDF p.74 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_84', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཁ་ནང་གི་ཆུ།', false, 1), ('B', 'མིག་གི་རྣག།', false, 2), ('C', 'བྱང་ཁོག་གི་རྣག་ཁྲག་དང་ཆུ་སེར།', true, 3), ('D', 'རྣ་བའི་རྣག།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_84';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྒོད་གཡག་ (འབྲོང་) གི་རྭས་ག་དེ་བྱེད་ག', null, 'Wild yak horn raises body heat and breaks tumours. Source: Jorwa_mengi_ned PDF p.75 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_85', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ལུས་བསིལ་ཞིནམ་སྐྲན་སྐྱེད།', false, 1), ('B', 'རྣ་བ་ཁ་འབྱེད།', false, 2), ('C', 'ལུས་ཀྱི་དྲོད་སྐྱེད་ཅིང་སྐྲན་ནད་བཤིག', true, 3), ('D', 'མིག་ནད་སྐྱེད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_85';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'གཉན་གྱི་རྭས་སེལ་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Gnyan horn clears epidemic disease. Source: Jorwa_mengi_ned PDF p.74 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_86', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྐྱུག་པ།', false, 1), ('B', 'མིག་ནད།', false, 2), ('C', 'སྙིང་ནད།', false, 3), ('D', 'རིམས་ནད།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_86';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'དུར་ཁྲོད་ནང་གི་མིའི་ཐོད་པའི་རུས་པས་ག་དེ་སྐེམ་ག', null, 'A human skull from a cremation ground dries chu-ser. Source: Jorwa_mengi_ned PDF p.75 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_87', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཟུག་རྔུ།', false, 1), ('B', 'སྐྱུག་པ།', false, 2), ('C', 'མིག་ནད།', false, 3), ('D', 'ཆུ་སེར།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_87';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལུག་གི་རུས་པས་སེལ་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Sheep bone clears all rlung diseases. Source: Jorwa_mengi_ned PDF p.75 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_88', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མིག་ནད།', false, 1), ('B', 'རླུང་ནད་ཐམས་ཅད།', true, 2), ('C', 'སྲིན་ནད།', false, 3), ('D', 'བད་ཀན་སྨུག་པོ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_88';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཕག་པའི་རུས་པས་སེལ་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Pig bone clears bad-kan smug-po. Source: Jorwa_mengi_ned PDF p.75 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_89', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཆུ་འགགས།', false, 1), ('B', 'བད་ཀན་སྨུག་པོ།', true, 2), ('C', 'རླུང་ནད།', false, 3), ('D', 'སྐྱུག་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_89';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྟག་གི་རུས་པས་ག་དེ་འགུགས་ག', null, 'Tiger bone draws the bone callus (lha-ba). Source: Jorwa_mengi_ned PDF p.75 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_90', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ལྷ་བ།', true, 1), ('B', 'ཆུ་སེར།', false, 2), ('C', 'སྐྲ།', false, 3), ('D', 'ཁྲག', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_90';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཟེར་མོའི་རུས་པས་ག་དེ་གཅོད་ག', null, 'Porcupine bone stops bleeding. Source: Jorwa_mengi_ned PDF p.75 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_91', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྐྱུག་པ།', false, 1), ('B', 'ཆུ་འགགས།', false, 2), ('C', 'ཁྲག་ཤོར།', true, 3), ('D', 'འཁྲུ་བ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_91';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྤྲེའུའི་རུས་པས་ག་དེ་འབྱིན་ག', null, 'Monkey bone helps expel the afterbirth/fetus. Source: Jorwa_mengi_ned PDF p.75 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_92', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྨིན་མ།', false, 1), ('B', 'ཟུག་རྔུ།', false, 2), ('C', 'བུ་མ་', true, 3), ('D', 'སྐྲ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_92';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བྱ་རྒོད་ཀྱི་ཤས་ག་དེ་འཇིག་ག', null, 'Vulture flesh increases heat and destroys goitre (lba-ba). Source: Jorwa_mengi_ned PDF p.76 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_93', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྐྲ།', false, 1), ('B', 'རྣ་ནད།', false, 2), ('C', 'ཆུ་སེར།', false, 3), ('D', 'ལྦ་བ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_93';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྨ་བྱའི་ཤས་སེལ་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Peacock flesh clears mkhris disease and poison. Source: Jorwa_mengi_ned PDF p.76 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_94', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མཁྲིས་པའི་ནད་དང་དུག་ནད།', true, 1), ('B', 'མིག་ནད་དང་སྐྲ་ནད།', false, 2), ('C', 'རླུང་དང་རྣ་ནད།', false, 3), ('D', 'བད་ཀན་དང་ཆུ་སེར།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_94';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྦྲུལ་གྱི་ཚིལ་བུས་ག་དེ་ཕྱི་ལ་འབྱིན་ག', null, 'Snake fat draws out arrows/splinters. Source: Jorwa_mengi_ned PDF p.77 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_95', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཆུ་སེར།', false, 1), ('B', 'མདེའུ།', true, 2), ('C', 'རྣག་ཁྲག།', false, 3), ('D', 'སྐྲ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_95';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མིའི་ཚིལ་བུས་སེལ་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Human fat clears rlung diseases and ulcers. Source: Jorwa_mengi_ned PDF p.77 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_96', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'བད་ཀན་སྨུག་པོ།', false, 1), ('B', 'རླུང་ནད་མཐའ་དག', true, 2), ('C', 'འཁྲུ་བ།', false, 3), ('D', 'མིག་ནད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_96';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འཕྱི་བའི་མཆིན་པས་ག་དེ་སྦྱོར་ག', null, 'Liver of ''phyi-ba joins cracked and broken bones. Source: Jorwa_mengi_ned PDF p.76 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_97', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རུས་པ་གས་པ་དང་ཆག་པ།', true, 1), ('B', 'ཆུ་འགགས།', false, 2), ('C', 'སྲིན་ནད།', false, 3), ('D', 'མིག་ནད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_97';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ར་ཡི་མཆིན་པས་ཁྱད་པར་དུ་ག་ལ་ཕན་ག', null, 'Goat liver is best for the eyes. Source: Jorwa_mengi_ned PDF p.76 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_98', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཁ་སྣ།', false, 1), ('B', 'རྣ་བ།', false, 2), ('C', 'སྙིང་།', false, 3), ('D', 'མིག', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_98';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྤྱང་ཀིའི་ལྕེས་ག་དེ་འཇོམས་ག', null, 'Wolf tongue clears tongue swelling. Source: Jorwa_mengi_ned PDF p.76 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_99', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རྣ་སྐྲངས།', false, 1), ('B', 'ལྕེ་སྐྲངས།', true, 2), ('C', 'མིག་སྐྲངས།', false, 3), ('D', 'སྙིང་སྐྲངས།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_99';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཕག་པའི་ལྕེས་ག་དེ་འགོག་ག', null, 'Pig tongue stops bone sores (rus-mdzer). Source: Jorwa_mengi_ned PDF p.76 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_100', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྐྱུག་པ།', false, 1), ('B', 'རུས་མཛེར།', true, 2), ('C', 'འཁྲུ་བ།', false, 3), ('D', 'ཆུ་འགགས།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_100';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཁྱིའི་ལྕེས་ག་དེ་འདྲུབ་ག', null, 'Dog tongue heals wounds. Source: Jorwa_mengi_ned PDF p.76 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_101', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མིག་ནད།', false, 1), ('B', 'རྣ་ནད།', false, 2), ('C', 'རྨ།', true, 3), ('D', 'སྙིང་ནད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_101';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བོང་བུའི་ལྕེས་ག་དེ་གཅོད་ག', null, 'Donkey tongue stops diarrhoea. Source: Jorwa_mengi_ned PDF p.76 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_102', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཆུ་འགགས།', false, 1), ('B', 'རྣག་ཁྲག', false, 2), ('C', 'སྐྱུག་པ།', false, 3), ('D', 'འཁྲུ་བ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_102';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བོང་བུའི་ཁྲག་གིས་སེལ་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Donkey blood clears nodules (gru-bu) and joint fluid. Source: Jorwa_mengi_ned PDF p.77 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_103', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གྲུམ་བུ་དང་ཚིགས་མིག་གི་ཆུ་སེར།', true, 1), ('B', 'སྐྱུག་པ།', false, 2), ('C', 'མིག་ནད།', false, 3), ('D', 'རྣ་ནད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_103';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ར་ཡི་ཁྲག་གིས་སེལ་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Goat blood clears contact poison, black boils and smug-po. Source: Jorwa_mengi_ned PDF p.77 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_104', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྐྱུག་པ།', false, 1), ('B', 'རྣ་ནད།', false, 2), ('C', 'རེག་དུག་དང་འབྲུམ་ནག', true, 3), ('D', 'མིག་ནད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_104';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རའི་ཀླད་པས་ག་དེ་གསོ་ག', null, 'Goat brain heals severed channels and sinews. Source: Jorwa_mengi_ned PDF p.78 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_105', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཁྲག་ཤོར།', false, 1), ('B', 'ཆུ་བ་དང་རྒྱུས་པ་ཆད་པ།', true, 2), ('C', 'མིག་ནད།', false, 3), ('D', 'སྙིང་ནད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_105';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལུག་གི་ཀླད་པས་ག་དེ་གསོ་ག', null, 'Sheep brain heals dizziness. Source: Jorwa_mengi_ned PDF p.78 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_106', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྐྲངས་པ།', false, 1), ('B', 'རྒྱུ་གཟེར།', false, 2), ('C', 'མགོ་འཁོར་བ།', true, 3), ('D', 'ཆུ་སེར།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_106';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རི་བོང་གི་ཀླད་པས་ཁྱད་པར་དུ་ག་དེ་སེལ་ག', null, 'Rabbit brain especially clears rgyu-gzer. Source: Jorwa_mengi_ned PDF p.78 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_107', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ལྷོག་པ།', false, 1), ('B', 'མིག་ནད།', false, 2), ('C', 'སྐྲངས་པ།', false, 3), ('D', 'རྒྱུ་གཟེར།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_107';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མཁྲིས་པའི་རིགས་ཐམས་ཅད་ཀྱི་ནུས་པ་ག་འདི་ཨིན་ན།', null, 'Gall of animals closes vessel mouths, stops rotting, heals flesh, clears poison and helps the eyes. Source: Jorwa_mengi_ned PDF p.77 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_108', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྐྲ་སྐྱེད་ཅིང་སྐྲངས་པ་འཕེལ།', false, 1), ('B', 'རུལ་པ་སྐྱེད་ཅིང་རྣ་བ་ལ་ཕན།', false, 2), ('C', 'རུལ་པ་གཅོད་ཅིང་མིག་ལ་ཕན།', true, 3), ('D', 'གྲང་བ་སྐྱེད་ཅིང་སྐྱུག་པ་སྐྱེད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_108';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྟའི་སྦངས་ཀྱིས་སེལ་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Horse dung clears worm disease, mkhris-rlung and vomiting. Source: Jorwa_mengi_ned PDF p.79 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_109', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མིག་ནད།', false, 1), ('B', 'སྲིན་ནད།', true, 2), ('C', 'སྙིང་ནད།', false, 3), ('D', 'རྣ་ནད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_109';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རི་བོང་གི་བྲུན་གྱིས་ག་དེ་ཐུར་དུ་སྦྱོང་ག', null, 'Rabbit dung purges dmu-chu downwards and helps wounds. Source: Jorwa_mengi_ned PDF p.79 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_110', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རྣག་སྣ།', false, 1), ('B', 'དམུ་ཆུ།', true, 2), ('C', 'ཁྲག', false, 3), ('D', 'སྐྲ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_110';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བ་ཆུ་ནང་ ཁྱད་པར་གྱི་མཆོག་ཁ་དོག་ག་འདི་ཨིན་ན།', null, 'The best cow urine is that of the red cow; any other cow''s also works. Source: Jorwa_mengi_ned PDF p.79 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_111', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'དམར་ཟལ།', true, 1), ('B', 'སེར་པོ།', false, 2), ('C', 'དཀར་པོ།', false, 3), ('D', 'ནག་པོ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_111';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བ་ཆུས་སྦྱོང་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Cow urine purges chu-ser and old heat. Source: Jorwa_mengi_ned PDF p.79 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_112', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཆུ་སེར་དང་ཚད་རྙིང་།', true, 1), ('B', 'མིག་ནད།', false, 2), ('C', 'སྐྲ་ནད།', false, 3), ('D', 'རྣ་ནད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_112';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བོང་བུ་ནག་པོ་ལོ་གཅིག་སོང་བའི་ལག་གཡས་པའི་རྨིག་པས་སེལ་མི་འདི་ག་འདི་ཨིན་ན།', null, 'The right fore-hoof of a one-year-old black donkey clears urine retention and epidemic disease. Source: Jorwa_mengi_ned PDF p.78 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_113', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྙིང་ནད།', false, 1), ('B', 'སྐྲ་ནད།', false, 2), ('C', 'ཆུ་འགགས་དང་རིམས་ནད།', true, 3), ('D', 'མིག་ནད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_113';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འུག་པའི་སྒྲོས་ག་དེ་སེལ་ག', null, 'Owl feather clears dmu-chu. Source: Jorwa_mengi_ned PDF p.78 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_114', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཆུ་འགགས།', false, 1), ('B', 'མིག་ནད།', false, 2), ('C', 'དམུ་ཆུ།', true, 3), ('D', 'སྐྱུག་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_114';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྨ་བྱའི་མདོངས་ཀྱིས་སེལ་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Peacock tail eye clears poison, lung pus, ear disease and spirits. Source: Jorwa_mengi_ned PDF p.78 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7_115', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'དུག་དང་གློ་རྣག', true, 1), ('B', 'མིག་ནད།', false, 2), ('C', 'སེན་མོའི་ནད།', false, 3), ('D', 'སྐྲ་ནད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7_115';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'རོ་གཉིས་སྦྱོར། རོ་གསུམ་སྦྱོར། རོ་བཞི་སྦྱོར། རོ་ལྔ་སྦྱོར་གྱི་གྲངས་དང་ སྦྱོར་བ་ཁྱོན་བསྡོམས་བྲིས། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): རོ་གཉིས་སྦྱོར་བཅོ་ལྔ། རོ་གསུམ་སྦྱོར་ཉི་ཤུ། རོ་བཞི་སྦྱོར་བཅོ་ལྔ། རོ་ལྔ་སྦྱོར་དྲུག རོ་དྲུག་སྦྱོར་གཅིག་སྟེ་རོ་སྡེབས་ལྔ་བཅུ་རྩ་བདུན། རོ་རྐྱང་པ་དྲུག་དང་བསྡོམས་པ་ན་དྲུག་ཅུ་རྩ་གསུམ། འཕེལ་ཟད་བདུན་ཅུ་རྩ་བཞིའི་གཉེན་པོར་སྦྱོར། (Source: Jorwa_mengi_ned PDF pp.80-87 or as stated.)', null, '[{"point": "Answer marked by a Drungtsho against the textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD7_1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD7_1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD7_1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD7_1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'ཚ་ཚད་སེལ་བའི་སྨན་སྡེ་ཚན་བརྒྱད་ཀྱི་མིང་བྲིས། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): ཚ་བ་ཐུན་མོང་། མཁྲིས་ཚད། ཁྲག་ཚད། རིམས་ཚད། དུག་ཚད། གློ་ཚད། རླུང་ཚད། བད་ཀན་ཚད་སེལ་བའི་སྨན་སྡེ་ཚན་བརྒྱད། (Source: Jorwa_mengi_ned PDF pp.80-87 or as stated.)', null, '[{"point": "Answer marked by a Drungtsho against the textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD7_2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD7_2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD7_2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD7_2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'ཚ་གྲང་གཉིས་ཀ་སེལ་བའི་སྨན་སྡེ་ཚན་དྲུག་གི་མིང་བྲིས། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): ཆུ་སེར་སེལ་བ། སྲིན་ནད་སེལ་བ། འཁྲུ་གཅོད། ཆུ་སྨན། སྐྱུགས་སྨན། འཁྲུ་སྨན་བཅས་དྲུག (Source: Jorwa_mengi_ned PDF pp.80-87 or as stated.)', null, '[{"point": "Answer marked by a Drungtsho against the textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD7_3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD7_3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD7_3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD7_3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'ནུས་པར་སྦྱོར་བའི་ཐབས་གཉིས་དང་ ཞི་བྱེད་ཀྱི་སྨན་སྦྱོར་ལྔའི་མིང་བྲིས། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): ཞི་བྱེད་དང་སྦྱོང་བྱེད་གཉིས། ཞི་བྱེད་ལྔ་ནི་ཐང་། ཕྱེ་མ། རིལ་བུ། ལྡེ་གུ། སྨན་མར་ཨིན། སྨན་ཆང་དང་འབྲི་ཏ་བསྣན་པས་བདུན། སྦྱོང་བྱེད་ནི་འཇམ་རྩི། བཤལ། སྐྱུགས། ནི་རུ་ཧ། སྣ་སྦྱོངས། (Source: Jorwa_mengi_ned PDF pp.80-87 or as stated.)', null, '[{"point": "Answer marked by a Drungtsho against the textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD7_4', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD7_4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD7_4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD7_4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'རྩ་བ་ལྔ་ཟེར་མི་འདི་གིས་ག་འདི་ཚུདཔ་ཨིན་ན་བྲིས། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): ལྕ་བ། ཉེ་ཤིང༌། ར་མཉེ། ཨ་ཤོ་གནྡྷ་བཞི་དང་ གཟེ་མའི་འབྲས་བུ་བསྣན་པས་རྩ་བ་ལྔ་ཨིན། (Source: Jorwa_mengi_ned PDF pp.80-87 or as stated.)', null, '[{"point": "Answer marked by a Drungtsho against the textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD7_5', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD7_5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD7_5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD7_5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'རེ་རལ་གསུམ་གྱི་མིང་དང་ རེ་རེ་ལུ་ཟེར་མི་སྨན་བྲིས། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): རྒྱལ་པོ་རེ་རལ་ནི་ལྡུམ་བུ་རེ་རལ། བཙུན་མོ་རེ་རལ་ནི་བྲག་སྤོས། བློན་པོ་རེ་རལ་ནི་བྲག་སྐྱ་ཧ་བོ་ཨིན། (Source: Jorwa_mengi_ned PDF pp.80-87 or as stated.)', null, '[{"point": "Answer marked by a Drungtsho against the textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD7_6', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD7_6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD7_6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD7_6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'སྨན་རྟ་གསུམ་གྱི་མིང་དང་ རེ་རེས་སེལ་མི་ནད་བྲིས། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): བུ་རམ་ནི་གྲང་བ་དང་རླུང་ནད་སེལ། ཀ་ར་ནི་ཁྲག་དང་མཁྲིས་པའི་ཚ་བ་སེལ། སྦྲང་རྩི་ནི་ཆུ་སེར་དང་བད་ཀན་སེལ་བའི་སྨན་རྟ་ཨིན། (Source: Jorwa_mengi_ned PDF pp.80-87 or as stated.)', null, '[{"point": "Answer marked by a Drungtsho against the textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD7_7', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD7_7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD7_7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD7_7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'སྲོག་ཆགས་ལས་བྱུང་བའི་སྨན་བཅུ་གསུམ་གྱི་མིང་དང་ དཔེ་རེ་བྲིས། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): རྭ། རུས་པ། ཤ། ཁྲག མཁྲིས་པ། ཚིལ། ཀླད་པ། པགས་པ། སེན་མོ། སྤུ། ཆུ། བྲུན། ལུས་བུབས་རིལ་བཅུ་གསུམ། དཔེར་ན་བསེ་རུའི་རྭས་བྱང་ཁོག་གི་རྣག་ཁྲག་སྐེམ། ལུག་གི་རུས་པས་རླུང་ནད་སེལ། བྱ་རྒོད་ཀྱི་ཤས་ལྦ་བ་འཇིག་པ་སོགས། (Source: Jorwa_mengi_ned PDF pp.80-87 or as stated.)', null, '[{"point": "Answer marked by a Drungtsho against the textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 7", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD7_8', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD7_8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD7_8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD7_8';
commit;

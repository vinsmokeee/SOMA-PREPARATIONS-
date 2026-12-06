-- ME Paper II (Technical, Traditional Medicine): new questions, batch 5: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'general-subject-knowledge'), 'traditional-medicine-general-subject-knowledge', 'Traditional Medicine: general subject knowledge' on conflict (subject_id, slug) do nothing;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལུས་ཀྱི་ཚིལ་གྱི་གནད་ག་ཚད་ཡོད་ག།', null, 'The book lists 8 fat vital points (2 in the trunk, 6 in the limbs). Source: Tsawa_do_and_druba_lue PDF p.61 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༨', true, 1), ('B', '༦', false, 2), ('C', '༡༨', false, 3), ('D', '༡༤', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལུས་ཀྱི་རུས་པའི་གནད་ག་ཚད་ཡོད་པར་བཤད་ག།', null, 'Bone vital points: 32 (head 14, neck 5, trunk 7, limbs 6). Source: Tsawa_do_and_druba_lue PDF p.61 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༡༤', false, 1), ('B', '༣༠', false, 2), ('C', '༤༥', false, 3), ('D', '༣༢', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལུས་ཀྱི་རྒྱུས་པའི་གནད་ག་ཚད་ཡོད་ག།', null, 'The book gives 14 sinew (rgyus) vital points. Source: Tsawa_do_and_druba_lue PDF p.61 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༡༣', false, 1), ('B', '༡༤', true, 2), ('C', '༨', false, 3), ('D', '༣༢', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལུས་ཀྱི་དོན་སྣོད་ཀྱི་གནད་ག་ཚད་ཡོད་ག།', null, 'The organ vital points are 13: five solid and six hollow organs plus the white and black fat sheaths. Source: Tsawa_do_and_druba_lue PDF p.61 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༡༣', true, 1), ('B', '༨', false, 2), ('C', '༥', false, 3), ('D', '༡༤', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལུས་ཀྱི་རྩའི་གནད་ག་ཚད་ཡོད་པར་བཤད་ག།', null, 'The book counts 190 channel vital points (193 in another reckoning). Source: Tsawa_do_and_druba_lue PDF p.61 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༢༡༢', false, 1), ('B', '༩༠', false, 2), ('C', '༡༩༠', true, 3), ('D', '༡༠༩', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལུས་ཀྱི་ཤའི་གནད་ག་ཚད་ཡོད་པར་བཤད་ག།', null, 'The book counts 45 flesh vital points (51 in another reckoning). Source: Tsawa_do_and_druba_lue PDF p.61 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༡༤', false, 1), ('B', '༡༨', false, 2), ('C', '༤༥', true, 3), ('D', '༣༢', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'གནད་ཀྱི་རྣམ་གྲངས་ཧྲིལ་པོ་ག་ཚད་ཨིན་ན།', null, 'Total vital points 302 (head 62 + neck 33 + trunk 95 + limbs 112). Source: Tsawa_do_and_druba_lue PDF p.63 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༣༠༢', true, 1), ('B', '༣༣༢', false, 2), ('C', '༡༥༦', false, 3), ('D', '༣༢༠', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'གནད་ཀྱི་གནས་ས་བཞི་ནང་ གནད་ཆེས་མང་ཤོས་ཡོད་ས་འདི་ག་འདི་ཨིན་ན།', null, 'The four limbs hold the most (112) vital points. Source: Tsawa_do_and_druba_lue PDF p.63 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མགོ་བོ།', false, 1), ('B', 'སྐེ།', false, 2), ('C', 'ཡན་ལག་བཞི།', true, 3), ('D', 'བྱང་ཁོག', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རབ་ཏུ་གཉན་པའི་གནད་ག་ཚད་ཡོད་ག།', null, '96 vital points are classed as most dangerous (rab gnyan). Source: Tsawa_do_and_druba_lue PDF p.64 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_9', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༩༦', true, 1), ('B', '༤༩', false, 2), ('C', '༣༠', false, 3), ('D', '༡༥༧', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འབྲིང་དུ་གཉན་པའི་གནད་ག་ཚད་ཡོད་ག།', null, '49 vital points are classed as moderately dangerous. Source: Tsawa_do_and_druba_lue PDF p.64 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_10', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༩༦', false, 1), ('B', '༣༢', false, 2), ('C', '༡༥༧', false, 3), ('D', '༤༩', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རབ་ཏུ་གཉན་པའི་གནད་ལུ་མཚོན་གྱིས་ཆོད་པའི་ཚེ་ འབྲས་བུ་ག་དེ་སྦེ་འབྱུང་ག།', null, 'Cuts at the most dangerous points kill even if a skilled physician treats them. Source: Tsawa_do_and_druba_lue PDF p.64 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_11', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྨན་པ་མཁས་པས་བཅོས་ཚུགས།', false, 1), ('B', 'སྨན་པ་མཁས་པས་ཀྱང་བཅོས་མི་ཚུགས་པར་སྲོག་འདོར།', true, 2), ('C', 'རྨ་ཁ་སླ་པོར་སོས།', false, 3), ('D', 'སྨན་པ་ཀུན་གྱིས་གསོ་ཚུགས།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འབྲིང་དུ་གཉན་པའི་གནད་ལུ་མཚོན་གྱིས་གཙེས་པའི་ཚེ་ ག་དེ་སྦེ་ཨིན་ན།', null, 'Medium points: skilled doctors can cure, unskilled ones cannot save the patient. Source: Tsawa_do_and_druba_lue PDF p.64 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_12', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྨན་པ་ག་ཅིག་གིས་ཀྱང་བཅོས་མི་ཚུགས།', false, 1), ('B', 'སྨན་པ་མཁས་པས་བཅོས་ཚུགས་ཀྱང་ མི་མཁས་པས་བཅོས་ན་མི་འཚོ།', true, 2), ('C', 'སྨན་པ་ཀུན་གྱིས་བདེ་སླ་པོར་གསོ་ཚུགས།', false, 3), ('D', 'སྨན་པ་མི་དགོ་པར་རང་སོས།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ནང་གི་རྒྱུ་ལམ་བུ་ག་ནང་ རྒྱུ་སྲང་ཚུ་ག་ཚད་ལུ་ངེས་ཏེ་གནས་པ་ཨིན་ན།', null, 'Inner pores/channels are counted as 13 (life-wind channel, seven constituent paths, three excretion paths, water and food paths). Source: Tsawa_do_and_druba_lue PDF p.65 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_13', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༡༢', false, 1), ('B', '༧', false, 2), ('C', '༡༣', true, 3), ('D', '༩', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ནང་གི་བུ་གའི་ནང་ ལུས་ཟུངས་རྒྱུ་བའི་བུ་ག་ག་ཚད་ཡོད་ག།', null, 'Seven pores for the constituents: stomach to liver (essence), liver to flesh (blood), and so on to semen. Source: Tsawa_do_and_druba_lue PDF p.65 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_14', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༥', false, 1), ('B', '༧', true, 2), ('C', '༡༣', false, 3), ('D', '༣', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྐྱེས་པའི་ཕྱིའི་བུ་ག་ག་ཚད་ཨིན་ན།', null, 'Men have 9 outer pores (7 in the head, 2 in the secret place). Source: Tsawa_do_and_druba_lue PDF p.65 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_15', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༩', true, 1), ('B', '༡༢', false, 2), ('C', '༧', false, 3), ('D', '༡༠', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མགོ་བོ་ལུ་ཡོད་པའི་ཕྱིའི་བུ་ག་ག་ཚད་ཨིན་ན།', null, 'Head pores: 2 eyes, 2 nostrils, 2 ears and the mouth = 7. Source: Tsawa_do_and_druba_lue PDF p.65 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_16', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༦', false, 1), ('B', '༩', false, 2), ('C', '༥', false, 3), ('D', '༧', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བུད་མེད་ལུ་ཕྱིའི་བུ་ག་ག་ཚད་ཨིན་ན།', null, 'Women have 3 more (womb and two breast-milk openings) = 12. Source: Tsawa_do_and_druba_lue PDF p.65 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_17', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༡༤', false, 1), ('B', '༩', false, 2), ('C', '༡༠', false, 3), ('D', '༡༢', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བུ་གའི་དབྱིབས་ཚུ་ཤིང་ངམ་མེ་ཏོག་གི་ལོ་མའི་རྒྱབ་ཀྱི་ག་འདི་དང་འདྲ་ག།', null, 'Pores are round or thick, thin or long and branch like the veins on the back of a leaf. Source: Tsawa_do_and_druba_lue PDF p.65 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_18', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཆུ་རྒྱུན་གྱི་རླབས།', false, 1), ('B', 'རྩའི་རི་མོ།', true, 2), ('C', 'སྐྲའི་ཚོགས།', false, 3), ('D', 'མཚོན་གྱི་མཇུག', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བུ་ག་འཁྲུགས་པའི་རྒྱུ་ཚུ་ག་འདི་ཨིན་ན།', null, 'Incompatible diet and behaviour harm the pores and cause disease. Source: Tsawa_do_and_druba_lue PDF p.65 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_19', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཟས་ཚད་ལྡན་བསྟེན་པ།', false, 1), ('B', 'ཉིན་རེ་ཁྲུས་བྱེད་པ།', false, 2), ('C', 'ཟས་དང་སྤྱོད་ལམ་མི་མཐུན་པ་བསྟེན་པ།', true, 3), ('D', 'དུས་ལུ་གཉིད་ལོག་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བུ་ག་འཁྲུགས་པའི་ཚེ་ དྭངས་མ་དང་དྲི་མ་ཚུ་ལུ་ ག་དེ་སྦེ་འབྱུང་ག།', null, 'Disturbed pores make the constituents and excretions too many, blocked or flow the wrong way. Source: Tsawa_do_and_druba_lue PDF p.66 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_20', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཆ་མཉམ་དུ་རང་གནས་ལུ་གནས།', false, 1), ('B', 'མང་དུ་འབྱུང་བའམ་འགགས་པའམ་ལམ་གཞན་དུ་འགྲོ།', true, 2), ('C', 'འཕེལ་བ་ཅིག་བཞིན་དུ་མི་འགྱུར།', false, 3), ('D', 'རྟག་ཏུ་ཉུང་དུ་རང་འགྲོ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བུ་གའི་རྒྱུ་ལམ་དག་པའི་ཡོན་ཏན་ག་འདི་ཨིན་ན།', null, 'When pores are clear and unharmed the body stays well. Source: Tsawa_do_and_druba_lue PDF p.66 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_21', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ལུས་ཟུངས་འགགས།', false, 1), ('B', 'ཚེ་ཐུང་དུ་འགྱུར།', false, 2), ('C', 'ནད་རྣམས་མང་དུ་འབྱུང་།', false, 3), ('D', 'ལུས་འདི་གནས་སྐབས་ལུ་བདེ་བར་འགྱུར།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལུས་ཀྱི་མཚན་ཉིད་རྣམ་པ་གཉིས་སུ་བཤད་མི་འདི་ག་འདི་ཨིན་ན།', null, 'The body''s characteristics are of two kinds: what is harmed (the constituents) and what harms (the three nyes-pa). Source: Tsawa_do_and_druba_lue PDF p.66 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_22', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རྩ་དང་རྒྱུས་པ།', false, 1), ('B', 'གནོད་བྱ་ཁམས་དང་གནོད་བྱེད་ཉེས་པ།', true, 2), ('C', 'རྒྱུ་དང་འབྲས་བུ།', false, 3), ('D', 'ཟས་དང་སྤྱོད་ལམ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལུས་ཟུངས་བདུན་ནང་ མི་ཚུད་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Faeces is one of the three excretions, not of the seven constituents. Source: Tsawa_do_and_druba_lue PDF p.67 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_23', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རུས་པ།', false, 1), ('B', 'ཤ།', false, 2), ('C', 'བཤང་བ།', true, 3), ('D', 'རྐང་མར།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལུས་ཀྱི་གཅི་བཤང་རྔུལ་གསུམ་དང་མི་མཚུངས་པའི་འདི་ག་འདི་ཨིན་ན།', null, 'The three excretions are faeces, urine and sweat; fat is a constituent. Source: Tsawa_do_and_druba_lue PDF p.67 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_24', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'བཤང་བ།', false, 1), ('B', 'གཅི་བ།', false, 2), ('C', 'རྔུལ།', false, 3), ('D', 'ཚིལ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཁྲག་གི་ལས་ག་འདི་ཨིན་ན།', null, 'Blood moistens the body and sustains life. Source: Tsawa_do_and_druba_lue PDF p.68 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_25', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ལུས་ཀུན་སྣུམ་པར་བྱེད་པ།', false, 1), ('B', 'ལུས་བརླན་པར་བྱེད་ཅིང་སྲོག་འཚོ་བ།', true, 2), ('C', 'ལུས་ཀྱི་ཕྱི་ནང་གཡོགས་པ།', false, 3), ('D', 'ལུས་ཀྱི་རྟེན་བྱེད་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཤའི་ལས་ག་འདི་ཨིན་ན།', null, 'Flesh covers the body outside, inside and between. Source: Tsawa_do_and_druba_lue PDF p.68 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_26', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ལུས་ཀུན་སྣུམ་པར་བྱེད་པ།', false, 1), ('B', 'ལུས་བརླན་པར་བྱེད་པ།', false, 2), ('C', 'བཅུད་ཁུ་བར་འགྱུར་བ།', false, 3), ('D', 'ལུས་ཀྱི་ཕྱི་ནང་བར་གསུམ་ཁེབས་པ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཚིལ་གྱི་ལས་ག་འདི་ཨིན་ན།', null, 'Fat lubricates all parts of the body. Source: Tsawa_do_and_druba_lue PDF p.68 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_27', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ལུས་ཀྱི་ཆ་ཤས་ཀུན་སྣུམ་པར་བྱེད་པ།', true, 1), ('B', 'ལུས་ཀྱི་རུས་རྟེན་བྱེད་པ།', false, 2), ('C', 'ལུས་ཀྱི་ཁྲག་སྐྱེད་པ།', false, 3), ('D', 'ལུས་ཀྱི་པགས་པ་མཉེན་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རུས་པའི་ལས་ག་འདི་ཨིན་ན།', null, 'Bone chiefly supports the fleshy body. Source: Tsawa_do_and_druba_lue PDF p.68 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_28', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མངལ་འཛིན་བྱེད་པ།', false, 1), ('B', 'ལུས་ཀྱི་བརླན་ཆ་སྐྱེད་པ།', false, 2), ('C', 'ཤའི་ལུས་འདི་ཉིད་གཙོ་བོར་རྟེན་པ།', true, 3), ('D', 'ལུས་ཀུན་སྣུམ་པར་བྱེད་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྐང་མར་གྱི་ལས་ག་འདི་ཨིན་ན།', null, 'Marrow turns into the great essence, the semen. Source: Tsawa_do_and_druba_lue PDF p.68 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_29', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'བཅུད་ཆེན་པོ་ཁུ་བར་འགྱུར་བར་བྱེད་པ།', true, 1), ('B', 'ལུས་ཀུན་སྣུམ་པར་བྱེད་པ།', false, 2), ('C', 'པགས་པ་མཉེན་པ།', false, 3), ('D', 'ཤ་ལུ་ཁེབས་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཁུ་བའི་ལས་ག་འདི་ཨིན་ན།', null, 'Semen gives the body lustre and holds the embryo. Source: Tsawa_do_and_druba_lue PDF p.68 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_30', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ལུས་ལུ་མདངས་སྟེར་ཞིང་མངལ་འཛིན་པ།', true, 1), ('B', 'ཤ་གཡོགས་པ།', false, 2), ('C', 'ལུས་ཀྱི་རུས་པ་རྟེན་པ།', false, 3), ('D', 'ཟས་སྐོམ་འཇུ་བ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྔུལ་གྱི་ལས་ག་འདི་ཨིན་ན།', null, 'Sweat softens the skin and keeps the hair pores open and firm. Source: Tsawa_do_and_druba_lue PDF p.68 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_31', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཁྲག་སྐྱེད་པ།', false, 1), ('B', 'སྙིགས་མ་སླ་བ་འདྲུལ་འབྱིན་པ།', false, 2), ('C', 'ནང་ཁྲོལ་གྱི་སྙིགས་མ་རྟེན་པ།', false, 3), ('D', 'པགས་པ་མཉེན་པར་བྱེད་ཅིང་བ་སྤུའི་སྒོ་བརྟན་པ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_31';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'དྭངས་མའི་ལས་ག་འདི་ཨིན་ན།', null, 'Essence increases the other six constituents, especially blood. Source: Tsawa_do_and_druba_lue PDF p.68 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_32', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཟས་སྙིགས་མ་འཇུ་བར་བྱེད།', false, 1), ('B', 'ལུས་ཟུངས་གཞན་དྲུག་ཁྱད་པར་དུ་ཁྲག་འཕེལ་བར་བྱེད།', true, 2), ('C', 'པགས་པ་མཉེན་པར་བྱེད།', false, 3), ('D', 'དྲི་མ་གསུམ་རྟེན་པར་བྱེད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_32';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མེ་དྲོད་ཟེར་མི་འདི་ མཁྲིས་པ་རིགས་ལྔ་ནང་ ག་འདི་ལུ་བཤད་ག།', null, 'Digestive heat (me-drod) is called the digestive bile, first of the five biles. Source: Tsawa_do_and_druba_lue PDF p.68 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_33', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མཐོང་བྱེད་མཁྲིས་པ།', false, 1), ('B', 'འཇུ་བྱེད་མཁྲིས་པ།', true, 2), ('C', 'མདངས་སྒྱུར་མཁྲིས་པ།', false, 3), ('D', 'སྒྲུབ་བྱེད་མཁྲིས་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_33';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མེ་དྲོད་སྟོབས་ལྡན་པའི་ཡོན་ཏན་ག་འདི་ཨིན་ན།', null, 'Strong digestive heat gives health, vigour, lustre and long life. Source: Tsawa_do_and_druba_lue PDF p.68 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_34', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ལྟོ་བ་སྦོ་ཞིང་འཚིངས།', false, 1), ('B', 'ལུས་ཟུངས་མི་འཕེལ།', false, 2), ('C', 'ནད་མེད་ཅིང་གཟི་མདངས་དང་ཚེ་འཕེལ།', true, 3), ('D', 'ཟས་མ་སྨིན་པ་ཕྱིར་འབྱུང་།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_34';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མེ་དྲོད་འདི་ ཕོ་བའི་ནང་ གནས་གང་ལུ་གནས་ག།', null, 'Digestive heat stays in the stomach at the border between digested and undigested food. Source: Tsawa_do_and_druba_lue PDF p.69 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_35', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཚིལ་དང་རུས་པའི་མཚམས།', false, 1), ('B', 'ཞུ་བ་དང་མ་ཞུ་བའི་མཚམས།', true, 2), ('C', 'སྙིང་དང་མཆིན་པའི་བར།', false, 3), ('D', 'མགོ་བོའི་ནང་།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_35';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མེ་དྲོད་བསྲུང་བའི་ཕྱིར་ ཟས་སྤྱོད་ག་འདི་བསྟེན་དགོ་ག།', null, 'Light and warm food, drink and conduct protect the digestive heat. Source: Tsawa_do_and_druba_lue PDF p.69 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_36', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཡང་ཞིང་དྲོ་བའི་ཟས་སྐོམ་སྤྱོད་ལམ།', true, 1), ('B', 'ལྕི་ཞིང་གྲང་བའི་ཟས་སྐོམ།', false, 2), ('C', 'རྩུབ་ཅིང་བསིལ་བའི་ཟས་སྐོམ།', false, 3), ('D', 'སྣུམ་ཅིང་བསིལ་བའི་ཟས་སྐོམ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_36';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཟས་སྐོམ་ཟོས་པ་ན་ ཐོག་མར་ཟས་སྐོམ་ལྟོ་བར་བཅུག་མི་རླུང་ག་འདི་ཨིན་ན།', null, 'The life wind pushes the food and drink into the stomach. Source: Tsawa_do_and_druba_lue PDF p.69 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_37', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མེ་མཉམ་རླུང་།', false, 1), ('B', 'སྲོག་གི་རླུང་།', true, 2), ('C', 'ཐུར་སེལ་རླུང་།', false, 3), ('D', 'ཁྱབ་བྱེད་རླུང་།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_37';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལྟོ་བར་ཟས་ཀྱི་གོང་བུ་བཤིག་མི་འདི་ག་འདི་ཨིན་ན།', null, 'The liquid part breaks up the lumps of food; the oily part softens it. Source: Tsawa_do_and_druba_lue PDF p.69 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_38', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'འཇུ་བྱེད་མཁྲིས་པ།', false, 1), ('B', 'སྐོམ་གྱི་ཆ་ཤས།', true, 2), ('C', 'སྣུམ་པའི་རང་བཞིན།', false, 3), ('D', 'མེ་མཉམ་རླུང་།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_38';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འཇུ་བྱེད་མེའི་རང་བཞིན་བུས་ཏེ་ ཕོ་བའི་ནང་ཟས་བསྐོལ་མི་རླུང་ག་འདི་ཨིན་ན།', null, 'The fire-accompanying wind fans the digestive bile so it cooks the food like a medicine decoction. Source: Tsawa_do_and_druba_lue PDF p.69 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_39', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གྱེན་རྒྱུ་རླུང་།', false, 1), ('B', 'སྲོག་འཛིན་རླུང་།', false, 2), ('C', 'མེ་དང་མཉམ་པའི་རླུང་།', true, 3), ('D', 'ཐུར་སེལ་རླུང་།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_39';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཟས་འཇུ་བའི་ཚེ་ ཐོག་མར་ཟས་མྱག་པར་བྱེད་མི་ཉེས་པ་ག་འདི་ཨིན་ན།', null, 'First, phlegm (the myag-byed type) grinds the food. Source: Tsawa_do_and_druba_lue PDF p.70 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_40', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མདངས་སྒྱུར་མཁྲིས་པ།', false, 1), ('B', 'བད་ཀན་མྱག་བྱེད།', true, 2), ('C', 'འཇུ་བྱེད་མཁྲིས་པ།', false, 3), ('D', 'མེ་མཉམ་རླུང་།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_40';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཟས་འཇུ་བའི་དང་པོའི་རིམ་པ་ལུ་ རོ་གང་ཤས་ཆེ་བར་འགྱུར་ག།', null, 'After the first stage the taste is sweet. Source: Tsawa_do_and_druba_lue PDF p.70 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_41', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྐྱུར་བ།', false, 1), ('B', 'ཁ་བ།', false, 2), ('C', 'ཚ་བ།', false, 3), ('D', 'མངར་བ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_41';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཟས་འཇུ་བའི་བར་ཆའི་རིམ་པ་ལུ་ མཁྲིས་པས་བཞུས་པའི་རོ་ག་འདི་ཨིན་ན།', null, 'After the middle stage (digestive bile) the taste is sour. Source: Tsawa_do_and_druba_lue PDF p.70 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_42', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཁ་བ།', false, 1), ('B', 'མངར་བ།', false, 2), ('C', 'སྐྱུར་བ།', true, 3), ('D', 'ལན་ཚྭ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_42';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཟས་འཇུ་བའི་མཐའ་མའི་རིམ་པ་ལུ་ དྭངས་སྙིགས་ཕྱེ་བའི་ཚེ་ རོ་ག་འདི་ལུ་འགྱུར་ག།', null, 'At the last stage the taste turns bitter (kha-ba), which in turn generates wind. Source: Tsawa_do_and_druba_lue PDF p.70 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_43', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྐྱུར་བ།', false, 1), ('B', 'མངར་བ།', false, 2), ('C', 'ཚ་བ།', false, 3), ('D', 'ཁ་བ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_43';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཟས་ཀྱི་སྙིགས་མ་སླ་བ་ག་འདི་ལུ་འགྱུར་ག།', null, 'The refined waste becomes urine, the coarse waste faeces. Source: Tsawa_do_and_druba_lue PDF p.71 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_44', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རྔུལ།', false, 1), ('B', 'ཁྲག', false, 2), ('C', 'གཅི་བ།', true, 3), ('D', 'བཤང་བ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_44';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཟས་ཀྱི་དྭངས་མ་ཁྲག་ཏུ་འགྱུར་མི་ གནས་ག་འདི་ཨིན་ན།', null, 'Essence reaches the liver and becomes blood there. Source: Tsawa_do_and_druba_lue PDF p.71 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_45', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མཁལ་མ།', false, 1), ('B', 'ཕོ་བ།', false, 2), ('C', 'སྙིང་།', false, 3), ('D', 'མཆིན་པ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_45';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཁྲག་གི་རྗེས་ལུ་ ལུས་ཟུངས་ག་འདི་ལུ་འགྱུར་ག།', null, 'Blood becomes flesh. Source: Tsawa_do_and_druba_lue PDF p.71 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_46', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རྐང་མར།', false, 1), ('B', 'ཤ།', true, 2), ('C', 'རུས་པ།', false, 3), ('D', 'ཚིལ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_46';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཚིལ་ལས་ལུས་ཟུངས་ག་འདི་ལུ་འགྱུར་ག།', null, 'Fat becomes bone. Source: Tsawa_do_and_druba_lue PDF p.71 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_47', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཤ།', false, 1), ('B', 'ཁུ་བ།', false, 2), ('C', 'རྐང་མར།', false, 3), ('D', 'རུས་པ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_47';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རུས་པ་ལས་ལུས་ཟུངས་ག་འདི་འཕེལ་ག།', null, 'Bone becomes marrow, and marrow becomes semen. Source: Tsawa_do_and_druba_lue PDF p.71 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_48', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཚིལ།', false, 1), ('B', 'ཁུ་བ།', false, 2), ('C', 'རྐང་མར།', true, 3), ('D', 'ཁྲག', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_48';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཟས་ཀྱི་དྭངས་མ་ལས་ ལུས་ཟུངས་བདུན་པ་ཁུ་བའི་བར་དུ་འགྱུར་ནི་ལུ་ ཞག་ག་ཚད་ལེན་ག།', null, 'Roughly six days: one stage per day. Source: Tsawa_do_and_druba_lue PDF p.72 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_49', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཞག་གསུམ།', false, 1), ('B', 'ཞག་བདུན།', false, 2), ('C', 'ཞག་དྲུག', true, 3), ('D', 'ཞག་བཅུ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_49';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཟས་ཟོས་པའི་ཞག་དང་པོ་ལུ་ དྭངས་མ་ག་འདི་ལུ་འགྱུར་ག།', null, 'Day 1 becomes blood, day 2 flesh, day 3 fat, day 4 bone, day 5 marrow, day 6 semen. Source: Tsawa_do_and_druba_lue PDF p.72 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_50', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རུས་པ།', false, 1), ('B', 'ཚིལ།', false, 2), ('C', 'ཤ།', false, 3), ('D', 'ཁྲག', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_50';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལུས་ཟུངས་བདུན་པ་ཁུ་བའི་ཡང་དྭངས་མཐར་ཕྱིན་པ་འདི་ག་འདི་ཟེར་ག།', null, 'The finest essence of semen is lustre (mdangs); it rests in the heart, pervades the body and gives long life. Source: Tsawa_do_and_druba_lue PDF p.72 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_51', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མདངས།', true, 1), ('B', 'དྲོད།', false, 2), ('C', 'སྟོབས།', false, 3), ('D', 'སྙིགས་མ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_51';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རུས་པའི་སྙིགས་མ་ག་འདི་ཨིན་ན།', null, 'Waste of bone: teeth, nails and body hair. Source: Tsawa_do_and_druba_lue PDF p.72 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_52', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མིག་དང་རྣ་བའི་དྲི་མ།', false, 1), ('B', 'ཞག་དང་རྔུལ།', false, 2), ('C', 'ཕོ་བའི་བད་ཀན།', false, 3), ('D', 'སོ་དང་སེན་མོ་དང་བ་སྤུ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_52';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'གནོད་བྱེད་ཉེས་པའི་རྣམ་པ་ལ་དབྱེ་བ་ལ་སོགས་པ་ ག་ཚད་ལས་བཤད་ག།', null, 'The harmful nyes-pa is explained under 8 headings (division, formation in the womb, nature, digestive heat, abdomen, location, function, characteristics). Source: Tsawa_do_and_druba_lue PDF p.73 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_53', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༣', false, 1), ('B', '༨', true, 2), ('C', '༧', false, 3), ('D', '༥', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_53';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རླུང་གི་རྒྱུ་ཡུན་རིང་པོ་ག་འདི་ཨིན་ན།', null, 'The three poisons as causes: desire for wind, hatred for bile, ignorance for phlegm. Source: Tsawa_do_and_druba_lue PDF p.73 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_54', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གཏི་མུག', false, 1), ('B', 'ཞེ་སྡང་།', false, 2), ('C', 'འདོད་ཆགས།', true, 3), ('D', 'ང་རྒྱལ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_54';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བད་ཀན་གྱི་རྒྱུ་ག་འདི་ཨིན་ན།', null, 'Ignorance (gti-mug) is the cause of phlegm. Source: Tsawa_do_and_druba_lue PDF p.73 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_55', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གཏི་མུག', true, 1), ('B', 'ཞེ་སྡང་།', false, 2), ('C', 'འདོད་ཆགས།', false, 3), ('D', 'ཕྲག་དོག', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_55';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བད་ཀན་གྱི་གཉེན་པོ་སྨན་གྱི་རིགས་ག་འདི་ཨིན་ན།', null, 'The antidotes are earth medicine, water medicine and fire medicine, in order for wind, bile and phlegm. Source: Tsawa_do_and_druba_lue PDF p.73 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_56', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མེ་སྨན།', true, 1), ('B', 'ས་སྨན།', false, 2), ('C', 'ཆུ་སྨན།', false, 3), ('D', 'རླུང་སྨན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_56';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རླུང་རིགས་ལྔ་ནང་ མི་ཚུད་མི་འདི་ག་འདི་ཨིན་ན།', null, 'The five winds: life-sustaining, ascending, pervading, fire-accompanying, downward-clearing. ''Digestive'' is a bile. Source: Tsawa_do_and_druba_lue PDF p.74 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_57', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྲོག་འཛིན།', false, 1), ('B', 'འཇུ་བྱེད།', true, 2), ('C', 'ཐུར་སེལ།', false, 3), ('D', 'ཁྱབ་བྱེད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_57';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མཁྲིས་པ་རིགས་ལྔ་ནང་ མི་ཚུད་མི་འདི་ག་འདི་ཨིན་ན།', null, 'The five biles: digestive, colour-changing, accomplishing, seeing, complexion-clearing. ''Pervading'' is a wind. Source: Tsawa_do_and_druba_lue PDF p.74 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_58', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཁྱབ་བྱེད།', true, 1), ('B', 'མཐོང་བྱེད།', false, 2), ('C', 'མདངས་སྒྱུར།', false, 3), ('D', 'འཇུ་བྱེད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_58';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བད་ཀན་རིགས་ལྔ་ནང་ མི་ཚུད་མི་འདི་ག་འདི་ཨིན་ན།', null, 'The five phlegms: supporting, grinding, experiencing, satisfying, connecting. ''Accomplishing'' is a bile. Source: Tsawa_do_and_druba_lue PDF p.74 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_59', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཚིམ་བྱེད།', false, 1), ('B', 'སྒྲུབ་བྱེད།', true, 2), ('C', 'མྱག་བྱེད།', false, 3), ('D', 'རྟེན་བྱེད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_59';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལུས་ཀྱི་རྒྱུ་གཙོ་བོ་ཐོག་མར་ཆགས་པའི་སྐབས་ ག་འདི་ཨིན་ན།', null, 'The body first forms from the father''s semen and the mother''s blood, which hold the three nyes-pa. Source: Tsawa_do_and_druba_lue PDF p.74 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_60', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཕའི་ཁུ་བ་དང་མའི་ཁྲག', true, 1), ('B', 'ཟས་ཀྱི་དྭངས་མ་དང་ཆུ།', false, 2), ('C', 'ཕའི་ཁྲག་དང་མའི་ཁུ་བ།', false, 3), ('D', 'སྲོག་རླུང་དང་མེ་དྲོད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_60';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལུས་ཀྱི་རང་བཞིན་དབྱེ་བ་ག་ཚད་ཡོད་ག།', null, 'Seven constitutions: three pure, three of two combined, and one of all three. Source: Tsawa_do_and_druba_lue PDF p.82 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_61', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༣', false, 1), ('B', '༥', false, 2), ('C', '༧', true, 3), ('D', '༩', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_61';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རླུང་ཤས་ཆེ་བའི་མིའི་ལུས་བོངས་ག་དེ་སྦེ་ཨིན་ན།', null, 'Wind constitution: small body; bile medium; phlegm large. Source: Tsawa_do_and_druba_lue PDF p.74 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_62', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཆུང་བ།', true, 1), ('B', 'འབྲིང་པོ།', false, 2), ('C', 'ཆེན་པོ།', false, 3), ('D', 'ཧ་ཅང་ཆེན་པོ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_62';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བད་ཀན་ཤས་ཆེ་བའི་མིའི་ལུས་བོངས་ག་དེ་སྦེ་ཨིན་ན།', null, 'Phlegm constitution gives a large body. Source: Tsawa_do_and_druba_lue PDF p.74 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_63', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'འབྲིང་པོ།', false, 1), ('B', 'ཧ་ཅང་ཆུང་བ།', false, 2), ('C', 'ཆུང་བ།', false, 3), ('D', 'ཆེན་པོ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_63';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རང་བཞིན་བདུན་ནང་ ཡོན་ཏན་མཆོག་ཏུ་གྱུར་པ་འདི་ག་འདི་ཨིན་ན།', null, 'The constitution with all three combined has the best qualities and is the most excellent. Source: Tsawa_do_and_druba_lue PDF p.84 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_64', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རླུང་རྐྱང་པ།', false, 1), ('B', 'རླུང་མཁྲིས་ལྡན།', false, 2), ('C', 'མཁྲིས་པ་རྐྱང་པ།', false, 3), ('D', 'ཉེས་པ་གསུམ་ག་འདུས་པ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_64';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རང་བཞིན་རྐྱང་པ་གསུམ་ནང་ མཆོག་ཏུ་བཤད་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Among the three pure types the phlegm type is called the best, then bile, then wind. Source: Tsawa_do_and_druba_lue PDF p.84 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_65', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རླུང་།', false, 1), ('B', 'བད་ཀན།', true, 2), ('C', 'མཁྲིས་པ།', false, 3), ('D', 'ཆ་མཉམ་ཅིག་མེད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_65';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཤ་སྐེམ་ལ་མདོག་སྔོ་ཞིང་སྨྲ་བ་མང་བའི་མི་འདི་ མཚན་ཉིད་གང་གི་ཨིན་ན།', null, 'A thin, bluish, talkative person with joints that creak is of wind constitution. Source: Tsawa_do_and_druba_lue PDF p.83 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_66', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཆ་མཉམ།', false, 1), ('B', 'བད་ཀན།', false, 2), ('C', 'རླུང་།', true, 3), ('D', 'མཁྲིས་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_66';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྐྲ་དང་ལུས་མདོག་སེར་ལ་བློ་རྣོ་ཞིང་ང་རྒྱལ་ཆེ་བའི་མི་འདི་ མཚན་ཉིད་གང་གི་ཨིན་ན།', null, 'Strong thirst and hunger, yellow hair and skin, sharp mind, pride and much sweat describe the bile type. Source: Tsawa_do_and_druba_lue PDF p.83 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_67', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'བད་ཀན།', false, 1), ('B', 'མཁྲིས་པ།', true, 2), ('C', 'ཆ་མཉམ།', false, 3), ('D', 'རླུང་།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_67';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཤ་རྒྱས་ཤིང་ཚེ་རིང་ནོར་མང་ལ་གཉིད་མཐུག་པའི་མི་འདི་ མཚན་ཉིད་གང་གི་ཨིན་ན།', null, 'A cool body, plump, pale, long-lived, wealthy, sleeping deeply and enduring hunger and thirst is the phlegm type. Source: Tsawa_do_and_druba_lue PDF p.83 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_68', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མཁྲིས་པ།', false, 1), ('B', 'རླུང་མཁྲིས།', false, 2), ('C', 'བད་ཀན།', true, 3), ('D', 'རླུང་།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_68';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མཁྲིས་པའི་རང་བཞིན་ཅན་ལུ་མཚན་ཉིད་མཐུན་པའི་སེམས་ཅན་ག་འདི་ཨིན་ན།', null, 'Bile type resembles the tiger and the monkey (also the yaksha and the cat). Source: Tsawa_do_and_druba_lue PDF p.83 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_69', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'བྱ་རྒོད་དང་ཁྭ།', false, 1), ('B', 'ར་དང་ལུག', false, 2), ('C', 'སེང་གེ་དང་གླང་པོ་ཆེ།', false, 3), ('D', 'སྟག་དང་སྤྲེའུ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_69';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རླུང་གི་རང་བཞིན་ཅན་ལུ་མཚན་ཉིད་མཐུན་པའི་སེམས་ཅན་ག་འདི་ཨིན་ན།', null, 'Wind type resembles the vulture and the crow (also dog and jackal). Source: Tsawa_do_and_druba_lue PDF p.83 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_70', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'བྱ་རྒོད་དང་ཁྭ།', true, 1), ('B', 'སེང་གེ་དང་གླང་པོ་ཆེ།', false, 2), ('C', 'བ་ལང་དང་རྟ།', false, 3), ('D', 'སྟག་དང་སྤྲེའུ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_70';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བད་ཀན་གྱི་རང་བཞིན་ཅན་ལུ་མཚན་ཉིད་མཐུན་པའི་སེམས་ཅན་ག་འདི་ཨིན་ན།', null, 'Phlegm type resembles the lion, the buffalo bull, the elephant and the garuda. Source: Tsawa_do_and_druba_lue PDF p.84 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_71', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'བྱ་རྒོད་དང་ཁྭ།', false, 1), ('B', 'སེང་གེ་དང་གླང་པོ་ཆེ།', true, 2), ('C', 'སྟག་དང་སྤྲེའུ།', false, 3), ('D', 'ཁྱི་དང་ཝ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_71';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མཁྲིས་པའི་རང་བཞིན་ཅན་གྱིས་ རོ་ག་འདི་དག་ལུ་ལྷག་པར་སྲེད་ག།', null, 'Bile type craves sweet, bitter, astringent and cooling foods. Source: Tsawa_do_and_druba_lue PDF p.83 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_72', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ལན་ཚྭ་དང་སྐྱུར་བ་དང་སྣུམ་པ་དང་ལྕི་བ།', false, 1), ('B', 'མངར་བ་དང་སྐྱུར་བ་དང་ཁ་བ་དང་ཚ་བ།', false, 2), ('C', 'ཚ་བ་དང་སྐྱུར་བ་དང་བསྐ་བ་དང་རྩུབ་པ།', false, 3), ('D', 'མངར་བ་དང་ཁ་བ་དང་བསྐ་བ་དང་བསིལ་བ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_72';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བད་ཀན་གྱི་རང་བཞིན་ཅན་གྱིས་ རོ་ག་འདི་དག་ལུ་ལྷག་པར་སྲེད་ག།', null, 'Phlegm type craves hot, sour, astringent and rough foods. Source: Tsawa_do_and_druba_lue PDF p.84 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_73', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མངར་བ་དང་སྐྱུར་བ་དང་ཁ་བ་དང་ཚ་བ།', false, 1), ('B', 'ཚ་བ་དང་སྐྱུར་བ་དང་བསྐ་བ་དང་རྩུབ་པ།', true, 2), ('C', 'ལན་ཚྭ་དང་སྐྱུར་བ་དང་སྣུམ་པ་དང་ལྕི་བ།', false, 3), ('D', 'མངར་བ་དང་ཁ་བ་དང་བསྐ་བ་དང་བསིལ་བ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_73';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཕོ་བའི་མེ་དྲོད་ མཁྲིས་པ་འཇུ་བྱེད་སྟོབས་ཆེ་བའི་ཚེ་ ག་དེ་སྦེ་ཨིན་ན།', null, 'Strong digestive bile makes the stomach heat very sharp. Source: Tsawa_do_and_druba_lue PDF p.75 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_74', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རྟག་ཏུ་མཉམ་པ།', false, 1), ('B', 'ཤིན་ཏུ་རྣོ་བ།', true, 2), ('C', 'ཆུང་བ།', false, 3), ('D', 'མི་སྙོམས་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_74';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བད་ཀན་མྱག་བྱེད་སྟོབས་ཆེ་བའི་ཚེ་ ཕོ་བའི་མེ་དྲོད་ག་དེ་སྦེ་ཨིན་ན།', null, 'Strong phlegm makes the stomach heat weak. Source: Tsawa_do_and_druba_lue PDF p.75 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_75', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རྟག་ཏུ་མཉམ་པ།', false, 1), ('B', 'ཤིན་ཏུ་རྣོ་བ།', false, 2), ('C', 'མི་སྙོམས་པ།', false, 3), ('D', 'ཆུང་བ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_75';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལྟོ་བ་སྲ་བའི་རྒྱུ་ག་འདི་ཨིན་ན།', null, 'Excess wind makes the abdomen hard (hard to purge), bile makes it soft, phlegm medium. Source: Tsawa_do_and_druba_lue PDF p.75 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_76', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རླུང་ཤས་ཆེ་བ།', true, 1), ('B', 'ཉེས་པ་གསུམ་ཆ་མཉམ་པ།', false, 2), ('C', 'མཁྲིས་པ་ཤས་ཆེ་བ།', false, 3), ('D', 'བད་ཀན་ཤས་ཆེ་བ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_76';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཉེས་པ་གསུམ་གྱི་གནས་ས་ནང་ རླུང་གི་གནས་ས་ག་འདི་ཨིན་ན།', null, 'Wind is seated below the navel. Source: Tsawa_do_and_druba_lue PDF p.76 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_77', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྙིང་གའི་སྟེང་ཕྱོགས།', false, 1), ('B', 'མགོ་བོ་ལས་སྟེང་།', false, 2), ('C', 'ལྟེ་བའི་འོག་ཕྱོགས།', true, 3), ('D', 'སྙིང་ག་དང་ལྟེ་བའི་བར།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_77';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མཁྲིས་པའི་གནས་ས་གཙོ་བོ་ག་འདི་ཨིན་ན།', null, 'Bile is seated between the heart and the navel. Source: Tsawa_do_and_druba_lue PDF p.76 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_78', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྙིང་ག་དང་ལྟེ་བའི་བར།', true, 1), ('B', 'རྐང་མཐིལ།', false, 2), ('C', 'སྙིང་གའི་སྟེང་ཕྱོགས།', false, 3), ('D', 'ལྟེ་བའི་འོག་ཕྱོགས།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_78';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བད་ཀན་གྱི་གནས་ས་གཙོ་བོ་ག་འདི་ཨིན་ན།', null, 'Phlegm is seated above the heart. Source: Tsawa_do_and_druba_lue PDF p.76 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_79', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྙིང་ག་དང་ལྟེ་བའི་བར།', false, 1), ('B', 'རྐང་ལག', false, 2), ('C', 'སྙིང་གའི་སྟེང་ཕྱོགས།', true, 3), ('D', 'ལྟེ་བའི་འོག་ཕྱོགས།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_79';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རླུང་གི་ལས་ག་འདི་ཨིན་ན།', null, 'Wind: breathing out and in, moving the body, expelling waste, carrying the constituents and clearing the senses. Source: Tsawa_do_and_druba_lue PDF p.76 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_80', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ལུས་བརྟན་ཞིང་འཇམ་སྣུམ།', false, 1), ('B', 'དབུགས་འབྱིན་རྔུབ་དང་ལུས་ལ་བསྐྱོད་པ།', true, 2), ('C', 'བཀྲེས་སྐོམ་དང་ལུས་དྲོད།', false, 3), ('D', 'གཉིད་ལོག་དང་ཚིགས་འབྲེལ་བ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_80';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མཁྲིས་པའི་ལས་ག་འདི་ཨིན་ན།', null, 'Bile: hunger, thirst, digestion, body heat, lustre, courage and clear intellect. Source: Tsawa_do_and_druba_lue PDF p.76 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_81', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གཉིད་ལོག་དང་ཚིགས་འབྲེལ།', false, 1), ('B', 'དབུགས་འབྱིན་རྔུབ་དང་འདུ་བྱེད།', false, 2), ('C', 'ལུས་བརྟན་པ་དང་འཇམ་སྣུམ།', false, 3), ('D', 'བཀྲེས་སྐོམ་དང་འཇུ་བ་དང་ལུས་དྲོད་མདངས།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_81';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བད་ཀན་གྱི་ལས་ག་འདི་ཨིན་ན།', null, 'Phlegm: firm body and mind, sleep, linked joints, endurance, a smooth and oily body. Source: Tsawa_do_and_druba_lue PDF p.76 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_82', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གཉིད་ལོག་པ་དང་ཚིགས་འབྲེལ་བ་དང་བཟོད་པ།', true, 1), ('B', 'བཀྲེས་སྐོམ་དང་ལུས་དྲོད།', false, 2), ('C', 'སྙིང་དཔའ་དང་བློ་རྣོ་བ།', false, 3), ('D', 'དབུགས་འབྱིན་རྔུབ་དང་འདུ་བྱེད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_82';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྲོག་འཛིན་རླུང་གི་གནས་ས་གཙོ་བོ་ག་འདི་ཨིན་ན།', null, 'The life-sustaining wind sits at the crown of the head. Source: Tsawa_do_and_druba_lue PDF p.77 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_83', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ལྟེ་བ།', false, 1), ('B', 'སྙིང་།', false, 2), ('C', 'བྲང་།', false, 3), ('D', 'སྤྱི་བོ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_83';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'གྱེན་དུ་རྒྱུ་བའི་རླུང་གི་གནས་ས་ག་འདི་ཨིན་ན།', null, 'The ascending wind sits in the chest; it helps speech, strength and memory. Source: Tsawa_do_and_druba_lue PDF p.78 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_84', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'བྲང་།', true, 1), ('B', 'སྙིང་།', false, 2), ('C', 'སྤྱི་བོ།', false, 3), ('D', 'ཕོ་བ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_84';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མེ་དང་མཉམ་པའི་རླུང་གི་གནས་ས་ག་འདི་ཨིན་ན།', null, 'The fire-accompanying wind sits in the stomach and helps digestion. Source: Tsawa_do_and_druba_lue PDF p.78 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_85', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'བྲང་།', false, 1), ('B', 'ཕོ་བ།', true, 2), ('C', 'སྙིང་།', false, 3), ('D', 'གཞང་།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_85';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བད་ཀན་གྱི་མཚན་ཉིད་ག་འདི་ཨིན་ན།', null, 'Phlegm: oily, cool, heavy, blunt, smooth, stable and sticky. Source: Tsawa_do_and_druba_lue PDF p.80 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_86', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རྩུབ་ཅིང་ཚ་ལ་ལྕི་རྟུལ་བརྟན།', false, 1), ('B', 'རྩུབ་ཅིང་ཡང་ལ་གྲང་ཕྲ་སྲ་གཡོ།', false, 2), ('C', 'སྣུམ་ཞིང་བསིལ་ལ་ལྕི་རྟུལ་འཇམ་བརྟན་འབྱར་བ།', true, 3), ('D', 'སྣུམ་རྣོ་ཚ་ཡང་དྲི་ང་འཁྲུ་གཤེར།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_86';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མཁྲིས་པའི་མཚན་ཉིད་ག་འདི་ཨིན་ན།', null, 'Bile: oily, sharp, hot, light, foul-smelling, purging and liquid. Source: Tsawa_do_and_druba_lue PDF p.80 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_87', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྣུམ་ཞིང་བསིལ་ལ་ལྕི་རྟུལ་འཇམ་བརྟན་འབྱར།', false, 1), ('B', 'སྣུམ་རྣོ་ཚ་ཡང་དྲི་ང་འཁྲུ་གཤེར།', true, 2), ('C', 'རྩུབ་རྣོ་བསིལ་ལྕི་བརྟན།', false, 3), ('D', 'རྩུབ་ཅིང་ཡང་ལ་གྲང་ཕྲ་སྲ་གཡོ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_87';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལུས་ཀྱི་དབྱེ་བ་བཞི་ནང་ མི་ཚུད་མི་འདི་ག་འདི་ཨིན་ན།', null, 'The four divisions are by support (sex), age, constitution and disease. Source: Tsawa_do_and_druba_lue PDF p.82 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_88', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྐད་ཀྱི་སྒོ་ནས་དབྱེ་བ།', true, 1), ('B', 'རྟེན་གྱི་སྒོ་ནས་དབྱེ་བ།', false, 2), ('C', 'ན་ཚོད་ཀྱི་སྒོ་ནས་དབྱེ་བ།', false, 3), ('D', 'ནད་ཀྱི་སྒོ་ནས་དབྱེ་བ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_88';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ན་ཚོད་ཀྱི་སྒོ་ནས་ བྱིས་པའི་དུས་ ལོ་ག་ཚད་ཚུན་ཆད་ཨིན་ན།', null, 'Childhood lasts to age 16. Source: Tsawa_do_and_druba_lue PDF p.82 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_89', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༢༠', false, 1), ('B', '༡༦', true, 2), ('C', '༢༥', false, 3), ('D', '༡༢', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_89';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ན་ཚོད་ཀྱི་སྒོ་ནས་ དར་མའི་དུས་ ལོ་ག་ཚད་ཚུན་ཆད་ཨིན་ན།', null, 'Growth/prime lasts to 70, then old age (on the book''s reckoning of a 100-year life). Source: Tsawa_do_and_druba_lue PDF p.82 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_90', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༥༠', false, 1), ('B', '༧༠', true, 2), ('C', '༦༠', false, 3), ('D', '༤༠', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_90';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལུས་ཀྱི་འཇིག་ལྟས་ལུ་རྣམ་པ་ག་ཚད་ཡོད་ག།', null, 'Four kinds: distant, near, uncertain and certain. Source: Tsawa_do_and_druba_lue PDF p.85 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_91', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༥', false, 1), ('B', '༣', false, 2), ('C', '༤', true, 3), ('D', '༢', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_91';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རིང་བའི་ལྟས་ནང་ མི་ཚུད་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Distant signs: messenger, dream and change in behaviour. Source: Tsawa_do_and_druba_lue PDF p.85 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_92', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྐད་ཀྱི་ལྟས།', true, 1), ('B', 'རྨི་ལམ་གྱི་ལྟས།', false, 2), ('C', 'ཕོ་ཉའི་ལྟས།', false, 3), ('D', 'རྣམ་འགྱུར་གྱི་ལྟས།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_92';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ནད་པའི་ཕོ་ཉ་བཟང་པོ་ འདི་ག་འདི་ཨིན་ན།', null, 'A monk or suitable person with clean, unblemished look is a good sign. Source: Tsawa_do_and_druba_lue PDF p.86 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_93', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'བོང་བུ་ལ་ཞོན་ནས་འོངས་པ།', false, 1), ('B', 'མཚོན་ཆ་ཐོགས་པ།', false, 2), ('C', 'བུད་མེད་དང་མ་ནིང་།', false, 3), ('D', 'དགེ་སྦྱོང་ཡང་ན་རིགས་མཐུན་པ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_93';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ནད་པའི་ཕོ་ཉའི་ནང་ འཆི་ལྟས་ཨིན་མི་འདི་ག་འདི་ཨིན་ན།', null, 'A messenger with weapons, afraid, rude or with ugly dress is a bad sign. Source: Tsawa_do_and_druba_lue PDF p.87 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_94', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མཚོན་ཆ་ལག་ཏུ་ཐོགས་པ།', true, 1), ('B', 'དགེ་སྦྱོང་།', false, 2), ('C', 'ལུས་ལ་སྐྱོན་མེད་པ།', false, 3), ('D', 'གཙང་སྦྲ་དང་ལྡན་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_94';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྨན་པ་ནད་པའི་གམ་དུ་འགྲོ་བ་ལུ་ མི་འོས་པའི་ཚེས་གྲངས་ག་འདི་ཨིན་ན།', null, 'Lunar days 6, 4 and 9 are unfavourable for setting out, as are eclipses and midnight. Source: Tsawa_do_and_druba_lue PDF p.88 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_95', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཚེས་བཅོ་ལྔ་དང་སུམ་ཅུ།', false, 1), ('B', 'ཚེས་གཅིག་གཉིས་གསུམ།', false, 2), ('C', 'ཚེས་བཅུ་དང་བཅུ་གཅིག', false, 3), ('D', 'ཚེས་དྲུག་དང་བཞི་དང་དགུ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_95';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྨི་ལམ་གྱི་དབྱེ་བ་ག་ཚད་ཡོད་ག།', null, 'Seven kinds of dreams (seen, heard, experienced, prayed for, imagined, to-come, disease-born). Source: Tsawa_do_and_druba_lue PDF p.93 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_96', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༡༢', false, 1), ('B', '༣', false, 2), ('C', '༧', true, 3), ('D', '༥', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_96';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྨི་ལམ་བདུན་ནང་ མཐོང་བ་ལ་སོགས་པའི་དང་པོ་ལྔ་པོའི་འབྲས་བུ་ག་དེ་སྦེ་ཨིན་ན།', null, 'The first five kinds (seen, heard, experienced, prayed, imagined) give no result. Source: Tsawa_do_and_druba_lue PDF p.94 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_97', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ངེས་པར་འབྱུང་།', false, 1), ('B', 'ཉིན་པར་འབྲས་བུ་སྟོན།', false, 2), ('C', 'འབྲས་བུ་མེད་ཅིང་མི་བདེན།', true, 3), ('D', 'འཆི་བ་ཁོ་ན་ངེས།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_97';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བད་ཀན་གྱི་རྨི་ལམ་འཆར་མི་དུས་ག་འདི་ཨིན་ན།', null, 'Phlegm dreams are linked to evening, bile to midnight and wind to dawn. Source: Tsawa_do_and_druba_lue PDF p.95 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_98', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྲོད།', true, 1), ('B', 'ནམ་ཕྱེད།', false, 2), ('C', 'ཉི་གུང་།', false, 3), ('D', 'ཐོ་རངས།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_98';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རླུང་གི་རྨི་ལམ་འཆར་མི་དུས་ག་འདི་ཨིན་ན།', null, 'Wind dreams occur near dawn. Source: Tsawa_do_and_druba_lue PDF p.95 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_99', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཐོ་རངས།', true, 1), ('B', 'སྲོད།', false, 2), ('C', 'ཉི་མ་ཤར་བ།', false, 3), ('D', 'ནམ་ཕྱེད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_99';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཐོ་རངས་ཀྱི་རྨི་ལམ་ལུ་ གཉིད་གཞན་གྱིས་བར་མ་ཆོད་པར་ཡིད་ལ་གསལ་ན་ ག་དེ་སྦེ་ཨིན་ན།', null, 'A clear dawn dream not interrupted by other sleep surely gives its result. Source: Tsawa_do_and_druba_lue PDF p.99 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_100', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ནམ་ཕྱེད་དང་འདྲ་བར་འབྲས་བུ་ཐག་རིང་།', false, 1), ('B', 'འབྲས་བུ་ངེས་པར་སྟོན།', true, 2), ('C', 'ཐམས་ཅད་འབྲས་བུ་མེད།', false, 3), ('D', 'བརྗེད་ངས་སུ་འགྱུར།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_100';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བད་ཀན་གྱི་རྨི་ལམ་ཁྲོད་ལུ་ ཤས་ཆེ་བར་འཆར་མི་ག་འདི་ཨིན་ན།', null, 'Phlegm dreams show water, snow, white things, women, elephants, silver and pearls. Source: Tsawa_do_and_druba_lue PDF p.96 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_101', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཆུ་དང་ཁ་བ་དང་ཕྱོགས་ཀུན་དཀར་པོ།', true, 1), ('B', 'སྔོན་པོ་དང་ནམ་མཁར་འཕུར་བ།', false, 2), ('C', 'མེ་འབར་བ་དང་གོས་དམར་པོ།', false, 3), ('D', 'རི་བོ་ཐོག་རྡོ་ཁྲག', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_101';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མཁྲིས་པའི་རྨི་ལམ་ཁྲོད་ལུ་ ཤས་ཆེ་བར་འཆར་མི་ག་འདི་ཨིན་ན།', null, 'Bile dreams show blazing fire, red and yellow things and gold. Source: Tsawa_do_and_druba_lue PDF p.95 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_102', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མེ་འབར་བ་དང་གོས་དམར་པོ་དང་སེར་པོ།', true, 1), ('B', 'གླང་པོ་ཆེ་དང་དངུལ།', false, 2), ('C', 'སྔོན་པོ་དང་ནམ་མཁར་འཕུར་བ།', false, 3), ('D', 'ཆུ་དང་ཁ་བ་དང་དཀར་པོ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_102';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རླུང་གི་རྨི་ལམ་ཁྲོད་ལུ་ ཤས་ཆེ་བར་འཆར་མི་ག་འདི་ཨིན་ན།', null, 'Wind dreams show blue and black things, flying in the sky and riding horses. Source: Tsawa_do_and_druba_lue PDF p.95 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_103', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མེ་འབར་བ་དང་གོས་དམར་པོ།', false, 1), ('B', 'ཆུ་དང་ཁ་བ་དང་དཀར་པོ།', false, 2), ('C', 'སྔོན་པོ་དང་ནག་པོ་དང་ནམ་མཁར་འཕུར་བ།', true, 3), ('D', 'གསེར་དང་བཙུན་པའི་གོས་སེར་པོ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_103';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྨི་ལམ་ན་ གཅེར་བུར་མ་ཧེ་ལ་སོགས་ཞོན་ནས་ ཕྱོགས་གང་ལུ་འགྲོ་བ་འཆི་ལྟས་ཨིན་ན།', null, 'Riding naked on a buffalo, horse or donkey toward the south (Yama''s place) is a sign of death. Source: Tsawa_do_and_druba_lue PDF p.96 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_104', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'བྱང་།', false, 1), ('B', 'ཤར།', false, 2), ('C', 'ལྷོ།', true, 3), ('D', 'ནུབ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_104';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྨི་ལམ་བཟང་པོ་ལུ་ ཕྱོགས་གང་ལུ་འགྲོ་བ་ཨིན་ན།', null, 'Going toward the north or the east in a dream is a good sign. Source: Tsawa_do_and_druba_lue PDF p.100 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_105', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'བྱང་ཡང་ན་ཤར།', true, 1), ('B', 'ནུབ་དང་ལྷོ།', false, 2), ('C', 'ལྷོ།', false, 3), ('D', 'ལྷོ་ཤར།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_105';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འཆི་ལྟས་ཀྱི་རྨི་ལམ་ཨིན་མི་འདི་ག་འདི་ཨིན་ན།', null, 'A palm or thorn tree growing from the heart is a bad dream. Source: Tsawa_do_and_druba_lue PDF p.96 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_106', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ལྷ་དང་ཕ་མས་མཆོད་པ་བྱེད་པ།', false, 1), ('B', 'རི་བོ་མཐོན་པོ་ལ་འཛེག་པ།', false, 2), ('C', 'ཆུ་བོ་ཆེན་པོ་བརྒལ་བ།', false, 3), ('D', 'སྙིང་གར་ཏཱ་ལའི་ཤིང་སྐྱེས་པ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_106';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྨི་ལམ་བཟང་པོ་ཨིན་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Climbing a fruit-bearing tree is a good dream. Source: Tsawa_do_and_druba_lue PDF p.100 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_107', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཆུས་ཁྱེར་ནས་འདམ་དུ་བྱིང་པ།', false, 1), ('B', 'གཤིན་པོ་དང་ཆང་འཐུང་བ།', false, 2), ('C', 'འབྲས་བུ་དང་བཅས་པའི་ཤིང་ལ་འཛེག་པ།', true, 3), ('D', 'སྤྱི་བོར་བྱ་ཚང་སྐྱེས་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_107';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྨི་ལམ་ངན་པ་རྨིས་པའི་རྗེས་ལུ་ སྦྱིན་པ་དང་སྦྱིན་སྲེག་བྱས་པའི་ཕན་ཡོན་ག་འདི་ཨིན་ན།', null, 'Giving and fire offerings after a bad dream lessen its result. Source: Tsawa_do_and_druba_lue PDF p.94 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_108', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ནད་འཕེལ་བར་འགྱུར།', false, 1), ('B', 'ཁྱད་པར་མེད།', false, 2), ('C', 'རྨི་ལམ་ངན་པའི་འབྲས་བུ་ཆེ་བར་འགྱུར།', false, 3), ('D', 'རྨི་ལམ་ངན་པའི་འབྲས་བུ་ཆུང་བར་འགྱུར།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_108';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྨི་ལམ་ངན་པ་མཐོང་བའི་རྒྱུ་མཚན་ག་འདི་ཨིན་ན།', null, 'Bad dreams arise because disease blocks the pores in which the mind moves. Source: Tsawa_do_and_druba_lue PDF p.98 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_109', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ལུས་ཀྱི་དྲོད་འཕེལ་བ།', false, 1), ('B', 'ཡིད་འཇུག་པའི་བུ་ག་ནད་ཀྱིས་བཀག་པ།', true, 2), ('C', 'སྤྱོད་ལམ་ལེགས་པར་བསྟེན་པ།', false, 3), ('D', 'ཟས་ཀྱི་དྭངས་མ་རྒྱས་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_109';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ནད་མེད་པའི་མི་ཅིག་ལུ་ སྨན་པ་དང་བླ་མ་ལུ་རྒྱུ་མེད་པར་སྡང་བ་འདི་ མཚན་ཉིད་གང་གི་ཨིན་ན།', null, 'Sudden unreasoned hatred of doctor, medicine, lama or friends is a change-of-behaviour sign. Source: Tsawa_do_and_druba_lue PDF p.101 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_110', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཕོ་ཉའི་འཆི་ལྟས།', false, 1), ('B', 'རྨི་ལམ་གྱི་འཆི་ལྟས།', false, 2), ('C', 'ཤིས་པའི་ལྟས།', false, 3), ('D', 'རྣམ་འགྱུར་གྱི་འཆི་ལྟས།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_110';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཉི་མ་ལུ་འདུག་པའི་ཚེ་ གྲིབ་མ་མེད་པའམ་ མེ་ལོང་ནང་གཟུགས་བརྙན་མི་འཆར་བ་འདི་ག་དེ་སྦེ་ཨིན་ན།', null, 'No shadow in the sun or no reflection in mirror or water foretells a death soon. Source: Tsawa_do_and_druba_lue PDF p.102 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_111', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རིང་པོ་མ་ལོན་པར་འཆི་བའི་ལྟས།', true, 1), ('B', 'འཚོ་བ་རིང་བའི་ལྟས།', false, 2), ('C', 'ནད་མེད་པའི་ལྟས།', false, 3), ('D', 'ཤིས་པའི་ལྟས།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_111';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'དཔྲལ་བའམ་མཆུ་སོར་ ཟླ་བ་ཚེས་པ་ལྟ་བུའི་རྩ་རིས་སྔོན་མེད་སྣང་ན་ ག་ཚད་ནང་འཆི་ག།', null, 'Such a crescent-like line on the forehead or upper lip means death within six months. Source: Tsawa_do_and_druba_lue PDF p.104 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_112', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ལོ་གཅིག', false, 1), ('B', 'ཞག་དྲུག', false, 2), ('C', 'ཟླ་བ་དྲུག', true, 3), ('D', 'ཟླ་བ་གཅིག', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_112';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ནད་མེད་པ་ལུ་སྤྱི་བོ་ལུ་སྐྲ་མཚམས་གསར་དུ་བྱེ་བ་སྣང་ན་ ཞག་ག་ཚད་ནང་འཆི་ག།', null, 'A new parting of the hair on the crown in a healthy person means death within six days (three if sick). Source: Tsawa_do_and_druba_lue PDF p.105 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_113', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཞག་དྲུག', true, 1), ('B', 'ཞག་སུམ་ཅུ།', false, 2), ('C', 'ཞག་བཅུ།', false, 3), ('D', 'ཞག་གསུམ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_113';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཁྲུས་བྱས་ཀྱང་སྙིང་ག་མྱུར་དུ་སྐམ་པ་འདི་ ག་ཚད་ནང་འཆི་ག།', null, 'If the chest dries quickly after a bath, death follows within half a month. Source: Tsawa_do_and_druba_lue PDF p.105 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_114', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ལོ་གཅིག', false, 1), ('B', 'ཟླ་བ་གཅིག', false, 2), ('C', 'ཟླ་བ་ཕྱེད།', true, 3), ('D', 'ཟླ་བ་དྲུག', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_114';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འཆི་ལྟས་ནང་ རྣ་བའི་སྒྲ་དོར་བ་ ཞག་ག་ཚད་ཨིན་ན།', null, 'Ear loses sound 6 days, tongue taste 5, eye 4, nose smell 3, touch 2 days before death. Source: Tsawa_do_and_druba_lue PDF p.109 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_115', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཞག་དྲུག', true, 1), ('B', 'ཞག་གསུམ།', false, 2), ('C', 'ཞག་བཞི།', false, 3), ('D', 'ཞག་བཅུ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_115';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཤིན་ཏུ་ཉེ་བའི་ལྟས་ནང་ ས་ནུས་ཆུ་ལ་ཐིམ་པའི་རྟགས་ག་འདི་ཨིན་ན།', null, 'Earth into water: forms can no longer be seen. Source: Tsawa_do_and_druba_lue PDF p.107 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_116', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ལུས་ཀྱི་དྲོད་སྡུད་པ།', false, 1), ('B', 'ཕྱི་དབུགས་ཆད་པ།', false, 2), ('C', 'བུ་ག་སྐམ་པ།', false, 3), ('D', 'གཟུགས་ཀྱི་རྣམ་པ་མི་མཐོང་བ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_116';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མེའི་ནུས་པ་རླུང་ལ་ཐིམ་པའི་རྟགས་ག་འདི་ཨིན་ན།', null, 'Fire into wind: the body''s warmth withdraws. Source: Tsawa_do_and_druba_lue PDF p.107 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_117', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'བུ་ག་སྐམ་པ།', false, 1), ('B', 'ཕྱི་དབུགས་ཆད་པ།', false, 2), ('C', 'ལུས་ཀྱི་དྲོད་རྣམས་སྡུད་པ།', true, 3), ('D', 'གཟུགས་ཀྱི་རྣམ་པ་མི་མཐོང་བ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_117';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མིག་གི་དབང་པོ་ཉམས་པའི་ཚེ་ གཟུགས་ག་འདི་ལུ་ཐིམ་པར་འགྱུར་ག།', null, 'Eye faculty fails, form fades into sound; ear into smell; nose into taste; tongue into touch. Source: Tsawa_do_and_druba_lue PDF p.108 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_118', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རོ།', false, 1), ('B', 'རེག་བྱ།', false, 2), ('C', 'དྲི།', false, 3), ('D', 'སྒྲ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_118';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ངེས་པའི་འཆི་ལྟས་ནང་ ཤོར་ན་འཆི་བར་ངེས་པའི་ཟུངས་གསུམ་ག་འདི་ཨིན་ན།', null, 'Loss of the outer (flesh), inner (food) and secret (channel/life) supports means certain death. Source: Tsawa_do_and_druba_lue PDF p.109 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_119', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཚིལ་དང་ཁུ་བ་དང་རྐང་མར།', false, 1), ('B', 'ཁྲག་དང་ཤ་དང་རུས་པ།', false, 2), ('C', 'བཤང་དང་གཅི་དང་རྔུལ།', false, 3), ('D', 'ཤ་དང་ཟས་དང་རྩ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_119';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མ་ངེས་པའི་འཆི་ལྟས་ ནད་ཞི་བའི་ཚེ་ ག་དེ་སྦེ་འགྱུར་ག།', null, 'Uncertain signs fade when the disease is calmed by treatment. Source: Tsawa_do_and_druba_lue PDF p.109 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_120', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྨན་མི་འགྲུབ།', false, 1), ('B', 'འཆི་ལྟས་ཀྱང་ཞི་བར་འགྱུར།', true, 2), ('C', 'འཆི་བར་ངེས།', false, 3), ('D', 'འཆི་ལྟས་འཕེལ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_120';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རིང་བ་དང་མ་ངེས་པའི་འཆི་ལྟས་ལུ་ བཟློག་ཐབས་ག་འདི་ཨིན་ན།', null, 'Distant and uncertain signs can be reversed by accumulating merit, readings and practice. Source: Tsawa_do_and_druba_lue PDF p.111 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_121', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྨན་དཔྱད་བྱ་མི་དགོ།', false, 1), ('B', 'སྨན་པ་ཁོ་ན་མི་དགོ།', false, 2), ('C', 'འཆི་བསླུ་ཁོ་ན་བྱ།', false, 3), ('D', 'བསོད་ནམས་ཀྱི་ཚོགས་བསགས་པ་དང་ཀློག་སྒྲུབ་བྱེད་པ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_121';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཤིན་ཏུ་ཉེ་བའི་འཆི་ལྟས་ལུ་ བཟློག་ཐབས་ག་དེ་སྦེ་ཨིན་ན།', null, 'For very near signs (the five elements dissolving) there is no way to reverse death. Source: Tsawa_do_and_druba_lue PDF p.112 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5_122', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྨན་གྱིས་བཟློག་ནུས།', false, 1), ('B', 'སྦྱིན་སྲེག་གིས་བཟློག་ནུས།', false, 2), ('C', 'བཟློག་ཐབས་མེད།', true, 3), ('D', 'ཚེ་ཆོག་གིས་བཟློག་ནུས།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5_122';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'ཟས་འཇུ་བའི་རིམ་པ་གསུམ་དང་ རིམ་པ་རེ་རེའི་རོ་བྲིས། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): དང་པོ་བད་ཀན་མྱག་བྱེད་ཀྱིས་ཟས་མྱག་པས་རོ་མངར་བར་འགྱུར། བར་དུ་འཇུ་བྱེད་མཁྲིས་པས་བཞུས་པས་རོ་སྐྱུར་བར་འགྱུར། ཐ་མར་མེ་མཉམ་རླུང་གིས་དྭངས་སྙིགས་ཕྱེ་བའི་ཚེ་རོ་ཁ་བར་འགྱུར་ཏེ་རླུང་སྐྱེད། (Source: Tsawa_do_and_druba_lue PDF p.70)', null, '[{"point": "Answer marked by a Drungtsho against the textbook Tsawa_do_and_druba_lue (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD5_1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD5_1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD5_1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD5_1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'ཟས་ཀྱི་དྭངས་མ་ལས་ ལུས་ཟུངས་བདུན་འགྱུར་ཚུལ་དང་ ཞག་ག་ཚད་ལེན་ནི་ཨིན་ན་བྲིས། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): ཟས་ཀྱི་དྭངས་མ་མཆིན་པ་ལུ་ཁྲག་ཏུ་འགྱུར། ཁྲག་ལས་ཤ། ཤ་ལས་ཚིལ། ཚིལ་ལས་རུས་པ། རུས་པ་ལས་རྐང་མར། རྐང་མར་ལས་ཁུ་བར་འགྱུར། ཞག་དང་པོ་ལུ་ཁྲག་ ཞག་དྲུག་པ་ལུ་ཁུ་བར་འགྱུར་བས་ ཞག་དྲུག་ལེན། (Source: Tsawa_do_and_druba_lue PDF p.72)', null, '[{"point": "Answer marked by a Drungtsho against the textbook Tsawa_do_and_druba_lue (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD5_2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD5_2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD5_2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD5_2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'རླུང་རིགས་ལྔ་གི་མིང་དང་ གནས་ས་བྲིས། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): སྲོག་འཛིན་སྤྱི་བོ། གྱེན་རྒྱུ་བྲང། ཁྱབ་བྱེད་སྙིང། མེ་མཉམ་ཕོ་བ། ཐུར་སེལ་གཞང་ཕྱོགས། (Source: Tsawa_do_and_druba_lue PDF p.77)', null, '[{"point": "Answer marked by a Drungtsho against the textbook Tsawa_do_and_druba_lue (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD5_3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD5_3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD5_3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD5_3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'མཁྲིས་པ་རིགས་ལྔ་གི་མིང་དང་ གནས་ས་དང་ལས་མདོར་བསྡུས་བྲིས། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): འཇུ་བྱེད་ཕོ་བར་ཟས་འཇུ། མདངས་སྒྱུར་མཆིན་པར་ཁ་དོག་དམར་པོར་སྒྱུར། སྒྲུབ་བྱེད་སྙིང་ལུ་ང་རྒྱལ་དང་འདོད་པ་སྒྲུབ། མཐོང་བྱེད་མིག་ལུ་གཟུགས་མཐོང། མདོག་གསལ་པགས་པར་པགས་མདོག་གསལ། (Source: Tsawa_do_and_druba_lue PDF p.79)', null, '[{"point": "Answer marked by a Drungtsho against the textbook Tsawa_do_and_druba_lue (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD5_4', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD5_4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD5_4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD5_4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'བད་ཀན་རིགས་ལྔ་གི་མིང་དང་ གནས་ས་བྲིས། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): རྟེན་བྱེད་བྲང། མྱག་བྱེད་ཕོ་བའི་སྟེང། མྱོང་བྱེད་ལྕེ། ཚིམ་བྱེད་མགོ། འབྱོར་བྱེད་ཚིགས་ཆ་ཀུན། (Source: Tsawa_do_and_druba_lue PDF p.79)', null, '[{"point": "Answer marked by a Drungtsho against the textbook Tsawa_do_and_druba_lue (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD5_5', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD5_5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD5_5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD5_5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'རང་བཞིན་བདུན་གྱི་མིང་དང་ རླུང་གི་རང་བཞིན་ཅན་གྱི་མི་ཁྱད་ཆོས་བྲིས། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): རླུང་རྐྱང་པ། མཁྲིས་པ་རྐྱང་པ། བད་ཀན་རྐྱང་པ། རླུང་མཁྲིས་ལྡན། བད་རླུང་ལྡན། བད་མཁྲིས་ལྡན། འདུས་པ། རླུང་ཅན་གྱི་མི་ལུ་ཤ་སྐེམ་ཞིང་མདོག་སྔོ། སྨྲ་བ་མང་། གྲང་ལྷགས་མི་བཟོད། ནོར་ཆུང་ཚེ་ཐུང་། གཉིད་སྲབ། ལུས་བོངས་ཆུང་། (Source: Tsawa_do_and_druba_lue PDF p.82)', null, '[{"point": "Answer marked by a Drungtsho against the textbook Tsawa_do_and_druba_lue (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD5_6', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD5_6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD5_6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD5_6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'འཇིག་ལྟས་རྣམ་པ་བཞི་དང་ རིང་བའི་ལྟས་གསུམ་བྲིས། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): འཇིག་ལྟས་བཞི་ནི་རིང་བ། ཉེ་བ། མ་ངེས་པ། ངེས་པ། རིང་བའི་ལྟས་གསུམ་ནི་ཕོ་ཉའི་ལྟས། རྨི་ལམ་གྱི་ལྟས། རྣམ་འགྱུར་གྱི་ལྟས། (Source: Tsawa_do_and_druba_lue PDF p.85)', null, '[{"point": "Answer marked by a Drungtsho against the textbook Tsawa_do_and_druba_lue (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD5_7', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD5_7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD5_7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD5_7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'ཤིན་ཏུ་ཉེ་བའི་འཆི་ལྟས་ལུ་ འབྱུང་བ་ལྔ་ཐིམ་པའི་རིམ་པ་བྲིས། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): ས་ཆུ་ལ་ཐིམ་པས་གཟུགས་མི་མཐོང་། ཆུ་མེ་ལ་ཐིམ་པས་བུ་ག་སྐམ། མེ་རླུང་ལ་ཐིམ་པས་ལུས་དྲོད་སྡུད། རླུང་ནམ་མཁའ་ལ་ཐིམ་པས་ཕྱི་དབུགས་ཆད། (Source: Tsawa_do_and_druba_lue PDF p.108)', null, '[{"point": "Answer marked by a Drungtsho against the textbook Tsawa_do_and_druba_lue (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tsawa_do_and_druba_lue (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 5", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD5_8', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD5_8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD5_8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD5_8';
commit;

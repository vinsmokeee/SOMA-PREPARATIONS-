-- ME Paper II (Technical, Traditional Medicine): new questions, batch 9: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'general-subject-knowledge'), 'traditional-medicine-general-subject-knowledge', 'Traditional Medicine: general subject knowledge' on conflict (subject_id, slug) do nothing;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཚ་བ་སྤྱི་བཅོས་པའི་ལེའུ་ནང་ གཞུང་དོན་དངོས་བཤད་པའི་རྣམ་པ་ག་ཚད་ལུ་ བཀོད་དེ་ཡོད་ག།', null, 'Eight topics: reason for study, cause, condition, essence, etymology, divisions, signs, treatment. Source: Tshadpa_Sowa PDF p.3 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'བརྒྱད།', true, 1), ('B', 'དྲུག', false, 2), ('C', 'བདུན', false, 3), ('D', 'དགུ', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཚ་བའི་ནད་ཀྱི་རྒྱུ་ལུ་ རིང་རྒྱུ་དང་ འདི་ག་འདི་གཉིས་ཨིན་ན།', null, 'Heat disease has two kinds of cause: far cause (ring rgyu) and near cause (nye rgyu). Source: Tshadpa_Sowa PDF p.3 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཉེ་རྒྱུ།', true, 1), ('B', 'རྐྱེན་རྒྱུ།', false, 2), ('C', 'ཕྱི་རྒྱུ།', false, 3), ('D', 'གཙོ་རྒྱུ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཉོན་མོངས་དུག་ལྔ་ལས་ མ་རིག་པའི་དབང་གིས་ཉོན་མོངས་དུག་ལྔར་སྨིན་པ་ལས་ མཁྲིས་པ་སྐྱེད་པའི་རྒྱུ་ཅི་ཨིན་ན།', null, 'Of the five poisons, aversion (zhe-sdang) is what increases mkhris-pa. Source: Tshadpa_Sowa PDF p.4 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ང་རྒྱལ།', false, 1), ('B', 'གཏི་མུག', false, 2), ('C', 'ཆགས་པ།', false, 3), ('D', 'ཞེ་སྡང་།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཚ་བའི་ནད་ཀྱི་ཉེ་རྒྱུ་ཡང་དག་འདི་ག་འདི་ཨིན་ན།', null, 'The near cause is unchanged (rnam-par ma-gyur-pa) mkhris-pa having the seven qualities. Source: Tshadpa_Sowa PDF p.4 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རྣམ་པར་མ་གྱུར་པའི་རླུང།', false, 1), ('B', 'རྣམ་པར་མ་གྱུར་པའི་མཁྲིས་པ།', true, 2), ('C', 'རྣམ་པར་གྱུར་པའི་བད་ཀན།', false, 3), ('D', 'རྣམ་པར་གྱུར་པའི་ཁྲག', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཚ་བའི་རྐྱེན་ལུ་ དུས་དང་གདོན་དང་ ཟས་དང་འདི་ག་འདི་བཅས་བཞི་ཡོད་ག།', null, 'The four conditions are time, spirits, food and behaviour (spyod-lam). Source: Tshadpa_Sowa PDF p.5 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རོ་དྲུག', false, 1), ('B', 'ཉལ་གཟིམ།', false, 2), ('C', 'ཁྲུས་གསོ།', false, 3), ('D', 'སྤྱོད་ལམ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཚ་བའི་ནད་འབྱུང་བའི་དུས་ཀྱི་རྐྱེན་ལས་ ཁྱད་པར་དུ་བཤད་མི་དུས་གཉིས་འདི་ག་འདི་ཨིན་ན།', null, 'Autumn heat (ston-tshad) and spring heat (dpyid-tshad) are the special seasonal conditions. Source: Tshadpa_Sowa PDF p.5 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྟོན་དང་དཔྱིད།', true, 1), ('B', 'དབྱར་དང་དགུན།', false, 2), ('C', 'སྟོན་དང་དགུན།', false, 3), ('D', 'དཔྱིད་དང་དབྱར།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཚ་བའི་གདོན་གྱི་རྐྱེན་ནང་ དཔྲལ་བའི་མིག་ལས་བྱུང་བའི་ཁྲོས་པའི་གདོན་འདི་ག་འདི་ཨིན་ན།', null, 'The text names the wrathful three-eyed Drag-po, whose angry forehead eye brought disease. Source: Tshadpa_Sowa PDF p.5 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཀླུ།', false, 1), ('B', 'ས་བདག', false, 2), ('C', 'གཟའ།', false, 3), ('D', 'དྲག་པོ་མིག་གསུམ་པ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྤྱོད་ལམ་གྱི་རྐྱེན་ནང་ ཚ་བ་སློང་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Heavy, violent activity such as carrying a load beyond one''s strength brings on heat. Source: Tshadpa_Sowa PDF p.6 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མི་ཐེག་པའི་ཁུར་འཁུར་བ།', true, 1), ('B', 'བསིལ་སར་ངལ་གསོ་བ།', false, 2), ('C', 'ཡུན་རིང་སྡོད་པ།', false, 3), ('D', 'མཚན་མོ་གཉིད་ལོག་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཚ་བ་ཟེར་མི་དེའི་ངོ་བོ་འདི་ག་འདི་ཨིན་ན།', null, 'The essence of heat is mkhris-pa''s fire-heat rising beyond its normal measure (thang). Source: Tshadpa_Sowa PDF p.7 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_9', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མཁྲིས་པའི་མེ་དྲོད་ཐང་ལས་ལྷག་པ།', true, 1), ('B', 'བད་ཀན་གྱི་གྲང་བ་ཆེ་བ།', false, 2), ('C', 'ཁྲག་གི་ཚད་ཉུང་བ།', false, 3), ('D', 'རླུང་གི་འགུལ་བ་མང་བ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཚ་བ་ཟེར་བའི་མིང་བཏགས་པའི་རྒྱུ་མཚན་འདི་ག་འདི་ཨིན་ན།', null, 'It is called heat because it burns (bsreg) what it harms. Source: Tshadpa_Sowa PDF p.8 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_10', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ལུས་གྲང་བ།', false, 1), ('B', 'ཁ་སྐམ་པ།', false, 2), ('C', 'གནོད་བྱ་སྲེག་པ།', true, 3), ('D', 'ལྕི་བ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཚ་བས་གནོད་པའི་ཡུལ་ལུ་ ལུས་ཟུངས་བདུན་དང་ ཅི་བཅས་བཅུ་ཡོད་ག།', null, 'The ten objects harmed are the seven body constituents and the three excretions. Source: Tshadpa_Sowa PDF p.8 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_11', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'དབང་པོ་ལྔ།', false, 1), ('B', 'ཉེས་པ་གསུམ།', false, 2), ('C', 'སྙིང་དང་མཆིན།', false, 3), ('D', 'དྲི་མ་གསུམ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཚ་བ་ཉེས་པས་དབྱེ་བ་ན་ རླུང་དང་མཁྲིས་པ་དང་བད་ཀན་དང་ ཁྲག་དང་འདི་ག་འདི་རྣམ་པ་ལྔ་ཨིན་ན།', null, 'By humour there are five: rlung, mkhris-pa, bad-kan, blood and chu-ser. Source: Tshadpa_Sowa PDF p.8 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_12', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྣུམ་པ།', false, 1), ('B', 'ཆུ་སེར།', true, 2), ('C', 'རྐང་།', false, 3), ('D', 'དྲི་མ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཚ་བའི་གནས་སྐབས་ཀྱི་དབྱེ་བ་ནང་ མ་སྨིན་པ་དང་ རྒྱས་པ་དང་ སྟོངས་པ་དང་ གབ་པ་དང་ རྙིངས་པ་དང་ འདི་ག་འདི་དྲུག་ཨིན་ན།', null, 'The six stages: immature, developed, emptied, hidden, chronic, disturbed (rnyogs-pa). Source: Tshadpa_Sowa PDF p.9 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_13', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'འཁྲུགས་པ།', false, 1), ('B', 'འགྲམས་པ།', false, 2), ('C', 'རྙོགས་པ།', true, 3), ('D', 'རིམས་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཚ་བ་རིགས་ཀྱིས་དབྱེ་བ་ན་ འགྲམས་དང་འཁྲུགས་དང་རིམས་དང་ འདི་ག་འདི་བཅས་བཞི་ཨིན་ན།', null, 'By type: gram, ''khrugs, rims and dug (poison heat). Source: Tshadpa_Sowa PDF p.9 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_14', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'དུག', true, 1), ('B', 'རྙིངས།', false, 2), ('C', 'སྟོངས།', false, 3), ('D', 'གབ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཚ་བའི་གསང་རྟགས་བརྟག་པའི་ཆུ་བཞི་ནང་ མི་ཚུད་མི་འདི་ག་འདི་ཨིན་ན།', null, 'The four tests are food-water, medicine-water, treatment-water and behaviour-water. Source: Tshadpa_Sowa PDF p.10 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_15', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྨན་གྱི་ཆུ།', false, 1), ('B', 'ཟས་ཀྱི་ཆུ།', false, 2), ('C', 'སྤྱོད་ལམ་གྱི་ཆུ།', false, 3), ('D', 'སྒྲུབ་ཀྱི་ཆུ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཚ་བའི་ནང་རྟགས་ཀྱི་རྩ་ཁྱད་ཆོས་འདི་ག་འདི་ཨིན་ན།', null, 'The heat pulse is fast, full and tight (mgyogs, rgyas, grims). Source: Tshadpa_Sowa PDF p.10 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_16', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མགྱོགས་པ་དང་རྒྱས་པ་དང་གྲིམས་པ།', true, 1), ('B', 'ཟུར་ཏེ་ཆད་པ་དང་མེད་པ།', false, 2), ('C', 'དལ་བ་དང་བརྟན་པ་དང་སྲ་བ།', false, 3), ('D', 'འདར་བ་དང་ཕྲ་བ་དང་ཐུང་བ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རླུང་གི་ཚད་པའི་རྟགས་ཁྱད་པར་འདི་ག་འདི་ཨིན་ན།', null, 'Rlung heat: trembling, shivering, restless sleep and aching body. Source: Tshadpa_Sowa PDF p.11 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_17', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གཡོ་སྐྲངས་དང་ཟ་འཕྲུག', false, 1), ('B', 'ཁ་ཁ་བ་དང་མིག་ཆུ་སེར་བ།', false, 2), ('C', 'ལུས་ལྕི་བ་དང་ཟས་འཇུ་དཀའ་བ།', false, 3), ('D', 'གཡལ་བ་དང་འདར་བ་དང་གཉིད་ཡེར་བ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མཁྲིས་པའི་ཚད་པའི་རྟགས་ཁྱད་པར་འདི་ག་འདི་ཨིན་ན།', null, 'Mkhris-pa heat: bitter mouth and yellowish tears. Source: Tshadpa_Sowa PDF p.11 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_18', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ལུས་ལྕི་བ་དང་རྨོངས་པ།', false, 1), ('B', 'གཡལ་བ་དང་འདར་བ།', false, 2), ('C', 'མིག་ཆུ་དམར་ཞིང་གཟེར་འདྲིལ།', false, 3), ('D', 'ཁ་ཁ་བ་དང་མིག་ཆུ་སེར་བ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བད་ཀན་གྱི་ཚ་བའི་རྟགས་ཁྱད་པར་འདི་ག་འདི་ཨིན་ན།', null, 'Bad-kan heat: heaviness, dullness of mind, poor digestion. Source: Tshadpa_Sowa PDF p.11 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_19', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གཡལ་འདར་དང་གཉིད་ཡེར།', false, 1), ('B', 'མིག་ཆུ་དམར་ཞིང་གཟེར་འདྲིལ།', false, 2), ('C', 'ལུས་ལྕི་བ་དང་ཤེས་པ་རྨོངས་པ་དང་ཟས་འཇུ་དཀའ་བ།', true, 3), ('D', 'ཁ་ཁ་བ་དང་མིག་ཆུ་སེར་བ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མིག་ཆུ་དམར་ཞིང་ ནད་གཟེར་ས་ག་ཨིན་རུང་ འདྲིལ་བའི་རྟགས་ཡོད་པ་འདི་ ཚ་བ་ག་འདི་ཨིན་ན།', null, 'Red tears and a pain that is tight and gathered point to blood heat. Source: Tshadpa_Sowa PDF p.11 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_20', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རླུང་གི་ཚ་བ།', false, 1), ('B', 'ཆུ་སེར་གྱི་ཚ་བ།', false, 2), ('C', 'ཁྲག་གི་ཚ་བ།', true, 3), ('D', 'བད་ཀན་གྱི་ཚ་བ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མ་སྨིན་པའི་ཚ་བའི་རྟགས་ཁྱད་པར་འདི་ག་འདི་ཨིན་ན།', null, 'Immature heat gives shivering and chills. Source: Tshadpa_Sowa PDF p.12 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_21', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཚད་རྟགས་ཀུན་རྫོགས་པ།', false, 1), ('B', 'རྔུལ་མང་བ།', false, 2), ('C', 'སྣ་ཁྲག་འབྱུང་བ།', false, 3), ('D', 'ཕྲུམ་སེར་དང་གྲང་ཤུམ་བྱེད་པ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྟོངས་པའི་ཚ་བ་འདི་ ག་འདི་བསྟེན་ན་ནད་འཕེལ་བར་བཤད་ག།', null, 'Emptied heat is eased merely by using a cooling antidote. Source: Tshadpa_Sowa PDF p.12 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_22', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'དྲོད་བཅུད།', false, 1), ('B', 'བསིལ་བའི་གཉེན་པོ།', true, 2), ('C', 'སྦྱང་སྨན།', false, 3), ('D', 'ཟས་སྤྱོད་འཚམ་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྙོགས་པའི་ཚ་བའི་རྟགས་འདི་ག་འདི་ཨིན་ན།', null, 'Disturbed heat: heavy sweat, hair standing, nosebleed and an agitated face. Source: Tshadpa_Sowa PDF p.13 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_23', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གྲང་ཤུམ་ཆེ་བ།', false, 1), ('B', 'རྔུལ་མང་བ་དང་སྣ་ཁྲག་འབྱུང་བ།', true, 2), ('C', 'རྩ་འདར་བ།', false, 3), ('D', 'ཟས་མི་འཇུ་བ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རིམས་ཚད་ཀྱི་རྟགས་འདི་ག་འདི་ཨིན་ན།', null, 'Rims (epidemic) heat: headache, tingling pain and chills. Source: Tshadpa_Sowa PDF p.13 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_24', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ནད་རྟགས་མ་ངེས་པ་དང་སྣ་མང་།', false, 1), ('B', 'སྤྱོད་ལམ་དྲག་པོའི་རྗེས་ན་བ།', false, 2), ('C', 'མགོ་ན་བ་དང་ཟ་ཟི་དང་གྲང་ཤུམ།', true, 3), ('D', 'ཟེར་བ་དང་ལུད་པ་དང་དབུགས་མི་བདེ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འཁྲུགས་ཚད་ཀྱི་རྟགས་གསུམ་འདི་ག་འདི་ཨིན་ན།', null, '''Khrugs heat: pain, sputum and uneasy breathing. Source: Tshadpa_Sowa PDF p.13 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_25', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རྔུལ་མང་དང་སྣ་ཁྲག་དང་གདོང་གཡོ།', false, 1), ('B', 'གཟེར་བ་དང་ལུད་པ་དང་དབུགས་མི་བདེ་བ།', true, 2), ('C', 'མགོ་ན་དང་ཟ་ཟི་དང་གྲང་ཤུམ།', false, 3), ('D', 'གཡལ་འདར་དང་གཉིད་ཡེར།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འཆི་བའི་རྟགས་ལུ་ རྩ་རྒྱུད་ཀྱི་རྟགས་འདི་ག་འདི་ཨིན་ན།', null, 'A pulse that is trembling, swollen, stagnant or turbulent is a sign of death. Source: Tshadpa_Sowa PDF p.13 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_26', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྦོམ་ཞིང་མཁྲང་བ།', false, 1), ('B', 'གྲིམས་པ་ཁོ་ན།', false, 2), ('C', 'འདར་བ་དང་སྤུན་བ་དང་སྡོད་པ་དང་འཚུབ་པ།', true, 3), ('D', 'མགྱོགས་པ་དང་རྒྱས་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འཆི་བའི་རྟགས་ལུ་ གཏར་བའི་ཁྲག་རྟགས་འདི་ག་འདི་ཨིན་ན།', null, 'No blood, vermilion-like or black thick clots when bled signal death. Source: Tshadpa_Sowa PDF p.14 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_27', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཁྲག་མང་པོ་ཐིགས་པ།', false, 1), ('B', 'ཁྲག་མེད་པ་དང་མཚལ་འདྲ་བའམ་ཆད་པོ་ནག་པོའི་རྩིགས།', true, 2), ('C', 'ཁྲག་ལྡན་པ་སླ་བ།', false, 3), ('D', 'ཁྲག་དམར་པོ་འཁྱིལ་བ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལུས་ཟུངས་བཟང་བའི་དར་མའི་ཚ་བ་ ག་ཅི་སྦེ་བཅོས་དགོས་པ་ཨིན་ན།', null, 'A strong youth''s heat is attacked like an enemy; middle/child like a friend; weak/old like a child. Source: Tshadpa_Sowa PDF p.16-17 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_28', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གཉེན་ལྟར་བསྟེན།', false, 1), ('B', 'བུ་ལྟར་གསོ།', false, 2), ('C', 'དགྲ་ལྟར་བསད།', true, 3), ('D', 'ངང་གིས་གདོན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རླུང་གི་ཚ་བ་ ཚུལ་ག་འདི་དང་བཅོས་དགོས་པ་ཨིན་ན།', null, 'Rlung heat is treated by ''escape-and-entice'' (''bros-''dred); mkhris by cutting the flood; bad-kan by head-peeling; blood by bleeding; chu-ser by purge-and-dry. Source: Tshadpa_Sowa PDF p.17 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_29', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'འབྲོས་འདེད་ཚུལ།', true, 1), ('B', 'སྦྱང་སྐེམ་ཚུལ།', false, 2), ('C', 'ཟགས་བཅད་ཚུལ།', false, 3), ('D', 'མགོ་སྤུར་ཚུལ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མཁྲིས་པའི་ཚ་བ་ ཚུལ་ག་འདི་དང་བཅོས་དགོས་པ་ཨིན་ན།', null, 'Mkhris heat: cut the flow like damming a flood (zags-bcad). Source: Tshadpa_Sowa PDF p.17 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_30', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྦྱང་སྐེམ་ཚུལ།', false, 1), ('B', 'ཟགས་བཅད་ཚུལ།', true, 2), ('C', 'ཤེད་དམད་ཚུལ།', false, 3), ('D', 'འབྲོས་འདེད་ཚུལ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཁྲག་གི་ཚ་བ་ ཚུལ་ག་འདི་དང་བཅོས་དགོས་པ་ཨིན་ན།', null, 'Blood heat: venesection to reduce its force (shed dmad). Source: Tshadpa_Sowa PDF p.17 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_31', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'འབྲོས་འདེད་ཚུལ།', false, 1), ('B', 'ཟགས་བཅད་ཚུལ།', false, 2), ('C', 'ཤེད་དམད་ཚུལ།', true, 3), ('D', 'སྦྱང་སྐེམ་ཚུལ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_31';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཆུ་སེར་གྱི་ཚ་བ་ ཚུལ་ག་འདི་དང་བཅོས་དགོས་པ་ཨིན་ན།', null, 'Chu-ser heat: first purge then dry (sbyang-skem). Source: Tshadpa_Sowa PDF p.17 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_32', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྦྱང་སྐེམ་ཚུལ།', true, 1), ('B', 'ཟགས་བཅད་ཚུལ།', false, 2), ('C', 'མགོ་སྤུར་ཚུལ།', false, 3), ('D', 'ཤེད་དམད་ཚུལ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_32';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རང་རྒྱུད་ཅན་གྱི་ཚ་བ་ ག་འདི་ཚུལ་གྱིས་བཅོས་པར་བཤད་ག།', null, 'Own-continuum heat: draw out the single humour; other-continuum: press down the highest, from its neck. Source: Tshadpa_Sowa PDF p.18 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_33', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རྐྱང་པ་འདེད་པའི་ཚུལ།', true, 1), ('B', 'གང་མཐོ་གཉའ་ནས་མནན་པ།', false, 2), ('C', 'བསྡོངས་ནས་བཅད་པ།', false, 3), ('D', 'ཐབས་མེད་པར་བཞག་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_33';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མ་སྨིན་པའི་ཚ་བ་ ག་འདི་ཐབས་ཀྱིས་བཅོས་པར་བཤད་ག།', null, 'Immature heat: ripen it and set it on the path. Source: Tshadpa_Sowa PDF p.18 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_34', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'འབར་བའི་མེ་ལྟར་བསད།', false, 1), ('B', 'སྨིན་པར་བྱས་ལ་ལམ་དུ་གཞུག', true, 2), ('C', 'རང་སར་སྐམ།', false, 3), ('D', 'ཞེན་པའི་རྩི་དང་དབྲལ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_34';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'གབ་ཚད་ལུ་ གྲང་བའི་མགོ་སྤུར་བཤུ་བ་ལུ་ བཟོ་སྦྱོར་འདི་ག་འདི་བཤད་ག།', null, 'Hidden heat: peel the cold covering with se-''bru bzhi-pa. Source: Tshadpa_Sowa PDF p.20 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_35', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ག་བུར།', false, 1), ('B', 'སེ་འབྲུ་བཞི་པ།', true, 2), ('C', 'ཨ་རུ་ར།', false, 3), ('D', 'རྒྱ་མཚན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_35';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཚ་བ་བྱེར་བ་(འཕོ་བ)་ལུ་ རང་བཞིན་གྱིས་བྱེར་བ་དང་ དུས་ལས་འདས་པའི་བྱེར་བ་དང་ འདི་ག་འདི་བཅས་གསུམ་ཡོད་ག།', null, 'Three kinds of spreading: natural, caused by conditions (food, behaviour), and beyond-time. Source: Tshadpa_Sowa PDF p.21 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_36', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཕྱི་ལས་བྱེར་བ།', false, 1), ('B', 'གདོན་གྱིས་བྱེར་བ།', false, 2), ('C', 'རྐྱེན་གྱིས་བྱེར་བ།', true, 3), ('D', 'རྒྱུད་ཀྱིས་བྱེར་བ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_36';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཚ་བ་བྱེར་བའི་སྣ་ཁྲིད་འདི་ག་ཅི་ཨིན་ན།', null, 'Rlung leads (sna-khrid) every spreading and carries it into the channels. Source: Tshadpa_Sowa PDF p.21 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_37', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཁྲག', false, 1), ('B', 'མཁྲིས་པ།', false, 2), ('C', 'རླུང་།', true, 3), ('D', 'བད་ཀན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_37';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བྱེར་བ་མ་བསྡུས་པར་གཉེན་པོ་སྤྲད་ན་ འདི་ག་འདི་དང་འདྲ་བར་བཤད་ག།', null, 'Giving the antidote to unbound, spreading disease is like pouring water on a fire. Source: Tshadpa_Sowa PDF p.21 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_38', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རི་ལུ་ཁུར་འཁུར་བ།', false, 1), ('B', 'ཤིང་ལུ་མེ་བསྣན་པ།', false, 2), ('C', 'ཆུ་ལུ་ཆུ་བླུག་པ།', false, 3), ('D', 'མེ་སྟེང་ལུ་ཆུ་བླུག་པ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_38';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཚ་བ་དུས་ལས་འདའ་བའི་ནད་བཞི་ལས་ མི་ཚུད་མི་འདི་ག་འདི་ཨིན་ན།', null, 'The four: by its own nature, by deficient, by excessive and by wrong application. Source: Tshadpa_Sowa PDF p.22 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_39', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྦྱོར་བ་དམན་པས་འདའ་བ།', false, 1), ('B', 'ཟས་མང་བས་འདའ་བ།', true, 2), ('C', 'ངོ་བོ་ཉིད་ཀྱིས་འདའ་བ།', false, 3), ('D', 'སྦྱོར་བ་ལོག་པས་འདའ་བ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_39';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཚ་བའི་དངོས་པོ་གཞོམ་པའི་གཉེན་པོ་ཐབས་ག་ཚད་ཨིན་ན། (ཟས། སྤྱོད་ལམ། སྨན། དཔྱད)', null, 'Four: food, behaviour, medicine and external therapy. Source: Tshadpa_Sowa PDF p.24 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_40', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'བཞི།', true, 1), ('B', 'དྲུག', false, 2), ('C', 'གསུམ།', false, 3), ('D', 'ལྔ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_40';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཚ་བ་ལུ་ཕན་པའི་ཟས་སྐོམ་བསྟེན་ཐབས་ག་ཚད་ཡོད་ག།', null, 'Eleven ways of using beneficial food and drink. Source: Tshadpa_Sowa PDF p.24 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_41', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'བཅུ་གཉིས།', false, 1), ('B', 'དགུ', false, 2), ('C', 'བདུན', false, 3), ('D', 'བཅུ་གཅིག', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_41';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མ་སྨིན་པའི་ཚ་བ་ལམ་དུ་གཞུག་པའི་ཟས་འདི་ག་འདི་ཨིན་ན།', null, 'Light, easily digested, cool foods (thin flour gruel etc.) bring immature heat onto the path. Source: Tshadpa_Sowa PDF p.24 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_42', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཤ་མར་དང་ཆང་རྙིང་པ།', false, 1), ('B', 'བཅུད་མེད་འཇུ་སླ་བསིལ་བའི་ཕྱེ་ཐུག་ལ་སོགས་པ།', true, 2), ('C', 'བུ་རམ་དང་སྒོག་པ།', false, 3), ('D', 'ཕག་ཤ་དང་ཁྲག', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_42';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྟོངས་པའི་ཚ་བ་ལུ་ བཅུད་ཀྱིས་དགང་བའི་ཟས་འདི་ག་འདི་ཨིན་ན།', null, 'Emptied heat is filled with nourishing food such as game meat, curd and fresh butter. Source: Tshadpa_Sowa PDF p.24 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_43', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རི་དྭགས་ཤ་དང་ཞོ་དང་མར་དཀར།', true, 1), ('B', 'སྒོག་པ་དང་ལན་ཚྭ།', false, 2), ('C', 'ཆུ་གྲང་དང་རྗེན་པ།', false, 3), ('D', 'ཤ་ཆང་རྙིང་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_43';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'གྲང་བས་ཕོ་བའི་མེ་དྲོད་ཉམས་པ་ལུ་ མེ་དྲོད་གསོ་བའི་ཟས་འདི་ག་འདི་ཨིན་ན།', null, 'Mutton/yak meat, melted butter and mild chang restore the digestive heat. Source: Tshadpa_Sowa PDF p.24 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_44', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཆུ་གྲང་དང་ཞོ་དར།', false, 1), ('B', 'བསིལ་ཡང་ཁོ་ན།', false, 2), ('C', 'ཁུར་ཚོད་དང་སྦྲང་རྩི།', false, 3), ('D', 'ལུག་གཡག་གི་ཤ་དང་ཞུན་མར།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_44';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྨན་གྱིས་ཚ་བ་བཅོས་པ་ལུ་ ཞི་བྱེད་དང་ འདི་ག་འདི་གཉིས་ཡོད་ག།', null, 'Medicine is of two kinds: pacifying and purging. Source: Tshadpa_Sowa PDF p.25 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_45', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'འགོག་བྱེད།', false, 1), ('B', 'སྐམ་བྱེད།', false, 2), ('C', 'བསྡུ་བྱེད།', false, 3), ('D', 'སྦྱང་བྱེད།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_45';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཞི་བྱེད་སྨན་ལུ་ ཐང་དང་ཕྱེ་མ་དང་ འདི་ག་འདི་གསུམ་ཡོད་ག།', null, 'Pacifying medicines: decoction (thang), powder (phye-ma) and medicinal butter (sman-mar). Source: Tshadpa_Sowa PDF p.25 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_46', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རིལ་བུ།', false, 1), ('B', 'སྤོས།', false, 2), ('C', 'སྨན་མར།', true, 3), ('D', 'བཅུད་ལེན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_46';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཚ་བའི་ཐང་ག་ཚད་བཤད་དེ་ཡོད་ག། (སྨིན། དབྱེ། སྡུད། གསོད། སད། དགུག སྐམ)', null, 'Seven decoctions: ripening, separating, gathering, killing, awakening, drawing and drying. Source: Tshadpa_Sowa PDF p.26 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_47', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'དགུ', false, 1), ('B', 'བཞི།', false, 2), ('C', 'བདུན།', true, 3), ('D', 'ལྔ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_47';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྨིན་ཐང་ནང་ ཏིག་ཏ་གསུམ་པས་ ནད་ག་འདི་སྨིན་པར་བྱེད་ག།', null, 'Tig-ta (three) ripens mkhris heat; ma-nu (four) ripens bad-kan and rlung; the three fruits ripen blood heat. Source: Tshadpa_Sowa PDF p.26 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_48', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མཁྲིས་ཚད།', true, 1), ('B', 'བད་རླུང།', false, 2), ('C', 'ཁྲག་ཚད།', false, 3), ('D', 'ཆུ་སེར།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_48';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྨིན་ཐང་ནང་ འབྲས་བུ་གསུམ་གྱི་ཐང་གིས་ ནད་ག་འདི་སྨིན་པར་བྱེད་ག།', null, 'The three-fruit decoction ripens blood heat. Source: Tshadpa_Sowa PDF p.26 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_49', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཁྲག་ཚད།', true, 1), ('B', 'མཁྲིས་ཚད།', false, 2), ('C', 'བད་རླུང།', false, 3), ('D', 'རིམས་ཚད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_49';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'གསོད་ཐང་ནང་ དེ་བ་ལྔ་ཐང་གིས་ ཚ་བ་ག་འདི་འཇོམས་པར་བཤད་ག།', null, 'De-ba five decoction destroys developed rims disease; hong-len five: gram/''khrugs; ''om-thang fifteen: poison heat. Source: Tshadpa_Sowa PDF p.27 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_50', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'འགྲམས་ཚད།', false, 1), ('B', 'དུག་ཚད་རྒྱས་པ།', false, 2), ('C', 'རྙིངས་ཚད།', false, 3), ('D', 'རིམས་ནད་རྒྱས་པ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_50';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྙིངས་ཚད་རོལ་དུ་གསོད་པའི་ཐང་འདི་ག་འདི་ཨིན་ན།', null, 'Thang-chen of ten kills chronic heat. Source: Tshadpa_Sowa PDF p.27 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_51', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'འོམ་ཐང་བཅོ་ལྔ།', false, 1), ('B', 'ཐང་ཆེན་བཅུ་པ།', true, 2), ('C', 'དེ་བ་ལྔ་ཐང་།', false, 3), ('D', 'སྐམ་ཐང་དགུ་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_51';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སེང་ལྡེང་དགུ་པའི་སྐམ་ཐང་གིས་ ཚ་བ་ག་འདི་སྐེམ་པར་བཤད་ག།', null, 'Seng-ldeng ninefold drying decoction dries disturbed heat. Source: Tshadpa_Sowa PDF p.28 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_52', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རིམས་ཚད།', false, 1), ('B', 'གབ་ཚད།', false, 2), ('C', 'འགྲམས་ཚད།', false, 3), ('D', 'རྙོགས་ཚད།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_52';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྩི་སྦྱོར་ནང་ ཚ་བ་རབ་ལུ་ གཙོ་བོ་ཨིན་མི་སྨན་འདི་ག་འདི་ཨིན་ན།', null, 'Camphor is chief for the severest heat, sandalwood for middling and gi-wam for the mildest. Source: Tshadpa_Sowa PDF p.29 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_53', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཨ་གར།', false, 1), ('B', 'གི་ཝཾ།', false, 2), ('C', 'ཙནྡན།', false, 3), ('D', 'ག་བུར།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_53';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྩི་སྦྱོར་ནང་ ཚ་བ་འབྲིང་ལུ་ གཙོ་བོ་ཨིན་མི་སྨན་འདི་ག་འདི་ཨིན་ན།', null, 'Sandalwood is chief for middling heat. Source: Tshadpa_Sowa PDF p.29 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_54', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གི་ཝཾ།', false, 1), ('B', 'ག་བུར།', false, 2), ('C', 'ཙནྡན།', true, 3), ('D', 'ཨུཏྤལ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_54';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཚ་བ་ཐ་མ་ལུ་ རྩི་སྦྱོར་གྱི་གཙོ་བོ་འདི་ག་འདི་ཨིན་ན།', null, 'Gi-wam (bezoar) is chief for the mildest heat. Source: Tshadpa_Sowa PDF p.29 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_55', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གི་ཝཾ།', true, 1), ('B', 'ཙནྡན་དཀར་པོ།', false, 2), ('C', 'ག་བུར།', false, 3), ('D', 'ཀ་ཀོ་ལ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_55';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྦྱོང་བྱེད་ཀྱི་ཚ་བ་ལུ་ སྨིན་པའི་དུས་སུ་ ཚ་བ་ཀུན་ལུ་ཕན་ཤོས་འདི་ག་འདི་ཨིན་ན།', null, 'In the ripe stage, bathing is best; for heat in the hollow organs purgation is chief. Source: Tshadpa_Sowa PDF p.31 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_56', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རྔུལ་དབྱུང་།', false, 1), ('B', 'མེ་བཙའ།', false, 2), ('C', 'ཁྲུས།', true, 3), ('D', 'དམར་ཆེན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_56';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མ་སྨིན་པའི་ཚ་བ་ལུ་ སྦྱོང་བྱེད་བྱས་ན་ ག་ཅི་འབྱུང་བར་བཤད་ག།', null, 'Purging unripe heat makes it spread. Source: Tshadpa_Sowa PDF p.31 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_57', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ལུས་སྟོབས་འཕེལ་བ།', false, 1), ('B', 'ནད་ཐམས་ཅད་གསོ་བ།', false, 2), ('C', 'བྱེར་ཏེ་འགྲོ་བ།', true, 3), ('D', 'ཐལ་ཁྲད་མེད་པར་ཞི་བ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_57';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྦྱང་བྱེད་ཀྱི་སྔོན་འགྲོ་ལུ་ ནད་རྙིང་པ་རྒྱས་ཚད་མ་ཨིན་མི་ལུ་ བྱ་དགོས་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Preliminary for chronic non-developed disease: bathing and anointing/massage. Source: Tshadpa_Sowa PDF p.32 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_58', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཁྲུས་དང་བསྐུ་མཉེ།', true, 1), ('B', 'མེ་བཙའ།', false, 2), ('C', 'ཁྲག་འདོན།', false, 3), ('D', 'ཆང་འཐུང་།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_58';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྦྱངས་རྗེས་ལུ་ ཚ་བ་ཐང་ལུ་དྲོད་བསྟེན་ན་ ག་ཅི་དང་འདྲ་བར་བཤད་ག།', null, 'Using heating things after purging is like stirring up poison in a vessel. Source: Tshadpa_Sowa PDF p.32 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_59', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྣོད་དུ་དུག་གཡོས་པ།', true, 1), ('B', 'ཆུ་ལུ་ཆུ་བླུག་པ།', false, 2), ('C', 'འབྲས་ལུ་ཆུ་བསྣན་པ།', false, 3), ('D', 'མེ་ལུ་ཤིང་བསྣན་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_59';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཚ་བ་ལུ་ཚུད་མི་ དཔྱད་ཀྱི་བཅོས་ཐབས་འདི་ག་འདི་མ་ཨིན་ན།', null, 'The six external therapies are venesection, sweating, steaming/fomentation, medicinal bath (lums), water-wheel and moxa/fire. Source: Tshadpa_Sowa PDF p.33 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_60', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གཏར་བ།', false, 1), ('B', 'ཆུ་ལྕག་བྲབ་པ།', false, 2), ('C', 'རྔུལ་དབྱུང་བ།', false, 3), ('D', 'འབྲས་ཕྱེ་བྱིན་པ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_60';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'གཏར་གྱི་བཅོས་ཐབས་ཀྱིས་ ག་ཅི་སྦྱང་བར་བཤད་ག།', null, 'Venesection cleanses bad blood from the channels. Source: Tshadpa_Sowa PDF p.33 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_61', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རྩ་ལམ་གྱི་ཁྲག་ངན།', true, 1), ('B', 'ཁུ་བ།', false, 2), ('C', 'ཟས་ཀྱི་དྭངས་མ།', false, 3), ('D', 'རུས་པའི་རྐང་།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_61';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཚ་བ་ལུ་གཏར་དུ་མི་རུང་བའི་རྣམ་པ་ག་ཚད་ཡོད་ག།', null, 'Seven conditions of heat are unsuitable for venesection. Source: Tshadpa_Sowa PDF p.33 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_62', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'དགུ', false, 1), ('B', 'ལྔ།', false, 2), ('C', 'བདུན།', true, 3), ('D', 'གསུམ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_62';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྟོངས་ཚད་ལུ་གཏར་ན་ ག་ཅི་སྐྱེ་བར་བཤད་ག།', null, 'Bleeding emptied heat lets rlung roam and gives pain. Source: Tshadpa_Sowa PDF p.33 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_63', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རླུང་འཕྱོ་བ་དང་ཟུག་གཟེར།', true, 1), ('B', 'ཟས་འཇུ་བ།', false, 2), ('C', 'ལུས་སྟོབས་འཕེལ།', false, 3), ('D', 'ཁ་སྐམ་ཞི།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_63';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'དཔྱད་ཀྱི་རྔུལ་དབྱུང་ནང་ རྔུལ་མི་དབྱུང་མི་ནད་འདི་ག་འདི་ཨིན་ན།', null, 'Do not sweat strong unripe disease or a weakened person. Source: Tshadpa_Sowa PDF p.34 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_64', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མ་སྨིན་པ་སྟོབས་ཆེན་གྱི་ནད།', true, 1), ('B', 'རིམས་ཚད།', false, 2), ('C', 'རྒྱས་པའི་ཚ་བ།', false, 3), ('D', 'ཤ་ལྤགས་ཀྱི་ཚད་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_64';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བསིལ་དུགས་འདི་ ནད་ག་འདི་ལུ་སྤང་བར་བཤད་ག།', null, 'Cold fomentation is avoided in unripe heat and heat joined with rlung. Source: Tshadpa_Sowa PDF p.35 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_65', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཁྲག་གཟེར།', false, 1), ('B', 'རྒྱུ་གཟེར།', false, 2), ('C', 'རྒྱས་ཚད་རྐྱང་པ།', false, 3), ('D', 'མ་སྨིན་པ་དང་རླུང་དང་ལྡན་པ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_65';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྨྱོ་བ་ཟེར་མི་འདི་གི་རྟགས་ཁྱད་པར་འདི་ག་འདི་ཨིན་ན།', null, 'Madness: incoherent talk and show of anger. Source: Tshadpa_Sowa PDF p.37 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_66', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཉིན་མཚན་གཉིད་མི་འབྱུང་།', false, 1), ('B', 'ཁ་སྐམས་པ།', false, 2), ('C', 'ཆལ་ཆོལ་སྨྲ་ཞིང་ཁྲོ་ཚུལ་སྟོན།', true, 3), ('D', 'དྲན་པ་ཉམས་ཏེ་སྨྲར་མི་འདོད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_66';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལྐུགས་པ་ཟེར་མི་འདི་གི་རྟགས་ཁྱད་པར་འདི་ག་འདི་ཨིན་ན།', null, 'Mutism: loss of memory and unwillingness to speak. Source: Tshadpa_Sowa PDF p.37 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_67', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཆལ་ཆོལ་སྨྲ་བ།', false, 1), ('B', 'དྲན་པ་ཉམས་ཏེ་སྨྲར་མི་འདོད་པ།', true, 2), ('C', 'ཉིན་མཚན་གཉིད་མི་འབྱུང་བ།', false, 3), ('D', 'མིག་ཚག་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_67';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཡེར་བ་ཟེར་མི་འདི་གི་རྟགས་ཁྱད་པར་འདི་ག་འདི་ཨིན་ན།', null, 'Yer-ba is sleeplessness by day and night. Source: Tshadpa_Sowa PDF p.37 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_68', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'དྲན་པ་ཉམས་པ།', false, 1), ('B', 'ཉིན་མཚན་གཉིས་ཀ་གཉིད་མི་འབྱུང་བ།', true, 2), ('C', 'གཉིད་མང་བ།', false, 3), ('D', 'ཁྲོ་ཚུལ་སྟོན་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_68';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཡེར་བ་ལུ་ ཚ་ཡེར་དང་ འདི་ག་འདི་གཉིས་ཡོད་ག།', null, 'Insomnia is of two kinds: heat-yer and rlung-yer. Source: Tshadpa_Sowa PDF p.38 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_69', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གྲང་ཡེར།', false, 1), ('B', 'བད་ཀན་ཡེར།', false, 2), ('C', 'ཁྲག་ཡེར།', false, 3), ('D', 'རླུང་ཡེར།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_69';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྨྱོ་ལྐུགས་ཀྱི་ནད་ལུ་ ཚ་བའི་རྩ་རྟགས་དང་ རླུང་གི་རྩ་རྟགས་ཁྱད་པར་འདི་ག་འདི་ཨིན་ན།', null, 'Tight pulse points to heat; hollow pulse to rlung. Source: Tshadpa_Sowa PDF p.38 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_70', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རྩ་སྟོངས་པ་ནི་ཚ་བ་ རྩ་གྲིམས་པ་ནི་རླུང།', false, 1), ('B', 'རྩ་གྲིམས་པ་ནི་རླུང་ རྩ་འདར་བ་ནི་ཚ་བ།', false, 2), ('C', 'རྩ་གྲིམས་པ་ནི་ཚ་བ་ རྩ་སྟོངས་པ་ནི་རླུང།', true, 3), ('D', 'རྩ་སྡོད་པ་ནི་ཚ་བ་ རྩ་འཚུབ་པ་ནི་རླུང།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_70';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཚ་འཁྲུ་(ཚ་བས་འཁྲུ་བ)་ཟེར་མི་འདི་ ག་འདི་འདྲ་བའི་རྟགས་ཨིན་ན།', null, 'Hot diarrhoea: soot-like or red-yellow, strong smell, sinks in water. Source: Tshadpa_Sowa PDF p.43 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_71', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཆུ་འདྲ་དྲི་མེད།', false, 1), ('B', 'རྩམ་པ་འདྲ་ལ་ལྦུ་བ་ཅན།', false, 2), ('C', 'དཀར་པོ་ཡག་ཆེ།', false, 3), ('D', 'དུད་ཁུ་དམར་སེར་ལ་དྲི་ཆེ་ཞིང་ཆུ་ལ་འབྱིང་བ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_71';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཚ་གྲང་གལ་མདོའི་ལེའུ་ནང་ ནད་ཐམས་ཅད་མདོར་བསྡུས་ན་ གང་གཉིས་སུ་འདུ་བར་བཤད་ག།', null, 'All diseases condense into heat and cold. Source: Tshadpa_Sowa PDF p.46 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_72', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཁྲག་དང་མཁྲིས་པ།', false, 1), ('B', 'ཚ་བ་དང་གྲང་བ།', true, 2), ('C', 'རླུང་དང་བད་ཀན།', false, 3), ('D', 'གསར་པ་དང་རྙིང་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_72';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཚ་གྲང་འཁྲུལ་གཞི་བརྟག་པའི་ ངོས་འཛིན་བརྟག་ཐབས་ག་ཚད་ཡོད་ག།', null, 'Ten ways of identification: cause/trigger, place, season, nature, age, site, time of day, after eating, habit, urine. Source: Tshadpa_Sowa PDF p.48 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_73', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'བཅུ་གཉིས།', false, 1), ('B', 'བཅུ།', true, 2), ('C', 'བདུན།', false, 3), ('D', 'དགུ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_73';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཟས་འཇུ་བའི་གནས་སྐབས་ནང་ དང་པོའི་རོ་མངར་ལྦུ་བ་ཅན་ལས་ ཉེས་པ་ག་འདི་འཕེལ་ག།', null, 'First stage (sweet foam) gives bad-kan; middle (sour) mkhris-pa; last (bitter) rlung. Source: Tshadpa_Sowa PDF p.48 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_74', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཁྲག', false, 1), ('B', 'མཁྲིས་པ།', false, 2), ('C', 'རླུང།', false, 3), ('D', 'བད་ཀན།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_74';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཉིན་ཞག་གི་དུས་ཚོད་ནང་ ཉིན་གུང་དང་མཚན་གུང་ལུ་ ཉེས་པ་ག་འདི་འཕེལ་བར་བཤད་ག།', null, 'Mkhris-pa rises at midday and midnight; rlung at dusk and dawn; bad-kan at evening and early morning. Source: Tshadpa_Sowa PDF p.48 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_75', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'བད་ཀན།', false, 1), ('B', 'རླུང།', false, 2), ('C', 'མཁྲིས་པ།', true, 3), ('D', 'ཁྲག', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_75';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'གྲང་བའི་ཆུ་གཅིན་འདི་ ག་ཅི་འདྲ་ཡོད་པ་ཨིན་ན།', null, 'Cold urine: bluish, little smell and steam, thin foam. Source: Tshadpa_Sowa PDF p.53 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_76', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'དམར་པོ་དྲི་ཆེ་ལ་ཀུ་ཡ་མཐུག', false, 1), ('B', 'སྔོན་པོ་དྲི་རླངས་ཆུང་ལ་ཀུ་ཡ་སྲབ།', true, 2), ('C', 'སེར་པོ་དྲི་ཆེ།', false, 3), ('D', 'ནག་པོ་རླངས་ཆེ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_76';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལྟར་སྣང་ལྔ་ནང་ མི་ཚུད་མི་འདི་ག་འདི་ཨིན་ན།', null, 'The five do not include a separate food illusion. Source: Tshadpa_Sowa PDF p.54 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_77', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཟས་ཀྱི་ལྟར་སྣང་།', true, 1), ('B', 'བཅོས་སྐྱེད་ཀྱི་ལྟར་སྣང་།', false, 2), ('C', 'གོམས་པའི་ལྟར་སྣང་།', false, 3), ('D', 'རྟགས་ཀྱི་ལྟར་སྣང་།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_77';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ནད་གཞིའི་མིང་གི་ལྟར་སྣང་འཁྲུལ་སོ་འདི་ ག་འདི་གིས་བསལ་བར་བཤད་ག།', null, 'Name illusions are resolved by signs; sign illusions by treatment; treatment by habit; habit by effect; effect by urine; urine colour by foam. Source: Tshadpa_Sowa PDF p.66 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_78', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཆུ།', false, 1), ('B', 'རྟགས།', true, 2), ('C', 'གོམས་པ།', false, 3), ('D', 'ཀུ་ཡ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_78';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཚ་བའི་རི་ཐང་མཚམས་ཀྱི་ལེའུ་འདི་ རྒྱུད་བཞི་ཀྱི་ལེའུ་ག་ཚད་པ་ཨིན་ན།', null, 'Ri-thang mtshams is the 14th chapter. Source: Tshadpa_Sowa PDF p.67-77 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_79', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'བཅུ་དྲུག་པ།', false, 1), ('B', 'བཅུ་བཞི་པ།', true, 2), ('C', 'བཅུ་གསུམ་པ།', false, 3), ('D', 'བཅུ་ལྔ་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_79';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རི་ཐང་མཚམས་ཟེར་མི་འདི་ ཚད་པ་ཟད་མཚམས་ལུ་ གང་སྐྱེ་བའི་མཚམས་ཨིན་ན།', null, 'It is the boundary where heat ends and cold rlung rises. Source: Tshadpa_Sowa PDF p.68 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_80', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཚད་པ་གསར་པ།', false, 1), ('B', 'ཟས་མི་འཇུ་བ།', false, 2), ('C', 'ཁྲག་གི་ནད།', false, 3), ('D', 'གྲང་རླུང་།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_80';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཞུ་འཁྱགས་ཟེར་བའི་དཔེ་ གང་དང་འདྲ་བར་བཤད་ག།', null, 'Like winter ice melted by the sun yet freezing again. Source: Tshadpa_Sowa PDF p.68 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_81', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཆུ་གོང་ལས་འབབ་པ།', false, 1), ('B', 'མེ་ཤི་བ།', false, 2), ('C', 'དགུན་ཆུ་འཁྱགས་པ་ཉི་མའི་འོད་ཀྱིས་ཞུ་ཡང་སླར་འཁྱགས་པ།', true, 3), ('D', 'རླུང་འཚུབ་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_81';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རླུང་གི་ཞུ་འཁྱགས་ལུ་ བཅོས་ཐབས་ཁྱད་པར་འདི་ག་འདི་ཨིན་ན།', null, 'Rlung: meet it early with food and calm the rlung; mkhris: wait at the pass; bad-kan: cut afterwards. Source: Tshadpa_Sowa PDF p.68 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_82', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཟས་ཀྱིས་སྔུན་ནས་བསུ་ཞིང་རླུང་སྣ་གླན་པ།', true, 1), ('B', 'འཕྲང་ལ་བསྒུག་པ།', false, 2), ('C', 'ཕྱི་རྗེས་བཅད་པ།', false, 3), ('D', 'ཐོག་བབས་བསད་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_82';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མཁྲིས་པའི་ཞུ་འཁྱགས་ལུ་ བཅོས་ཐབས་ཁྱད་པར་འདི་ག་འདི་ཨིན་ན།', null, 'Mkhris-pa zhu-''khyags is waited for at the pass. Source: Tshadpa_Sowa PDF p.68 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_83', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རྒྱུན་སྦྱོང་།', false, 1), ('B', 'འཕྲང་ལ་བསྒུག་པ།', true, 2), ('C', 'ཕྱི་རྗེས་བཅད་པ།', false, 3), ('D', 'སྔུན་ནས་བསུ་བ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_83';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བད་ཀན་གྱི་ཞུ་འཁྱགས་ལུ་ བཅོས་ཐབས་ཁྱད་པར་འདི་ག་འདི་ཨིན་ན།', null, 'Bad-kan: cut the later part after heat is surely finished. Source: Tshadpa_Sowa PDF p.68 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_84', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྔུན་ནས་བསུ་བ།', false, 1), ('B', 'ཚ་བ་ཟད་ངེས་པའི་ཕྱི་རྗེས་བཅད་པ།', true, 2), ('C', 'འཕྲང་ལ་བསྒུག་པ།', false, 3), ('D', 'ཐོག་བབས་སུ་བསད་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_84';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རླུང་གི་ཞུ་འཁྱགས་འཁྲུལ་སོ་ཆེ་བའི་རྒྱུ་མཚན་འདི་ག་འདི་ཨིན་ན།', null, 'Rlung zhu-''khyags is unclear and arises easily, so confusion is great. Source: Tshadpa_Sowa PDF p.70 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_85', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ལུས་ཤེད་ཆུང་བ།', false, 1), ('B', 'སྨན་མེད་པ།', false, 2), ('C', 'མི་གསལ་བ་དང་འབྱུང་སླ་བ།', true, 3), ('D', 'ནད་ཆེ་བ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_85';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རླུང་གི་ཞུ་འཁྱགས་ལུ་ ལྕེ་སྟེང་གི་རྟགས་འདི་ག་འདི་ཨིན་ན།', null, 'Tongue dry, red and very rough. Source: Tshadpa_Sowa PDF p.70 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_86', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'དཀར་པོ་གཤེར་བ།', false, 1), ('B', 'སེར་པོའི་གཡོགས་ཅན།', false, 2), ('C', 'སྔོན་པོ་རློན་པ།', false, 3), ('D', 'སྐམ་ཡང་དམར་ལ་ཤིན་ཏུ་རྩུབ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_86';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མཁྲིས་པའི་ཞུ་འཁྱགས་འབྱུང་བའི་ནད་པ་འདི་ ག་འདི་ཨིན་ན།', null, 'A youth with strong blood and mkhris-pa. Source: Tshadpa_Sowa PDF p.73 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_87', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མི་མེད་པར་གཅིག་པ།', false, 1), ('B', 'ན་ཚོད་དར་མ་ཁྲག་མཁྲིས་ཆེ་བ།', true, 2), ('C', 'བྱིས་པ་བད་ཀན་ཆེ་བ།', false, 3), ('D', 'ལོ་རྒས་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_87';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མཁྲིས་པའི་ཞུ་འཁྱགས་སུ་སླེབས་པའི་རྟགས་འདི་ག་འདི་ཨིན་ན།', null, 'Unexplained sweating, urine red-yellow, no tingling at sleep, comfortable breathing. Source: Tshadpa_Sowa PDF p.74 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_88', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རྩ་བྱིང་དལ་ཞིང་ཆུ་སྔོན་པོ།', false, 1), ('B', 'དོན་མེད་རྔུལ་འབྱུང་ཞིང་ཆུ་མདོག་དམར་སེར།', true, 2), ('C', 'སྐྲ་རྩ་སེང་ཞིང་ཁ་ཟས་མི་འཇུ།', false, 3), ('D', 'རྐང་བོལ་སྐྲངས་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_88';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བད་ཀན་གྱི་ཞུ་འཁྱགས་ལུ་ བཅོས་ཐབས་འདི་ག་འདི་ཨིན་ན།', null, 'Meat, alcohol and warm nourishing food may be given freely. Source: Tshadpa_Sowa PDF p.77 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_89', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཤ་ཆང་དྲོད་བཅུད་ལྷུག་པར་བཏང་བ།', true, 1), ('B', 'བསིལ་སྨན་དྲག་པོ་བཏང་།', false, 2), ('C', 'ཟས་ཉུང་ངུ་ནས་བྲིད་པ།', false, 3), ('D', 'ཁྲག་འདོན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_89';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བད་ཀན་གྱི་ཞུ་འཁྱགས་ལུ་ མེ་དྲོད་བསྐྱེད་པའི་ཐབས་འདི་ག་འདི་ཨིན་ན།', null, 'Gyam-tsha three decoction, se-''bru four or rgod-ma-kha powder to kindle digestion. Source: Tshadpa_Sowa PDF p.77 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9_90', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཏིག་ཏ་གསུམ་ཐང་།', false, 1), ('B', 'འབྲས་བུ་གསུམ་ཐང་།', false, 2), ('C', 'རྒྱམ་ཚྭ་གསུམ་ཐང་ངམ་སེ་འབྲུ་བཞི་པ།', true, 3), ('D', 'ག་བུར་རྒྱལ་བློན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9_90';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'ཚ་བའི་ནད་ཀྱི་རྐྱེན་བཞི་གང་ཨིན་ན་བཀོད་ཞིནམ་ལས་ རེ་རེའི་དཔེར་བརྗོད་གཅིག་བྲིས། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): རྐྱེན་བཞི་ནི་དུས་དང་གདོན་དང་ཟས་དང་སྤྱོད་ལམ་ཨིན། དུས་ཀྱི་རྐྱེན་ལུ་སྟོན་ཚད་དང་དཔྱིད་ཚད། གདོན་ལུ་དྲག་པོ་ཁྲོས་པ་དང་མ་མོ་མཁའ་འགྲོ། ཟས་ལུ་ཤ་དང་ཆང་དང་བུ་རམ་དང་ཚ་སྐྱུར་ལན་ཚྭའི་རོ། སྤྱོད་ལམ་ལུ་མི་ཐེག་པའི་ཁུར་འཁུར་བ་དང་གཡང་དུ་ལྷུང་བ་ལ་སོགས་དྲག་ཤུལ་གྱི་ལས། (Tshadpa_Sowa PDF p.5-6)', null, '[{"point": "Answer marked by a Drungtsho against the Gyud-zhi / textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD9_1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD9_1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD9_1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD9_1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'ཚ་བའི་གནས་སྐབས་དྲུག་གི་མིང་བཀོད་ཞིནམ་ལས་ མ་སྨིན་པ་དང་རྙོགས་པའི་རྟགས་གྲལ་རེ་བྲིས། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): མ་སྨིན་པ། རྒྱས་པ། སྟོངས་པ། གབ་པ། རྙིངས་པ། རྙོགས་པ་དྲུག། མ་སྨིན་པའི་ཚ་བ་ལུ་ཕྲུམ་སེར་དང་གྲང་ཤུམ་བྱེད། རྙོགས་པའི་ཚད་པ་ལུ་རྔུལ་མང་། བ་སྤུ་བརྩེ། སྣ་ཁྲག་འབྱུང་། གདོང་གཡོ། (Tshadpa_Sowa PDF p.9, 12-13)', null, '[{"point": "Answer marked by a Drungtsho against the Gyud-zhi / textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD9_2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD9_2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD9_2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD9_2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'དཔྱད་ཀྱི་བཅོས་ཐབས་དྲུག་གི་མིང་བཀོད་ཞིནམ་ལས་ གཏར་དང་རྔུལ་དབྱུང་གི་ལས་ཀ་བྲིས། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): དྲུག་ནི་གཏར། རྔུལ། དུགས། ལུམས། ཆུ། མེ། གཏར་གྱིས་རྩ་ལམ་གྱི་ཁྲག་ངན་སྦྱང་། རྔུལ་དབྱུང་གིས་ཚད་པའི་རླངས་པ་བ་སྤུ་ནས་ཕྱིར་དབྱུང་། (Tshadpa_Sowa PDF p.32-34)', null, '[{"point": "Answer marked by a Drungtsho against the Gyud-zhi / textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD9_3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD9_3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD9_3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD9_3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'ཚ་བ་ཉེས་པས་དབྱེ་བ་ལྔ་བཀོད་ཞིནམ་ལས་ རླུང་དང་མཁྲིས་པའི་ཚ་བ་བཅོས་ཚུལ་གྱི་ཁྱད་པར་བྲིས། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): ལྔ་ནི་རླུང་། མཁྲིས་པ། བད་ཀན། ཁྲག ཆུ་སེར། རླུང་གི་ཚ་བ་འབྲོས་འདེད་ཚུལ། མཁྲིས་པའི་ཚ་བ་ཟགས་བཅད་ཚུལ། བད་ཀན་མགོ་སྤུར། ཁྲག་ཤེད་དམད། ཆུ་སེར་སྦྱང་སྐེམ། (Tshadpa_Sowa PDF p.8, 17)', null, '[{"point": "Answer marked by a Drungtsho against the Gyud-zhi / textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD9_4', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD9_4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD9_4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD9_4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'ཚ་གྲང་གལ་མདོའི་ལེའུ་ནང་ ངོས་འཛིན་བརྟག་ཐབས་བཅུ་པོའི་མིང་བཀོད། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): རྒྱུ་རྐྱེན། ཡུལ། དུས། རང་བཞིན། ན་ཚོད། གནས་ས། ཉིན་ཞག། ཐས་ཟོས། གོམས་པ། ཆུ་གཅིན་བཅུ་ཨིན། (Tshadpa_Sowa PDF p.48)', null, '[{"point": "Answer marked by a Drungtsho against the Gyud-zhi / textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD9_5', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD9_5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD9_5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD9_5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'ཚ་གྲང་འཁྲུལ་གཞིའི་ལྟར་སྣང་ལྔ་བཀོད་ཞིནམ་ལས་ རིམ་པ་བཞིན་བསལ་ཚུལ་མདོར་བསྡུས་བྲིས། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): ལྔ་ནི་ནད་གཞི་(མིང)། རྟགས། བཅོས་ཐབས། གོམས་པ། བཅོས་སྐྱེད་ཀྱི་ལྟར་སྣང་། མིང་གི་འཁྲུལ་སོ་རྟགས་ཀྱིས། རྟགས་ཀྱི་འཁྲུལ་སོ་བཅོས་ཀྱིས། བཅོས་ཀྱི་འཁྲུལ་སོ་གོམས་པས། གོམས་པའི་འཁྲུལ་སོ་བཅོས་སྐྱེད་ཀྱིས། བཅོས་སྐྱེད་ཀྱི་འཁྲུལ་སོ་ཆུས་བསལ། ཆུ་མདོག་གི་འཁྲུལ་སོ་ཀུ་ཡས་བསལ། (Tshadpa_Sowa PDF p.54, 66)', null, '[{"point": "Answer marked by a Drungtsho against the Gyud-zhi / textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD9_6', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD9_6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD9_6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD9_6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'རི་ཐང་མཚམས་ཀྱི་འཕྲང་གསུམ་གྱི་མིང་བཀོད་ཞིནམ་ལས་ རླུང་དང་བད་ཀན་གྱི་ཞུ་འཁྱགས་བཅོས་ཚུལ་གྱི་ཁྱད་པར་བྲིས། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): འཕྲང་གསུམ་ནི་རླུང་གི་ཞུ་འཁྱགས། མཁྲིས་པའི་ཞུ་འཁྱགས། བད་ཀན་གྱི་ཞུ་འཁྱགས། རླུང་ལུ་ཟས་ཀྱིས་སྔུན་ནས་བསུ་ཞིང་རླུང་སྣ་གླན། མཁྲིས་པ་འཕྲང་ལ་བསྒུག་། བད་ཀན་ཚ་བ་ཟད་ངེས་པའི་ཕྱི་རྗེས་བཅད། (Tshadpa_Sowa PDF p.68)', null, '[{"point": "Answer marked by a Drungtsho against the Gyud-zhi / textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD9_7', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD9_7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD9_7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD9_7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'རི་ཐང་མཚམས་ཟེར་བའི་མིང་གི་དོན་དང་ ཞུ་འཁྱགས་ཟེར་བའི་དཔེ་བྲིས། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): རི་ཟད་ནས་ཐང་དུ་སླེབས་མཚམས་ལྟར་ཚད་པ་ཟད་ཅིང་གྲང་རླུང་སྐྱེ་བའི་མཚམས། དགུན་ཆུ་འཁྱགས་པ་ཉི་འོད་ཀྱིས་ཞུ་ཡང་སླར་འཁྱགས་པ་ལྟར། ཚད་པ་ཞིའི་རྗེས་གྲང་བར་ལྡོག་ན་སླར་འཁྲུལ་སོ་སྐྱེ། (Tshadpa_Sowa PDF p.68)', null, '[{"point": "Answer marked by a Drungtsho against the Gyud-zhi / textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 9", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD9_8', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD9_8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD9_8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD9_8';
commit;

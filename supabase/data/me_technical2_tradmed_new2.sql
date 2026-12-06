-- ME Paper II (Technical, Traditional Medicine): new questions, batch 2: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'general-subject-knowledge'), 'traditional-medicine-general-subject-knowledge', 'Traditional Medicine: general subject knowledge' on conflict (subject_id, slug) do nothing;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འབྱུང་བ་ས་དང་ཆུ་གཉིས་ལས་ འཁྲུངས་པའི་རོ་འདི་ག་འདི་ཨིན་ན།', null, 'མངར་བ arises from ས་དང་ཆུ (taste-element table). (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM2_1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མངར་བ', true, 1), ('B', 'ཚ་བ', false, 2), ('C', 'སྐྱུར་བ', false, 3), ('D', 'ཁ་བ', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM2_1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འབྱུང་བ་ས་དང་མེ་གཉིས་ལས་ འཁྲུངས་པའི་རོ་འདི་ག་འདི་ཨིན་ན།', null, 'སྐྱུར་བ arises from ས་དང་མེ (taste-element table). (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM2_2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྐྱུར་བ', true, 1), ('B', 'ཁ་བ', false, 2), ('C', 'ལན་ཚྭ', false, 3), ('D', 'མངར་བ', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM2_2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འབྱུང་བ་ཆུ་དང་མེ་གཉིས་ལས་ འཁྲུངས་པའི་རོ་འདི་ག་འདི་ཨིན་ན།', null, 'ལན་ཚྭ arises from ཆུ་དང་མེ (taste-element table). (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM2_3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མངར་བ', false, 1), ('B', 'ཚ་བ', false, 2), ('C', 'བསྐ་བ', false, 3), ('D', 'ལན་ཚྭ', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM2_3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འབྱུང་བ་ཆུ་དང་རླུང་གཉིས་ལས་ འཁྲུངས་པའི་རོ་འདི་ག་འདི་ཨིན་ན།', null, 'ཁ་བ arises from ཆུ་དང་རླུང་ (taste-element table). (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM2_4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'བསྐ་བ', false, 1), ('B', 'མངར་བ', false, 2), ('C', 'ཁ་བ', true, 3), ('D', 'ཚ་བ', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM2_4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འབྱུང་བ་མེ་དང་རླུང་གཉིས་ལས་ འཁྲུངས་པའི་རོ་འདི་ག་འདི་ཨིན་ན།', null, 'ཚ་བ arises from མེ་དང་རླུང་ (taste-element table). (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM2_5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཁ་བ', false, 1), ('B', 'བསྐ་བ', false, 2), ('C', 'ཚ་བ', true, 3), ('D', 'ལན་ཚྭ', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM2_5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འབྱུང་བ་ས་དང་རླུང་གཉིས་ལས་ འཁྲུངས་པའི་རོ་འདི་ག་འདི་ཨིན་ན།', null, 'བསྐ་བ arises from ས་དང་རླུང་ (taste-element table). (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM2_6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཚ་བ', false, 1), ('B', 'ཁ་བ', false, 2), ('C', 'ལན་ཚྭ', false, 3), ('D', 'བསྐ་བ', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM2_6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རླུང་གི་ནད་འཁྲུངས་པའི་ཉོན་མོངས་འདི་ག་འདི་ཨིན་ན།', null, 'རླུང་གི་ནད: arises from ཆགས་པ (attachment-rlung, anger-mkhris, ignorance-bad-kan). (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM2_7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཞེ་སྡང་', false, 1), ('B', 'ང་རྒྱལ།', false, 2), ('C', 'གཏི་མུག', false, 3), ('D', 'ཆགས་པ', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM2_7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མཁྲིས་པའི་ནད་འཁྲུངས་པའི་ཉོན་མོངས་འདི་ག་འདི་ཨིན་ན།', null, 'མཁྲིས་པའི་ནད: arises from ཞེ་སྡང་ (attachment-rlung, anger-mkhris, ignorance-bad-kan). (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM2_8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གཏི་མུག', false, 1), ('B', 'ཞེ་སྡང་', true, 2), ('C', 'ཆགས་པ', false, 3), ('D', 'ང་རྒྱལ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM2_8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བད་ཀན་གྱི་ནད་འཁྲུངས་པའི་ཉོན་མོངས་འདི་ག་འདི་ཨིན་ན།', null, 'བད་ཀན་གྱི་ནད: arises from གཏི་མུག (attachment-rlung, anger-mkhris, ignorance-bad-kan). (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM2_9', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ང་རྒྱལ།', false, 1), ('B', 'ཞེ་སྡང་', false, 2), ('C', 'གཏི་མུག', true, 3), ('D', 'ཆགས་པ', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM2_9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྲ་བ་འདི་ འབྱུང་བ་ག་འདི་གི་ཁྱད་ཆོས་ཨིན་ན།', null, 'སྲ་བ is the quality of ས་འབྱུང་བ. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM2_10', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མེ་འབྱུང་བ', false, 1), ('B', 'ཆུ་འབྱུང་བ', false, 2), ('C', 'རླུང་འབྱུང་བ', false, 3), ('D', 'ས་འབྱུང་བ', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM2_10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'གཤེར་བ་འདི་ འབྱུང་བ་ག་འདི་གི་ཁྱད་ཆོས་ཨིན་ན།', null, 'གཤེར་བ is the quality of ཆུ་འབྱུང་བ. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM2_11', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མེ་འབྱུང་བ', false, 1), ('B', 'རླུང་འབྱུང་བ', false, 2), ('C', 'ས་འབྱུང་བ', false, 3), ('D', 'ཆུ་འབྱུང་བ', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM2_11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཚ་བ་འདི་ འབྱུང་བ་ག་འདི་གི་ཁྱད་ཆོས་ཨིན་ན།', null, 'ཚ་བ is the quality of མེ་འབྱུང་བ. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM2_12', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མེ་འབྱུང་བ', true, 1), ('B', 'ནམ་མཁའ་འབྱུང་བ', false, 2), ('C', 'ས་འབྱུང་བ', false, 3), ('D', 'ཆུ་འབྱུང་བ', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM2_12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'གཡོ་བ་འདི་ འབྱུང་བ་ག་འདི་གི་ཁྱད་ཆོས་ཨིན་ན།', null, 'གཡོ་བ is the quality of རླུང་འབྱུང་བ. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM2_13', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རླུང་འབྱུང་བ', true, 1), ('B', 'ས་འབྱུང་བ', false, 2), ('C', 'ཆུ་འབྱུང་བ', false, 3), ('D', 'མེ་འབྱུང་བ', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM2_13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཐོགས་མེད་པ་འདི་ འབྱུང་བ་ག་འདི་གི་ཁྱད་ཆོས་ཨིན་ན།', null, 'ཐོགས་མེད་པ is the quality of ནམ་མཁའ་འབྱུང་བ. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM2_14', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ས་འབྱུང་བ', false, 1), ('B', 'མེ་འབྱུང་བ', false, 2), ('C', 'ནམ་མཁའ་འབྱུང་བ', true, 3), ('D', 'ཆུ་འབྱུང་བ', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM2_14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཟས་ཀྱི་དྭངས་མའི་རྗེས་ལུ་སྐྱེ་མི་འདི་ ལུས་ཟུངས་བདུན་ནང་ག་འདི་ཨིན་ན།', null, 'Constituent order: chyle, blood, flesh, fat, bone, marrow, regenerative fluid: ཁྲག follows. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM2_15', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཁྲག', true, 1), ('B', 'ཁུ་བ', false, 2), ('C', 'ཚིལ', false, 3), ('D', 'རྐང་', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM2_15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཁྲག་གི་རྗེས་ལུ་སྐྱེ་མི་འདི་ ལུས་ཟུངས་བདུན་ནང་ག་འདི་ཨིན་ན།', null, 'Constituent order: chyle, blood, flesh, fat, bone, marrow, regenerative fluid: ཤ follows. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM2_16', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཁུ་བ', false, 1), ('B', 'རྐང་', false, 2), ('C', 'ཤ', true, 3), ('D', 'ཁྲག', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM2_16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཤ་འི་རྗེས་ལུ་སྐྱེ་མི་འདི་ ལུས་ཟུངས་བདུན་ནང་ག་འདི་ཨིན་ན།', null, 'Constituent order: chyle, blood, flesh, fat, bone, marrow, regenerative fluid: ཚིལ follows. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM2_17', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རྐང་', false, 1), ('B', 'ཤ', false, 2), ('C', 'ཁུ་བ', false, 3), ('D', 'ཚིལ', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM2_17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཚིལ་གྱི་རྗེས་ལུ་སྐྱེ་མི་འདི་ ལུས་ཟུངས་བདུན་ནང་ག་འདི་ཨིན་ན།', null, 'Constituent order: chyle, blood, flesh, fat, bone, marrow, regenerative fluid: རུས་པ follows. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM2_18', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཤ', false, 1), ('B', 'རུས་པ', true, 2), ('C', 'རྐང་', false, 3), ('D', 'ཚིལ', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM2_18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རུས་པའི་རྗེས་ལུ་སྐྱེ་མི་འདི་ ལུས་ཟུངས་བདུན་ནང་ག་འདི་ཨིན་ན།', null, 'Constituent order: chyle, blood, flesh, fat, bone, marrow, regenerative fluid: རྐང་ follows. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM2_19', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རྐང་', true, 1), ('B', 'རུས་པ', false, 2), ('C', 'ཁུ་བ', false, 3), ('D', 'ཤ', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM2_19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྐང་གི་རྗེས་ལུ་སྐྱེ་མི་འདི་ ལུས་ཟུངས་བདུན་ནང་ག་འདི་ཨིན་ན།', null, 'Constituent order: chyle, blood, flesh, fat, bone, marrow, regenerative fluid: ཁུ་བ follows. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM2_20', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རུས་པ', false, 1), ('B', 'ཁུ་བ', true, 2), ('C', 'ཁྲག', false, 3), ('D', 'ཚིལ', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM2_20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཞུ་བྱེད་མཁྲིས་པ་འདི་ ལུས་ཀྱི་ག་འདི་ལུ་གནས་ཡོདཔ་ཨིན་ན།', null, 'Seat of ཞུ་བྱེད་མཁྲིས་པ: ལྟོ་བ. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM2_21', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མཆིན་པ', false, 1), ('B', 'མིག', false, 2), ('C', 'མགོ', false, 3), ('D', 'ལྟོ་བ', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM2_21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མཐོང་བྱེད་མཁྲིས་པ་འདི་ ལུས་ཀྱི་ག་འདི་ལུ་གནས་ཡོདཔ་ཨིན་ན།', null, 'Seat of མཐོང་བྱེད་མཁྲིས་པ: མིག. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM2_22', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མགོ', false, 1), ('B', 'མཆིན་པ', false, 2), ('C', 'མིག', true, 3), ('D', 'ལྟོ་བ', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM2_22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མདོག་གསལ་མཁྲིས་པ་འདི་ ལུས་ཀྱི་ག་འདི་ལུ་གནས་ཡོདཔ་ཨིན་ན།', null, 'Seat of མདོག་གསལ་མཁྲིས་པ: པགས་པ. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM2_23', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མིག', false, 1), ('B', 'མཆིན་པ', false, 2), ('C', 'ལྕེ', false, 3), ('D', 'པགས་པ', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM2_23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྒྱུར་བྱེད་མཁྲིས་པ་འདི་ ལུས་ཀྱི་ག་འདི་ལུ་གནས་ཡོདཔ་ཨིན་ན།', null, 'Seat of སྒྱུར་བྱེད་མཁྲིས་པ: མཆིན་པ. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM2_24', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཚིགས', false, 1), ('B', 'མཆིན་པ', true, 2), ('C', 'མགོ', false, 3), ('D', 'པགས་པ', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM2_24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྒྲུབ་བྱེད་མཁྲིས་པ་འདི་ ལུས་ཀྱི་ག་འདི་ལུ་གནས་ཡོདཔ་ཨིན་ན།', null, 'Seat of སྒྲུབ་བྱེད་མཁྲིས་པ: སྙིང་. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM2_25', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྙིང་', true, 1), ('B', 'ལྕེ', false, 2), ('C', 'མིག', false, 3), ('D', 'ལྟོ་བ', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM2_25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མྱོང་བྱེད་བད་ཀན་འདི་ ལུས་ཀྱི་ག་འདི་ལུ་གནས་ཡོདཔ་ཨིན་ན།', null, 'Seat of མྱོང་བྱེད་བད་ཀན: ལྕེ. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM2_26', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'པགས་པ', false, 1), ('B', 'ལྕེ', true, 2), ('C', 'མིག', false, 3), ('D', 'མགོ', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM2_26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འབྱོར་བྱེད་བད་ཀན་འདི་ ལུས་ཀྱི་ག་འདི་ལུ་གནས་ཡོདཔ་ཨིན་ན།', null, 'Seat of འབྱོར་བྱེད་བད་ཀན: ཚིགས. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM2_27', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'པགས་པ', false, 1), ('B', 'མཆིན་པ', false, 2), ('C', 'ཚིགས', true, 3), ('D', 'ལྕེ', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM2_27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཚིམ་བྱེད་བད་ཀན་འདི་ ལུས་ཀྱི་ག་འདི་ལུ་གནས་ཡོདཔ་ཨིན་ན།', null, 'Seat of ཚིམ་བྱེད་བད་ཀན: མགོ. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM2_28', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'པགས་པ', false, 1), ('B', 'མགོ', true, 2), ('C', 'ཚིགས', false, 3), ('D', 'སྙིང་', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM2_28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རླུང་ལས་འཁྲུངས་པའི་ནད་ནང་ ཁྱད་ཆོས་རྩུབ་པ་ཡོད་མི་འདི་གིས་ ཉེས་པ་ག་འདི་ངོས་འཛིན་འབད་ཚུགས་ག།', null, 'Rough is the quality of rlung. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM2_29', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རླུང་།', true, 1), ('B', 'མཁྲིས་པ།', false, 2), ('C', 'བད་ཀན།', false, 3), ('D', 'ཁྲག', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM2_29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཚ་བའི་ཁྱད་ཆོས་ཅན་ཨིན་མི་ཉེས་པ་འདི་ག་འདི་ཨིན་ན།', null, 'Hot is the quality of mkhris-pa. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM2_30', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཚིལ', false, 1), ('B', 'མཁྲིས་པ།', true, 2), ('C', 'རླུང་།', false, 3), ('D', 'བད་ཀན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM2_30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལྕི་བའི་ཁྱད་ཆོས་ཅན་ཨིན་མི་ཉེས་པ་འདི་ག་འདི་ཨིན་ན།', null, 'Heavy is the quality of bad-kan. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM2_31', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རླུང་།', false, 1), ('B', 'ཁུ་བ', false, 2), ('C', 'མཁྲིས་པ།', false, 3), ('D', 'བད་ཀན།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM2_31';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལུས་ཟུངས་བདུན་ནང་ ཐོག་མར་ཨིན་མི་འདི་ག་འདི་ཨིན་ན།', null, 'The first of the seven constituents is the chyle (essence of food). (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM2_32', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཁྲག', false, 1), ('B', 'ཟས་ཀྱི་དྭངས་མ།', true, 2), ('C', 'ཁུ་བ', false, 3), ('D', 'ཚིལ', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM2_32';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལུས་ཟུངས་བདུན་ཟེར་མི་ནང་ ཁུ་བ་འདི་གྲངས་ག་ཚད་པ་ཨིན་ན།', null, 'The regenerative fluid is the seventh. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM2_33', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'བདུན་པ།', true, 1), ('B', 'ལྔ་པ།', false, 2), ('C', 'བརྒྱད་པ།', false, 3), ('D', 'དྲུག་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM2_33';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ནུས་པ་བརྒྱད་ནང་ ལྕི་བའི་ཁ་གཏད་ཨིན་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Heavy is opposite to light among the eight potencies. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM2_34', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཡང་བ།', true, 1), ('B', 'བསིལ་བ།', false, 2), ('C', 'སྣུམ་པ།', false, 3), ('D', 'ཚ་བ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM2_34';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ནུས་པ་བརྒྱད་ནང་ སྣུམ་པའི་ཁ་གཏད་ཨིན་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Oily is opposite to rough. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM2_35', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'བསིལ་བ།', false, 1), ('B', 'ལྕི་བ།', false, 2), ('C', 'ཡང་བ།', false, 3), ('D', 'རྩུབ་པ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM2_35';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ནུས་པ་བརྒྱད་ནང་ བསིལ་བའི་ཁ་གཏད་ཨིན་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Cool is opposite to hot. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM2_36', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ལྕི་བ།', false, 1), ('B', 'ཡང་བ།', false, 2), ('C', 'ཚ་བ།', true, 3), ('D', 'སྣུམ་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM2_36';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ནད་རིགས་བཞི་བརྒྱ་ར་བཞི་ཟེར་མི་འདི་ ག་ཚད་ཀྱི་གྲངས་ཨིན་ན།', null, 'The Gyud-zhi counts 404 disorders. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM2_37', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༣༡༣', false, 1), ('B', '༥༠༤', false, 2), ('C', '༤༠༤', true, 3), ('D', '༡༠༡', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM2_37';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ནད་ཆུང་ཀུ་ཅིག་ལུ་ ཐོག་མར་ག་འདི་གིས་བཅོས་དགོཔ་ཨིན་ན།', null, 'Treatment begins with diet and behaviour, then medicine, then external therapy. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM2_38', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གཏར་དང་མེ་བཙའ།', false, 1), ('B', 'ཟས་དང་སྤྱོད་ལམ།', true, 2), ('C', 'བཤལ་དང་སྐྱུགས།', false, 3), ('D', 'སྨན་དྲག་པོ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM2_38';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཆུང་ཀུའི་དུས་ལུ་ ཉེས་པ་ག་འདི་ཤུགས་ཆེ་བ་ཨིན་ན།', null, 'Childhood: bad-kan predominates. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM2_39', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མཁྲིས་པ།', false, 1), ('B', 'ཁྲག', false, 2), ('C', 'བད་ཀན།', true, 3), ('D', 'རླུང་།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM2_39';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བར་མའི་ན་ཚོད་ལུ་ ཉེས་པ་ག་འདི་ཤུགས་ཆེ་བ་ཨིན་ན།', null, 'Middle age: mkhris-pa predominates. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM2_40', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རླུང་།', false, 1), ('B', 'མཁྲིས་པ།', true, 2), ('C', 'བད་ཀན།', false, 3), ('D', 'ཁྲག', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM2_40';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྒས་པའི་དུས་ལུ་ ཉེས་པ་ག་འདི་ཤུགས་ཆེ་བ་ཨིན་ན།', null, 'Old age: rlung predominates. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM2_41', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཁྲག', false, 1), ('B', 'བད་ཀན།', false, 2), ('C', 'རླུང་།', true, 3), ('D', 'མཁྲིས་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM2_41';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རིག་གནས་ཆེན་མོ་ལྔ་ནང་ མི་ཚུད་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Poetry is one of the five minor sciences; grammar, logic and medicine are major sciences. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM2_42', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གསོ་བ་རིག་པ།', false, 1), ('B', 'སྙན་ངག', true, 2), ('C', 'གཏན་ཚིགས་རིག་པ།', false, 3), ('D', 'སྒྲ་རིག་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM2_42';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འབྲུག་ནང་ སོ་རིག་ཟེར་མི་འདི་ ག་འདི་གི་མིང་ཐུང་ཀུ་ཨིན་ན།', null, 'Sorig is short for gso-ba rig-pa, the science of healing. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM2_43', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གསོ་བ་རིག་པ།', true, 1), ('B', 'སྒྲུང་རིག', false, 2), ('C', 'སྐར་རྩིས།', false, 3), ('D', 'རིག་འཛིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM2_43';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཁྲག་འདོན་ཐབས་འདི་ ཁྱད་པར་དུ་ནད་ག་འདི་ལུ་ཕན་ག།', null, 'Bloodletting is mainly for hot disorders. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM2_44', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གྲང་བའི་ནད།', false, 1), ('B', 'རླུང་ནད་ཡོངས།', false, 2), ('C', 'ནད་ག་ར།', false, 3), ('D', 'ཚ་བའི་ནད།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM2_44';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མེ་བཙའ་འདི་ ཁྱད་པར་དུ་ནད་ག་འདི་ལུ་ཕན་ག།', null, 'Moxibustion is mainly for cold rlung and bad-kan disorders. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM2_45', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མཁྲིས་པའི་ཚ་བའི་ནད།', false, 1), ('B', 'ཁྲག་གི་ཚ་ནད།', false, 2), ('C', 'ནད་ག་ར།', false, 3), ('D', 'རླུང་དང་བད་ཀན་གྱི་གྲང་བའི་ནད།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM2_45';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'དབུ་མ་དང་ ག་འདི་གཉིས་ཀྱིས་ རྩ་གསུམ་འགྲིག་ག།', null, 'The three main channels are the central, roma and kyangma channels. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM2_46', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'དཀར་པོ་དང་ནག་པོ།', false, 1), ('B', 'སྲོག་དང་ཚེ།', false, 2), ('C', 'རོ་མ་དང་རྐྱང་མ།', true, 3), ('D', 'ཆུ་དང་མེ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM2_46';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཚང་ལྔ་ནང་ མི་ཚུད་མི་འདི་ག་འདི་ཨིན་ན།', null, 'The five solid organs are heart, lungs, liver, spleen and kidneys; the stomach is a hollow organ. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM2_47', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ལྟོ་བ།', true, 1), ('B', 'མཁལ་མ།', false, 2), ('C', 'སྙིང་།', false, 3), ('D', 'མཆིན་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM2_47';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྣོད་དྲུག་ནང་ མི་ཚུད་མི་འདི་ག་འདི་ཨིན་ན།', null, 'The heart is a solid organ, not one of the six hollow organs. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM2_48', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གཅིན་ཕོ།', false, 1), ('B', 'སྙིང་།', true, 2), ('C', 'རྒྱུ་མ་ཆེན།', false, 3), ('D', 'ལྟོ་བ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM2_48';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'དྲི་བ་གཉིས་པ།
བཀོད་རྒྱ། འོག་ལུ་ཡོད་པའི་ས་སྟོང་ཚུ་ལུ་ འོས་འབབ་དང་བསྟུན་པའི་ཚིག་བཀོད་ཞིནམ་ལས་ དྲི་བའི་ཨང་དང་འཁྲིལ་ཏེ་ལན་ཤོག་ནང་བྲིས། (༡x༥=༥)
༡ མྱོང་བྱེད་བད་ཀན་འདི་ ལུས་ཀྱི་____ ལུ་གནས་ཡོདཔ་ཨིན།
༢ ཚིམ་བྱེད་བད་ཀན་འདི་ ལུས་ཀྱི་____ ལུ་གནས་ཡོདཔ་ཨིན།
༣ བད་ཀན་གྱི་ནད་འདི་ ____ ལས་འཁྲུངས་ཡོདཔ་ཨིན།
༤ རླུང་འབྱུང་བ་གི་ཁྱད་ཆོས་ནི་____ཨིན།
༥ ཁྲག་གི་རྗེས་ལུ་སྐྱེ་མི་ནི་____ཨིན།', 'Outline (Claude, to be confirmed by a Drungtsho): ༡ ལྕེ ༢ མགོ ༣ གཏི་མུག ༤ གཡོ་བ ༥ ཤ', null, '[{"point": "Five correct answers (1 each) - Drungtsho to confirm the key", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 5,
    540, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TS1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'TS1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TS1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 1.0, 3 from me_q where key = 'TS1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'དྲི་བ་གཉིས་པ།
བཀོད་རྒྱ། འོག་ལུ་ཡོད་པའི་ས་སྟོང་ཚུ་ལུ་ འོས་འབབ་དང་བསྟུན་པའི་ཚིག་བཀོད་ཞིནམ་ལས་ དྲི་བའི་ཨང་དང་འཁྲིལ་ཏེ་ལན་ཤོག་ནང་བྲིས། (༡x༥=༥)
༡ ས་འབྱུང་བ་གི་ཁྱད་ཆོས་ནི་____ཨིན།
༢ ནམ་མཁའ་འབྱུང་བ་གི་ཁྱད་ཆོས་ནི་____ཨིན།
༣ སྒྲུབ་བྱེད་མཁྲིས་པ་འདི་ ལུས་ཀྱི་____ ལུ་གནས་ཡོདཔ་ཨིན།
༤ བད་ཀན་གྱི་ནད་འདི་ ____ ལས་འཁྲུངས་ཡོདཔ་ཨིན།
༥ མདོག་གསལ་མཁྲིས་པ་འདི་ ལུས་ཀྱི་____ ལུ་གནས་ཡོདཔ་ཨིན།', 'Outline (Claude, to be confirmed by a Drungtsho): ༡ སྲ་བ ༢ ཐོགས་མེད་པ ༣ སྙིང་ ༤ གཏི་མུག ༥ པགས་པ', null, '[{"point": "Five correct answers (1 each) - Drungtsho to confirm the key", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 5,
    540, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TS2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'TS2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TS2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 1.0, 3 from me_q where key = 'TS2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'དྲི་བ་གཉིས་པ།
བཀོད་རྒྱ། འོག་ལུ་ཡོད་པའི་ས་སྟོང་ཚུ་ལུ་ འོས་འབབ་དང་བསྟུན་པའི་ཚིག་བཀོད་ཞིནམ་ལས་ དྲི་བའི་ཨང་དང་འཁྲིལ་ཏེ་ལན་ཤོག་ནང་བྲིས། (༡x༥=༥)
༡ ལན་ཚྭ་འདི་ འབྱུང་བ་____ ལས་འཁྲུངས་ཡོདཔ་ཨིན།
༢ རླུང་གི་ནད་འདི་ ____ ལས་འཁྲུངས་ཡོདཔ་ཨིན།
༣ ཁ་བ་འདི་ འབྱུང་བ་____ ལས་འཁྲུངས་ཡོདཔ་ཨིན།
༤ ཚིམ་བྱེད་བད་ཀན་འདི་ ལུས་ཀྱི་____ ལུ་གནས་ཡོདཔ་ཨིན།
༥ རུས་པའི་རྗེས་ལུ་སྐྱེ་མི་ནི་____ཨིན།', 'Outline (Claude, to be confirmed by a Drungtsho): ༡ ཆུ་དང་མེ ༢ ཆགས་པ ༣ ཆུ་དང་རླུང་ ༤ མགོ ༥ རྐང་', null, '[{"point": "Five correct answers (1 each) - Drungtsho to confirm the key", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 5,
    540, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TS3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'TS3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TS3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 1.0, 3 from me_q where key = 'TS3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'དྲི་བ་གཉིས་པ།
བཀོད་རྒྱ། འོག་ལུ་ཡོད་པའི་ས་སྟོང་ཚུ་ལུ་ འོས་འབབ་དང་བསྟུན་པའི་ཚིག་བཀོད་ཞིནམ་ལས་ དྲི་བའི་ཨང་དང་འཁྲིལ་ཏེ་ལན་ཤོག་ནང་བྲིས། (༡x༥=༥)
༡ མངར་བ་འདི་ འབྱུང་བ་____ ལས་འཁྲུངས་ཡོདཔ་ཨིན།
༢ མྱོང་བྱེད་བད་ཀན་འདི་ ལུས་ཀྱི་____ ལུ་གནས་ཡོདཔ་ཨིན།
༣ ཆུ་འབྱུང་བ་གི་ཁྱད་ཆོས་ནི་____ཨིན།
༤ ས་འབྱུང་བ་གི་ཁྱད་ཆོས་ནི་____ཨིན།
༥ ཁ་བ་འདི་ འབྱུང་བ་____ ལས་འཁྲུངས་ཡོདཔ་ཨིན།', 'Outline (Claude, to be confirmed by a Drungtsho): ༡ ས་དང་ཆུ ༢ ལྕེ ༣ གཤེར་བ ༤ སྲ་བ ༥ ཆུ་དང་རླུང་', null, '[{"point": "Five correct answers (1 each) - Drungtsho to confirm the key", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 5,
    540, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TS4', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'TS4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TS4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 1.0, 3 from me_q where key = 'TS4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'དྲི་བ་གཉིས་པ།
བཀོད་རྒྱ། འོག་ལུ་ཡོད་པའི་ས་སྟོང་ཚུ་ལུ་ འོས་འབབ་དང་བསྟུན་པའི་ཚིག་བཀོད་ཞིནམ་ལས་ དྲི་བའི་ཨང་དང་འཁྲིལ་ཏེ་ལན་ཤོག་ནང་བྲིས། (༡x༥=༥)
༡ ཆུ་འབྱུང་བ་གི་ཁྱད་ཆོས་ནི་____ཨིན།
༢ ལན་ཚྭ་འདི་ འབྱུང་བ་____ ལས་འཁྲུངས་ཡོདཔ་ཨིན།
༣ ཚ་བ་འདི་ འབྱུང་བ་____ ལས་འཁྲུངས་ཡོདཔ་ཨིན།
༤ མདོག་གསལ་མཁྲིས་པ་འདི་ ལུས་ཀྱི་____ ལུ་གནས་ཡོདཔ་ཨིན།
༥ མྱོང་བྱེད་བད་ཀན་འདི་ ལུས་ཀྱི་____ ལུ་གནས་ཡོདཔ་ཨིན།', 'Outline (Claude, to be confirmed by a Drungtsho): ༡ གཤེར་བ ༢ ཆུ་དང་མེ ༣ མེ་དང་རླུང་ ༤ པགས་པ ༥ ལྕེ', null, '[{"point": "Five correct answers (1 each) - Drungtsho to confirm the key", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 5,
    540, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TS5', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'TS5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TS5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 1.0, 3 from me_q where key = 'TS5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'དྲི་བ་གཉིས་པ།
བཀོད་རྒྱ། འོག་ལུ་ཡོད་པའི་ས་སྟོང་ཚུ་ལུ་ འོས་འབབ་དང་བསྟུན་པའི་ཚིག་བཀོད་ཞིནམ་ལས་ དྲི་བའི་ཨང་དང་འཁྲིལ་ཏེ་ལན་ཤོག་ནང་བྲིས། (༡x༥=༥)
༡ མཁྲིས་པའི་ནད་འདི་ ____ ལས་འཁྲུངས་ཡོདཔ་ཨིན།
༢ ནམ་མཁའ་འབྱུང་བ་གི་ཁྱད་ཆོས་ནི་____ཨིན།
༣ མདོག་གསལ་མཁྲིས་པ་འདི་ ལུས་ཀྱི་____ ལུ་གནས་ཡོདཔ་ཨིན།
༤ རླུང་འབྱུང་བ་གི་ཁྱད་ཆོས་ནི་____ཨིན།
༥ ས་འབྱུང་བ་གི་ཁྱད་ཆོས་ནི་____ཨིན།', 'Outline (Claude, to be confirmed by a Drungtsho): ༡ ཞེ་སྡང་ ༢ ཐོགས་མེད་པ ༣ པགས་པ ༤ གཡོ་བ ༥ སྲ་བ', null, '[{"point": "Five correct answers (1 each) - Drungtsho to confirm the key", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 5,
    540, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TS6', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'TS6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TS6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 1.0, 3 from me_q where key = 'TS6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'དྲི་བ་གཉིས་པ།
བཀོད་རྒྱ། འོག་ལུ་ཡོད་པའི་ས་སྟོང་ཚུ་ལུ་ འོས་འབབ་དང་བསྟུན་པའི་ཚིག་བཀོད་ཞིནམ་ལས་ དྲི་བའི་ཨང་དང་འཁྲིལ་ཏེ་ལན་ཤོག་ནང་བྲིས། (༡x༥=༥)
༡ རྐང་གི་རྗེས་ལུ་སྐྱེ་མི་ནི་____ཨིན།
༢ ས་འབྱུང་བ་གི་ཁྱད་ཆོས་ནི་____ཨིན།
༣ རླུང་གི་ནད་འདི་ ____ ལས་འཁྲུངས་ཡོདཔ་ཨིན།
༤ ཚིལ་གྱི་རྗེས་ལུ་སྐྱེ་མི་ནི་____ཨིན།
༥ ཁ་བ་འདི་ འབྱུང་བ་____ ལས་འཁྲུངས་ཡོདཔ་ཨིན།', 'Outline (Claude, to be confirmed by a Drungtsho): ༡ ཁུ་བ ༢ སྲ་བ ༣ ཆགས་པ ༤ རུས་པ ༥ ཆུ་དང་རླུང་', null, '[{"point": "Five correct answers (1 each) - Drungtsho to confirm the key", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 5,
    540, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TS7', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'TS7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TS7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 1.0, 3 from me_q where key = 'TS7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'དྲི་བ་གཉིས་པ།
བཀོད་རྒྱ། འོག་ལུ་ཡོད་པའི་ས་སྟོང་ཚུ་ལུ་ འོས་འབབ་དང་བསྟུན་པའི་ཚིག་བཀོད་ཞིནམ་ལས་ དྲི་བའི་ཨང་དང་འཁྲིལ་ཏེ་ལན་ཤོག་ནང་བྲིས། (༡x༥=༥)
༡ ས་འབྱུང་བ་གི་ཁྱད་ཆོས་ནི་____ཨིན།
༢ རྐང་གི་རྗེས་ལུ་སྐྱེ་མི་ནི་____ཨིན།
༣ མེ་འབྱུང་བ་གི་ཁྱད་ཆོས་ནི་____ཨིན།
༤ བད་ཀན་གྱི་ནད་འདི་ ____ ལས་འཁྲུངས་ཡོདཔ་ཨིན།
༥ རུས་པའི་རྗེས་ལུ་སྐྱེ་མི་ནི་____ཨིན།', 'Outline (Claude, to be confirmed by a Drungtsho): ༡ སྲ་བ ༢ ཁུ་བ ༣ ཚ་བ ༤ གཏི་མུག ༥ རྐང་', null, '[{"point": "Five correct answers (1 each) - Drungtsho to confirm the key", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 5,
    540, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TS8', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'TS8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TS8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 1.0, 3 from me_q where key = 'TS8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'དྲི་བ་གསུམ་པ།
བཀོད་རྒྱ། འོག་ལུ་ཡོད་པའི་ཚིག་དོན་ཚུ་ལེགས་ཤོམ་སྦེ་ལྷག་ཞིནམ་ལས་ཨིན་པ་ཅིན་ཨིན་རྟགས་ [ཨ] བཀལ་ནི་དང་མིན་པ་ཅིན་མིན་རྟགས་ [མ] བཀལ་ཏེ་དྲི་བའི་ཨང་དང་འཁྲིལ་ཏེ་ལན་ཤོག་ནང་བྲིས། (༡x༥=༥)
༡ རྐང་གི་རྗེས་ལུ་སྐྱེ་མི་ནི་ཁུ་བ་ཨིན། ( )
༢ ཆུ་འབྱུང་བ་གི་ཁྱད་ཆོས་ནི་གཡོ་བ་ཨིན། ( )
༣ ནམ་མཁའ་འབྱུང་བ་གི་ཁྱད་ཆོས་ནི་གཤེར་བ་ཨིན། ( )
༤ མངར་བ་འདི་ འབྱུང་བ་མེ་དང་རླུང་ལས་འཁྲུངས་ཡོདཔ་ཨིན། ( )
༥ སྒྱུར་བྱེད་མཁྲིས་པ་འདི་ ལུས་ཀྱི་མཆིན་པ་ལུ་གནས་ཡོདཔ་ཨིན། ( )', 'Outline (Claude, to be confirmed by a Drungtsho): ༡ [ཨ] ༢ [མ] ༣ [མ] ༤ [མ] ༥ [ཨ]', null, '[{"point": "Five correct answers (1 each) - Drungtsho to confirm the key", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 5,
    540, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TS9', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'TS9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TS9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 1.0, 3 from me_q where key = 'TS9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'དྲི་བ་གསུམ་པ།
བཀོད་རྒྱ། འོག་ལུ་ཡོད་པའི་ཚིག་དོན་ཚུ་ལེགས་ཤོམ་སྦེ་ལྷག་ཞིནམ་ལས་ཨིན་པ་ཅིན་ཨིན་རྟགས་ [ཨ] བཀལ་ནི་དང་མིན་པ་ཅིན་མིན་རྟགས་ [མ] བཀལ་ཏེ་དྲི་བའི་ཨང་དང་འཁྲིལ་ཏེ་ལན་ཤོག་ནང་བྲིས། (༡x༥=༥)
༡ སྐྱུར་བ་འདི་ འབྱུང་བ་ས་དང་མེ་ལས་འཁྲུངས་ཡོདཔ་ཨིན། ( )
༢ རུས་པའི་རྗེས་ལུ་སྐྱེ་མི་ནི་རྐང་ཨིན། ( )
༣ མངར་བ་འདི་ འབྱུང་བ་ས་དང་ཆུ་ལས་འཁྲུངས་ཡོདཔ་ཨིན། ( )
༤ ཚིལ་གྱི་རྗེས་ལུ་སྐྱེ་མི་ནི་རུས་པ་ཨིན། ( )
༥ ཁ་བ་འདི་ འབྱུང་བ་མེ་དང་རླུང་ལས་འཁྲུངས་ཡོདཔ་ཨིན། ( )', 'Outline (Claude, to be confirmed by a Drungtsho): ༡ [ཨ] ༢ [ཨ] ༣ [ཨ] ༤ [ཨ] ༥ [མ]', null, '[{"point": "Five correct answers (1 each) - Drungtsho to confirm the key", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 5,
    540, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TS10', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'TS10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TS10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 1.0, 3 from me_q where key = 'TS10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'དྲི་བ་གསུམ་པ།
བཀོད་རྒྱ། འོག་ལུ་ཡོད་པའི་ཚིག་དོན་ཚུ་ལེགས་ཤོམ་སྦེ་ལྷག་ཞིནམ་ལས་ཨིན་པ་ཅིན་ཨིན་རྟགས་ [ཨ] བཀལ་ནི་དང་མིན་པ་ཅིན་མིན་རྟགས་ [མ] བཀལ་ཏེ་དྲི་བའི་ཨང་དང་འཁྲིལ་ཏེ་ལན་ཤོག་ནང་བྲིས། (༡x༥=༥)
༡ ཟས་ཀྱི་དྭངས་མའི་རྗེས་ལུ་སྐྱེ་མི་ནི་ཁྲག་ཨིན། ( )
༢ བསྐ་བ་འདི་ འབྱུང་བ་ས་དང་ཆུ་ལས་འཁྲུངས་ཡོདཔ་ཨིན། ( )
༣ རླུང་འབྱུང་བ་གི་ཁྱད་ཆོས་ནི་ཚ་བ་ཨིན། ( )
༤ རླུང་གི་ནད་འདི་ ཆགས་པ་ལས་འཁྲུངས་ཡོདཔ་ཨིན། ( )
༥ ཆུ་འབྱུང་བ་གི་ཁྱད་ཆོས་ནི་གཤེར་བ་ཨིན། ( )', 'Outline (Claude, to be confirmed by a Drungtsho): ༡ [ཨ] ༢ [མ] ༣ [མ] ༤ [ཨ] ༥ [ཨ]', null, '[{"point": "Five correct answers (1 each) - Drungtsho to confirm the key", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 5,
    540, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TS11', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'TS11';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TS11';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 1.0, 3 from me_q where key = 'TS11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'དྲི་བ་གསུམ་པ།
བཀོད་རྒྱ། འོག་ལུ་ཡོད་པའི་ཚིག་དོན་ཚུ་ལེགས་ཤོམ་སྦེ་ལྷག་ཞིནམ་ལས་ཨིན་པ་ཅིན་ཨིན་རྟགས་ [ཨ] བཀལ་ནི་དང་མིན་པ་ཅིན་མིན་རྟགས་ [མ] བཀལ་ཏེ་དྲི་བའི་ཨང་དང་འཁྲིལ་ཏེ་ལན་ཤོག་ནང་བྲིས། (༡x༥=༥)
༡ རླུང་གི་ནད་འདི་ གཏི་མུག་ལས་འཁྲུངས་ཡོདཔ་ཨིན། ( )
༢ མེ་འབྱུང་བ་གི་ཁྱད་ཆོས་ནི་ཚ་བ་ཨིན། ( )
༣ སྒྱུར་བྱེད་མཁྲིས་པ་འདི་ ལུས་ཀྱི་མིག་ལུ་གནས་ཡོདཔ་ཨིན། ( )
༤ ཚིམ་བྱེད་བད་ཀན་འདི་ ལུས་ཀྱི་མགོ་ལུ་གནས་ཡོདཔ་ཨིན། ( )
༥ ཟས་ཀྱི་དྭངས་མའི་རྗེས་ལུ་སྐྱེ་མི་ནི་ཁྲག་ཨིན། ( )', 'Outline (Claude, to be confirmed by a Drungtsho): ༡ [མ] ༢ [ཨ] ༣ [མ] ༤ [ཨ] ༥ [ཨ]', null, '[{"point": "Five correct answers (1 each) - Drungtsho to confirm the key", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 5,
    540, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TS12', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'TS12';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TS12';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 1.0, 3 from me_q where key = 'TS12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'དྲི་བ་གསུམ་པ།
བཀོད་རྒྱ། འོག་ལུ་ཡོད་པའི་ཚིག་དོན་ཚུ་ལེགས་ཤོམ་སྦེ་ལྷག་ཞིནམ་ལས་ཨིན་པ་ཅིན་ཨིན་རྟགས་ [ཨ] བཀལ་ནི་དང་མིན་པ་ཅིན་མིན་རྟགས་ [མ] བཀལ་ཏེ་དྲི་བའི་ཨང་དང་འཁྲིལ་ཏེ་ལན་ཤོག་ནང་བྲིས། (༡x༥=༥)
༡ སྐྱུར་བ་འདི་ འབྱུང་བ་ས་དང་མེ་ལས་འཁྲུངས་ཡོདཔ་ཨིན། ( )
༢ འབྱོར་བྱེད་བད་ཀན་འདི་ ལུས་ཀྱི་ཚིགས་ལུ་གནས་ཡོདཔ་ཨིན། ( )
༣ རླུང་འབྱུང་བ་གི་ཁྱད་ཆོས་ནི་གཡོ་བ་ཨིན། ( )
༤ ཚ་བ་འདི་ འབྱུང་བ་མེ་དང་རླུང་ལས་འཁྲུངས་ཡོདཔ་ཨིན། ( )
༥ ཁ་བ་འདི་ འབྱུང་བ་ཆུ་དང་མེ་ལས་འཁྲུངས་ཡོདཔ་ཨིན། ( )', 'Outline (Claude, to be confirmed by a Drungtsho): ༡ [ཨ] ༢ [ཨ] ༣ [ཨ] ༤ [ཨ] ༥ [མ]', null, '[{"point": "Five correct answers (1 each) - Drungtsho to confirm the key", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 5,
    540, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TS13', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'TS13';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TS13';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 1.0, 3 from me_q where key = 'TS13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'དྲི་བ་གསུམ་པ།
བཀོད་རྒྱ། འོག་ལུ་ཡོད་པའི་ཚིག་དོན་ཚུ་ལེགས་ཤོམ་སྦེ་ལྷག་ཞིནམ་ལས་ཨིན་པ་ཅིན་ཨིན་རྟགས་ [ཨ] བཀལ་ནི་དང་མིན་པ་ཅིན་མིན་རྟགས་ [མ] བཀལ་ཏེ་དྲི་བའི་ཨང་དང་འཁྲིལ་ཏེ་ལན་ཤོག་ནང་བྲིས། (༡x༥=༥)
༡ བསྐ་བ་འདི་ འབྱུང་བ་ས་དང་རླུང་ལས་འཁྲུངས་ཡོདཔ་ཨིན། ( )
༢ རུས་པའི་རྗེས་ལུ་སྐྱེ་མི་ནི་ཚིལ་ཨིན། ( )
༣ ཁྲག་གི་རྗེས་ལུ་སྐྱེ་མི་ནི་རུས་པ་ཨིན། ( )
༤ རླུང་གི་ནད་འདི་ ཆགས་པ་ལས་འཁྲུངས་ཡོདཔ་ཨིན། ( )
༥ མཐོང་བྱེད་མཁྲིས་པ་འདི་ ལུས་ཀྱི་མིག་ལུ་གནས་ཡོདཔ་ཨིན། ( )', 'Outline (Claude, to be confirmed by a Drungtsho): ༡ [ཨ] ༢ [མ] ༣ [མ] ༤ [ཨ] ༥ [ཨ]', null, '[{"point": "Five correct answers (1 each) - Drungtsho to confirm the key", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 5,
    540, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TS14', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'TS14';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TS14';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 1.0, 3 from me_q where key = 'TS14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'དྲི་བ་གསུམ་པ།
བཀོད་རྒྱ། འོག་ལུ་ཡོད་པའི་ཚིག་དོན་ཚུ་ལེགས་ཤོམ་སྦེ་ལྷག་ཞིནམ་ལས་ཨིན་པ་ཅིན་ཨིན་རྟགས་ [ཨ] བཀལ་ནི་དང་མིན་པ་ཅིན་མིན་རྟགས་ [མ] བཀལ་ཏེ་དྲི་བའི་ཨང་དང་འཁྲིལ་ཏེ་ལན་ཤོག་ནང་བྲིས། (༡x༥=༥)
༡ ཆུ་འབྱུང་བ་གི་ཁྱད་ཆོས་ནི་སྲ་བ་ཨིན། ( )
༢ ཚིམ་བྱེད་བད་ཀན་འདི་ ལུས་ཀྱི་མགོ་ལུ་གནས་ཡོདཔ་ཨིན། ( )
༣ མཁྲིས་པའི་ནད་འདི་ ཞེ་སྡང་ལས་འཁྲུངས་ཡོདཔ་ཨིན། ( )
༤ ཞུ་བྱེད་མཁྲིས་པ་འདི་ ལུས་ཀྱི་ལྟོ་བ་ལུ་གནས་ཡོདཔ་ཨིན། ( )
༥ ཁྲག་གི་རྗེས་ལུ་སྐྱེ་མི་ནི་ཁྲག་ཨིན། ( )', 'Outline (Claude, to be confirmed by a Drungtsho): ༡ [མ] ༢ [ཨ] ༣ [ཨ] ༤ [ཨ] ༥ [མ]', null, '[{"point": "Five correct answers (1 each) - Drungtsho to confirm the key", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 5,
    540, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TS15', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'TS15';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TS15';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 1.0, 3 from me_q where key = 'TS15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'དྲི་བ་གསུམ་པ།
བཀོད་རྒྱ། འོག་ལུ་ཡོད་པའི་ཚིག་དོན་ཚུ་ལེགས་ཤོམ་སྦེ་ལྷག་ཞིནམ་ལས་ཨིན་པ་ཅིན་ཨིན་རྟགས་ [ཨ] བཀལ་ནི་དང་མིན་པ་ཅིན་མིན་རྟགས་ [མ] བཀལ་ཏེ་དྲི་བའི་ཨང་དང་འཁྲིལ་ཏེ་ལན་ཤོག་ནང་བྲིས། (༡x༥=༥)
༡ འབྱོར་བྱེད་བད་ཀན་འདི་ ལུས་ཀྱི་ཚིགས་ལུ་གནས་ཡོདཔ་ཨིན། ( )
༢ རླུང་གི་ནད་འདི་ ཞེ་སྡང་ལས་འཁྲུངས་ཡོདཔ་ཨིན། ( )
༣ ཚ་བ་འདི་ འབྱུང་བ་མེ་དང་རླུང་ལས་འཁྲུངས་ཡོདཔ་ཨིན། ( )
༤ རྐང་གི་རྗེས་ལུ་སྐྱེ་མི་ནི་ཁུ་བ་ཨིན། ( )
༥ རུས་པའི་རྗེས་ལུ་སྐྱེ་མི་ནི་ཚིལ་ཨིན། ( )', 'Outline (Claude, to be confirmed by a Drungtsho): ༡ [ཨ] ༢ [མ] ༣ [ཨ] ༤ [ཨ] ༥ [མ]', null, '[{"point": "Five correct answers (1 each) - Drungtsho to confirm the key", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 5,
    540, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TS16', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'TS16';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TS16';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 1.0, 3 from me_q where key = 'TS16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'དྲི་བ་བཞི་པ།
བཀོད་རྒྱ། གཤམ་ལུ་འཁོད་ཡོད་མི་ཚུ་མཐུན་སྒྲིག་འབད་ཞིནམ་ལས། ཨང་རྟགས་དང་ཀ་རྟགས་ཚུ་ཅིག་ཁར་འགྲིགས་ཏེ་ལན་ཤོག་ནང་བྲིས། (༡x༥=༥)
༡ མྱོང་བྱེད་བད་ཀན
༢ འབྱོར་བྱེད་བད་ཀན
༣ ཞུ་བྱེད་མཁྲིས་པ
༤ ཚིམ་བྱེད་བད་ཀན
༥ སྒྲུབ་བྱེད་མཁྲིས་པ
ཀ ལྕེ
ཁ སྙིང་
ག མགོ
ང ཚིགས
ཅ མཆིན་པ
ཆ ལྟོ་བ
ཇ མིག', 'Outline (Claude, to be confirmed by a Drungtsho): ༡-ཀ ༢-ང ༣-ཆ ༤-ག ༥-ཁ', null, '[{"point": "Five correct answers (1 each) - Drungtsho to confirm the key", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 5,
    540, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TS17', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'TS17';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TS17';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 1.0, 3 from me_q where key = 'TS17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'དྲི་བ་བཞི་པ།
བཀོད་རྒྱ། གཤམ་ལུ་འཁོད་ཡོད་མི་ཚུ་མཐུན་སྒྲིག་འབད་ཞིནམ་ལས། ཨང་རྟགས་དང་ཀ་རྟགས་ཚུ་ཅིག་ཁར་འགྲིགས་ཏེ་ལན་ཤོག་ནང་བྲིས། (༡x༥=༥)
༡ ཁྲག་གི་རྗེས་ལུ་སྐྱེ་མི
༢ ཤ་འི་རྗེས་ལུ་སྐྱེ་མི
༣ ཚིལ་གྱི་རྗེས་ལུ་སྐྱེ་མི
༤ ཟས་ཀྱི་དྭངས་མའི་རྗེས་ལུ་སྐྱེ་མི
༥ རུས་པའི་རྗེས་ལུ་སྐྱེ་མི
ཀ ཁུ་བ
ཁ ཚིལ
ག ཤ
ང ཁྲག
ཅ རུས་པ
ཆ རྐང་', 'Outline (Claude, to be confirmed by a Drungtsho): ༡-ག ༢-ཁ ༣-ཅ ༤-ང ༥-ཆ', null, '[{"point": "Five correct answers (1 each) - Drungtsho to confirm the key", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 5,
    540, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TS18', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'TS18';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TS18';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 1.0, 3 from me_q where key = 'TS18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'དྲི་བ་བཞི་པ།
བཀོད་རྒྱ། གཤམ་ལུ་འཁོད་ཡོད་མི་ཚུ་མཐུན་སྒྲིག་འབད་ཞིནམ་ལས། ཨང་རྟགས་དང་ཀ་རྟགས་ཚུ་ཅིག་ཁར་འགྲིགས་ཏེ་ལན་ཤོག་ནང་བྲིས། (༡x༥=༥)
༡ མྱོང་བྱེད་བད་ཀན
༢ སྒྱུར་བྱེད་མཁྲིས་པ
༣ མདོག་གསལ་མཁྲིས་པ
༤ སྒྲུབ་བྱེད་མཁྲིས་པ
༥ ཞུ་བྱེད་མཁྲིས་པ
ཀ ལྕེ
ཁ སྙིང་
ག ལྟོ་བ
ང ཚིགས
ཅ མགོ
ཆ མཆིན་པ
ཇ པགས་པ', 'Outline (Claude, to be confirmed by a Drungtsho): ༡-ཀ ༢-ཆ ༣-ཇ ༤-ཁ ༥-ག', null, '[{"point": "Five correct answers (1 each) - Drungtsho to confirm the key", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 5,
    540, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TS19', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'TS19';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TS19';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 1.0, 3 from me_q where key = 'TS19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'དྲི་བ་བཞི་པ།
བཀོད་རྒྱ། གཤམ་ལུ་འཁོད་ཡོད་མི་ཚུ་མཐུན་སྒྲིག་འབད་ཞིནམ་ལས། ཨང་རྟགས་དང་ཀ་རྟགས་ཚུ་ཅིག་ཁར་འགྲིགས་ཏེ་ལན་ཤོག་ནང་བྲིས། (༡x༥=༥)
༡ རྐང་གི་རྗེས་ལུ་སྐྱེ་མི
༢ ཚིལ་གྱི་རྗེས་ལུ་སྐྱེ་མི
༣ རུས་པའི་རྗེས་ལུ་སྐྱེ་མི
༤ ཤ་འི་རྗེས་ལུ་སྐྱེ་མི
༥ ཟས་ཀྱི་དྭངས་མའི་རྗེས་ལུ་སྐྱེ་མི
ཀ ཤ
ཁ ཁྲག
ག ཁུ་བ
ང རྐང་
ཅ རུས་པ
ཆ ཚིལ', 'Outline (Claude, to be confirmed by a Drungtsho): ༡-ག ༢-ཅ ༣-ང ༤-ཆ ༥-ཁ', null, '[{"point": "Five correct answers (1 each) - Drungtsho to confirm the key", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 5,
    540, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TS20', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'TS20';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TS20';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 1.0, 3 from me_q where key = 'TS20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'དྲི་བ་བཞི་པ།
བཀོད་རྒྱ། གཤམ་ལུ་འཁོད་ཡོད་མི་ཚུ་མཐུན་སྒྲིག་འབད་ཞིནམ་ལས། ཨང་རྟགས་དང་ཀ་རྟགས་ཚུ་ཅིག་ཁར་འགྲིགས་ཏེ་ལན་ཤོག་ནང་བྲིས། (༡x༥=༥)
༡ རླུང་འབྱུང་བ
༢ ནམ་མཁའ་འབྱུང་བ
༣ ཆུ་འབྱུང་བ
༤ མེ་འབྱུང་བ
༥ ས་འབྱུང་བ
ཀ ཐོགས་མེད་པ
ཁ གཤེར་བ
ག ཚ་བ
ང སྲ་བ
ཅ གཡོ་བ', 'Outline (Claude, to be confirmed by a Drungtsho): ༡-ཅ ༢-ཀ ༣-ཁ ༤-ག ༥-ང', null, '[{"point": "Five correct answers (1 each) - Drungtsho to confirm the key", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 5,
    540, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TS21', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'TS21';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TS21';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 1.0, 3 from me_q where key = 'TS21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'དྲི་བ་བཞི་པ།
བཀོད་རྒྱ། གཤམ་ལུ་འཁོད་ཡོད་མི་ཚུ་མཐུན་སྒྲིག་འབད་ཞིནམ་ལས། ཨང་རྟགས་དང་ཀ་རྟགས་ཚུ་ཅིག་ཁར་འགྲིགས་ཏེ་ལན་ཤོག་ནང་བྲིས། (༡x༥=༥)
༡ སྒྱུར་བྱེད་མཁྲིས་པ
༢ མཐོང་བྱེད་མཁྲིས་པ
༣ འབྱོར་བྱེད་བད་ཀན
༤ ཚིམ་བྱེད་བད་ཀན
༥ ཞུ་བྱེད་མཁྲིས་པ
ཀ ཚིགས
ཁ ལྕེ
ག མིག
ང ལྟོ་བ
ཅ མགོ
ཆ མཆིན་པ
ཇ པགས་པ', 'Outline (Claude, to be confirmed by a Drungtsho): ༡-ཆ ༢-ག ༣-ཀ ༤-ཅ ༥-ང', null, '[{"point": "Five correct answers (1 each) - Drungtsho to confirm the key", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 5,
    540, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TS22', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'TS22';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TS22';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 1.0, 3 from me_q where key = 'TS22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'དྲི་བ་བཞི་པ།
བཀོད་རྒྱ། གཤམ་ལུ་འཁོད་ཡོད་མི་ཚུ་མཐུན་སྒྲིག་འབད་ཞིནམ་ལས། ཨང་རྟགས་དང་ཀ་རྟགས་ཚུ་ཅིག་ཁར་འགྲིགས་ཏེ་ལན་ཤོག་ནང་བྲིས། (༡x༥=༥)
༡ ཚ་བ
༢ ལན་ཚྭ
༣ ཁ་བ
༤ མངར་བ
༥ བསྐ་བ
ཀ ས་དང་ཆུ
ཁ ཆུ་དང་རླུང་
ག ས་དང་རླུང་
ང ཆུ་དང་མེ
ཅ མེ་དང་རླུང་
ཆ ས་དང་མེ', 'Outline (Claude, to be confirmed by a Drungtsho): ༡-ཅ ༢-ང ༣-ཁ ༤-ཀ ༥-ག', null, '[{"point": "Five correct answers (1 each) - Drungtsho to confirm the key", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 5,
    540, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TS23', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'TS23';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TS23';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 1.0, 3 from me_q where key = 'TS23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'དྲི་བ་བཞི་པ།
བཀོད་རྒྱ། གཤམ་ལུ་འཁོད་ཡོད་མི་ཚུ་མཐུན་སྒྲིག་འབད་ཞིནམ་ལས། ཨང་རྟགས་དང་ཀ་རྟགས་ཚུ་ཅིག་ཁར་འགྲིགས་ཏེ་ལན་ཤོག་ནང་བྲིས། (༡x༥=༥)
༡ བསྐ་བ
༢ མངར་བ
༣ ལན་ཚྭ
༤ ཚ་བ
༥ སྐྱུར་བ
ཀ མེ་དང་རླུང་
ཁ ས་དང་རླུང་
ག ས་དང་མེ
ང ས་དང་ཆུ
ཅ ཆུ་དང་རླུང་
ཆ ཆུ་དང་མེ', 'Outline (Claude, to be confirmed by a Drungtsho): ༡-ཁ ༢-ང ༣-ཆ ༤-ཀ ༥-ག', null, '[{"point": "Five correct answers (1 each) - Drungtsho to confirm the key", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 5,
    540, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TS24', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'TS24';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TS24';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 1.0, 3 from me_q where key = 'TS24';
commit;

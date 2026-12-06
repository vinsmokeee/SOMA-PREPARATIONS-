-- ME Paper II (Technical, Traditional Medicine): new questions, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'general-subject-knowledge'), 'traditional-medicine-general-subject-knowledge', 'Traditional Medicine: general subject knowledge' on conflict (subject_id, slug) do nothing;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྒྱུད་བཞི་ནང་ རྩ་རྒྱུད་ལུ་ལེའུ་ག་ཚད་ཡོད་ག།', null, 'The Root Tantra has 6 chapters. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༢༧', false, 1), ('B', '༦', true, 2), ('C', '༣༡', false, 3), ('D', '༩༢', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྒྱུད་བཞི་ནང་ བཤད་རྒྱུད་ལུ་ལེའུ་ག་ཚད་ཡོད་ག།', null, 'The Explanatory Tantra has 31 chapters. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༢༧', false, 1), ('B', '༦', false, 2), ('C', '༩༢', false, 3), ('D', '༣༡', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྒྱུད་བཞི་ནང་ མན་ངག་རྒྱུད་ལུ་ལེའུ་ག་ཚད་ཡོད་ག།', null, 'The Oral Instruction Tantra has 92 chapters. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༩༢', true, 1), ('B', '༢༧', false, 2), ('C', '༣༡', false, 3), ('D', '༦', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྒྱུད་བཞི་ནང་ ཕྱི་མ་རྒྱུད་ལུ་ལེའུ་ག་ཚད་ཡོད་ག།', null, 'The Subsequent Tantra has 27 chapters (156 - 6 - 31 - 92). (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༦', false, 1), ('B', '༣༡', false, 2), ('C', '༢༧', true, 3), ('D', '༩༢', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྒྱུད་བཞི་ཧྲིལ་པོའི་ལེའུ་གྱངས་བསྡོམས་ག་ཚད་ཨིན་ན།', null, 'The whole Gyud-zhi has 156 chapters. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༡༦༠', false, 1), ('B', '༡༢༠', false, 2), ('C', '༡༣༥', false, 3), ('D', '༡༥༦', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྒྱུད་བཞི་ལས་ གཉིས་པ་ཨིན་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Order of the Four Tantras: Root, Explanatory, Oral Instruction, Subsequent. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རྩ་རྒྱུད།', false, 1), ('B', 'ཕྱི་མ་རྒྱུད།', false, 2), ('C', 'བཤད་རྒྱུད།', true, 3), ('D', 'མན་ངག་རྒྱུད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྒྱུད་བཞི་ལས་ གསུམ་པ་ཨིན་མི་འདི་ག་འདི་ཨིན་ན།', null, 'The third tantra is the Oral Instruction Tantra. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མན་ངག་རྒྱུད།', true, 1), ('B', 'བཤད་རྒྱུད།', false, 2), ('C', 'ཕྱི་མ་རྒྱུད།', false, 3), ('D', 'རྩ་རྒྱུད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྩ་རྒྱུད་ནང་ སྨན་པའི་ཤིང་དཔེར་བཟུམ་ལུ་ རྩ་བ་ག་ཚད་ཡོད་ག།', null, 'The tree metaphor has 3 roots, 9 stems (trunks), 47 branches and 224 leaves. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༢༢༤', false, 1), ('B', '༩', false, 2), ('C', '༤༧', false, 3), ('D', '༣', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྩ་རྒྱུད་ནང་ སྨན་པའི་ཤིང་དཔེར་བཟུམ་ལུ་ ཤིང་སྡོང་ག་ཚད་ཡོད་ག།', null, 'The tree has 9 stems (trunks). (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM9', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༣', false, 1), ('B', '༤༧', false, 2), ('C', '༩', true, 3), ('D', '༢༢༤', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྩ་རྒྱུད་ནང་ སྨན་པའི་ཤིང་དཔེར་བཟུམ་ལུ་ ལག་པ་ག་ཚད་ཡོད་ག།', null, 'The tree has 47 branches. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM10', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༤༧', true, 1), ('B', '༢༢༤', false, 2), ('C', '༣', false, 3), ('D', '༩', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྩ་རྒྱུད་ནང་ སྨན་པའི་ཤིང་དཔེར་བཟུམ་ལུ་ འདབ་མ་ག་ཚད་ཡོད་ག།', null, 'The tree has 224 leaves. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM11', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༩', false, 1), ('B', '༣', false, 2), ('C', '༢༢༤', true, 3), ('D', '༤༧', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རླུང་གི་ཁྱད་ཆོས་འདི་ག་འདི་ཨིན་ན།', null, 'Rlung is rough, light, cold, subtle, hard and mobile. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM12', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཚ་བ།', false, 1), ('B', 'གཤེར་བ།', false, 2), ('C', 'རྩུབ་པ།', true, 3), ('D', 'ལྕི་བ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མཁྲིས་པའི་ཁྱད་ཆོས་འདི་ག་འདི་ཨིན་ན།', null, 'Mkhris-pa is hot (also sharp, oily, light, fetid, fluid). (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM13', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ལྕི་བ།', false, 1), ('B', 'རྩུབ་པ།', false, 2), ('C', 'གྲང་བ།', false, 3), ('D', 'ཚ་བ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བད་ཀན་གྱི་ཁྱད་ཆོས་འདི་ག་འདི་ཨིན་ན།', null, 'Bad-kan is cool/cold, heavy, oily, blunt, smooth, firm and sticky. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM14', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རྣོན་པ།', false, 1), ('B', 'ཡང་བ།', false, 2), ('C', 'གྲང་བ།', true, 3), ('D', 'ཚ་བ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཉེས་པ་གསུམ་ནང་ཚུད་མི་འདི་ག་འདི་ཨིན་ན།', null, 'The three nyes-pa (humours) are rlung, mkhris-pa and bad-kan; blood, flesh and bone are body constituents. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM15', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རུས་པ།', false, 1), ('B', 'ཁྲག།', false, 2), ('C', 'ཤ།', false, 3), ('D', 'རླུང།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཉེས་པ་གསུམ་ལས་ མཆིན་པ་ལུ་གནས་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Mkhris-pa has its main seat in the middle of the body (liver and gall-bladder region). (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM16', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'བད་ཀན།', false, 1), ('B', 'རླུང།', false, 2), ('C', 'མཁྲིས་པ།', true, 3), ('D', 'ཁྲག།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཆགས་སྡང་གཏི་མུག་གསུམ་ལས་ ཆགས་པའི་ཉོན་མོངས་ཀྱིས་ ཉེས་པ་ག་འདི་འཁྲུངས་ག།', null, 'Attachment (desire) gives rise to rlung disorders. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM17', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མཁྲིས་པ།', false, 1), ('B', 'རླུང།', true, 2), ('C', 'བད་ཀན།', false, 3), ('D', 'ཁྲག།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཆགས་སྡང་གཏི་མུག་གསུམ་ལས་ ཞེ་སྡང་གིས་ ཉེས་པ་ག་འདི་འཁྲུངས་ག།', null, 'Anger (aversion) gives rise to mkhris-pa disorders. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM18', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'བད་ཀན།', false, 1), ('B', 'རླུང།', false, 2), ('C', 'ཁྲག།', false, 3), ('D', 'མཁྲིས་པ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཆགས་སྡང་གཏི་མུག་གསུམ་ལས་ གཏི་མུག་གིས་ ཉེས་པ་ག་འདི་འཁྲུངས་ག།', null, 'Ignorance (confusion) gives rise to bad-kan disorders. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM19', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མཁྲིས་པ།', false, 1), ('B', 'རླུང།', false, 2), ('C', 'བད་ཀན།', true, 3), ('D', 'ཁྲག།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྨན་དཔྱད་ནང་ འབྱུང་བ་ལྔ་ལས་ མི་ཚུད་མི་འདི་ག་འདི་ཨིན་ན།', null, 'The five elements are earth, water, fire, wind and space (not wood). (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM20', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཆུ།', false, 1), ('B', 'ཤིང།', true, 2), ('C', 'ས།', false, 3), ('D', 'མེ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ས་འབྱུང་བའི་ཁྱད་ཆོས་འདི་ག་འདི་ཨིན་ན།', null, 'Earth: solid and heavy; it forms the body''s hard parts. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM21', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གཡོ་བ།', false, 1), ('B', 'གཤེར་བ།', false, 2), ('C', 'སྲ་བ།', true, 3), ('D', 'ཚ་བ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཆུ་འབྱུང་བའི་ཁྱད་ཆོས་འདི་ག་འདི་ཨིན་ན།', null, 'Water: moist and fluid. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM22', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྲ་བ།', false, 1), ('B', 'ཚ་བ།', false, 2), ('C', 'གཤེར་བ།', true, 3), ('D', 'གཡོ་བ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མེ་འབྱུང་བའི་ཁྱད་ཆོས་འདི་ག་འདི་ཨིན་ན།', null, 'Fire: hot. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM23', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཚ་བ།', true, 1), ('B', 'གཤེར་བ།', false, 2), ('C', 'སྲ་བ།', false, 3), ('D', 'གཡོ་བ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རླུང་འབྱུང་བའི་ཁྱད་ཆོས་འདི་ག་འདི་ཨིན་ན།', null, 'Wind: light and mobile. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM24', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྲ་བ།', false, 1), ('B', 'གཡོ་བ།', true, 2), ('C', 'ཚ་བ།', false, 3), ('D', 'གཤེར་བ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ར་བ་དྲུག་ལས་ མངར་བ་འདི་ འབྱུང་བ་ག་འདི་གཉིས་ལས་འཁྲུངས་ག།', null, 'Sweet arises from earth and water. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM25', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ས་དང་མེ།', false, 1), ('B', 'ཆུ་དང་མེ།', false, 2), ('C', 'ས་དང་ཆུ།', true, 3), ('D', 'མེ་དང་རླུང།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རོ་དྲུག་ལས་ སྐྱུར་བ་འདི་ འབྱུང་བ་ག་འདི་གཉིས་ལས་འཁྲུངས་ག།', null, 'Sour arises from earth and fire. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM26', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ས་དང་ཆུ།', false, 1), ('B', 'ས་དང་མེ།', true, 2), ('C', 'ཆུ་དང་མེ།', false, 3), ('D', 'མེ་དང་རླུང།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རོ་དྲུག་ལས་ ལན་ཚྭ་འདི་ འབྱུང་བ་ག་འདི་གཉིས་ལས་འཁྲུངས་ག།', null, 'Salty arises from water and fire. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM27', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མེ་དང་རླུང།', false, 1), ('B', 'ཆུ་དང་མེ།', true, 2), ('C', 'ས་དང་མེ།', false, 3), ('D', 'ས་དང་ཆུ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རོ་དྲུག་ལས་ ཁ་བ་འདི་ འབྱུང་བ་ག་འདི་གཉིས་ལས་འཁྲུངས་ག།', null, 'Bitter arises from water and wind. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM28', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ས་དང་ཆུ།', false, 1), ('B', 'ས་དང་མེ།', false, 2), ('C', 'ཆུ་དང་རླུང།', true, 3), ('D', 'ཆུ་དང་མེ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རོ་དྲུག་ལས་ ཚ་བ་འདི་ འབྱུང་བ་ག་འདི་གཉིས་ལས་འཁྲུངས་ག།', null, 'Pungent (hot taste) arises from fire and wind. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM29', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཆུ་དང་མེ།', false, 1), ('B', 'མེ་དང་རླུང།', true, 2), ('C', 'ས་དང་མེ།', false, 3), ('D', 'ས་དང་ཆུ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རོ་དྲུག་ལས་ བསྐ་བ་འདི་ འབྱུང་བ་ག་འདི་གཉིས་ལས་འཁྲུངས་ག།', null, 'Astringent arises from earth and wind. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM30', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ས་དང་རླུང།', true, 1), ('B', 'ས་དང་ཆུ།', false, 2), ('C', 'ཆུ་དང་མེ།', false, 3), ('D', 'མེ་དང་རླུང།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རླུང་ནད་ཞི་བར་བྱེད་པའི་རོ་འདི་ག་འདི་ཨིན་ན།', null, 'Sweet, sour and salty tastes pacify rlung. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM31', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཚ་བ། ཁ་བ། བསྐ་བ།', false, 1), ('B', 'སྐྱུར་བ། ཚ་བ། ཁ་བ།', false, 2), ('C', 'མངར་བ། ཁ་བ། བསྐ་བ།', false, 3), ('D', 'མངར་བ། སྐྱུར་བ། ལན་ཚྭ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM31';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མཁྲིས་པའི་ནད་ཞི་བར་བྱེད་པའི་རོ་འདི་ག་འདི་ཨིན་ན།', null, 'Sweet, bitter and astringent tastes pacify mkhris-pa. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM32', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཚ་བ། སྐྱུར་བ། ལན་ཚྭ།', false, 1), ('B', 'མངར་བ། ཁ་བ། བསྐ་བ།', true, 2), ('C', 'སྐྱུར་བ། ཚ་བ། ཁ་བ།', false, 3), ('D', 'མངར་བ། སྐྱུར་བ། ལན་ཚྭ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM32';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བད་ཀན་གྱི་ནད་ཞི་བར་བྱེད་པའི་རོ་འདི་ག་འདི་ཨིན་ན།', null, 'Pungent, bitter and astringent tastes pacify bad-kan. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM33', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མངར་བ། སྐྱུར་བ། ཁ་བ།', false, 1), ('B', 'ཚ་བ། ཁ་བ། བསྐ་བ།', true, 2), ('C', 'མངར་བ། སྐྱུར་བ། ལན་ཚྭ།', false, 3), ('D', 'མངར་བ། ཁ་བ། བསྐ་བ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM33';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལུས་ཟུངས་བདུན་ལས་ ཟས་ཀྱི་དྭངས་མའི་རྗེས་ལུ་སྐྱེ་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Order: chyle, blood, flesh, fat, bone, marrow, regenerative fluid. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM34', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཁྲག།', true, 1), ('B', 'ཚིལ།', false, 2), ('C', 'རུས་པ།', false, 3), ('D', 'ཤ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM34';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལུས་ཟུངས་བདུན་ལས་ ཁྲག་གི་རྗེས་ལུ་སྐྱེ་མི་འདི་ག་འདི་ཨིན་ན།', null, 'After blood comes flesh. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM35', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཤ།', true, 1), ('B', 'ཚིལ།', false, 2), ('C', 'རུས་པ།', false, 3), ('D', 'རྐང།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM35';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལུས་ཟུངས་བདུན་ལས་ ཤ་འི་རྗེས་ལུ་སྐྱེ་མི་འདི་ག་འདི་ཨིན་ན།', null, 'After flesh comes fat. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM36', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རུས་པ།', false, 1), ('B', 'ཚིལ།', true, 2), ('C', 'རྐང།', false, 3), ('D', 'ཁྲག།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM36';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལུས་ཟུངས་བདུན་ལས་ ཚིལ་གྱི་རྗེས་ལུ་སྐྱེ་མི་འདི་ག་འདི་ཨིན་ན།', null, 'After fat comes bone. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM37', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རྐང།', false, 1), ('B', 'ཤ།', false, 2), ('C', 'ཁྲག།', false, 3), ('D', 'རུས་པ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM37';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལུས་ཟུངས་བདུན་ལས་ རུས་པའི་རྗེས་ལུ་སྐྱེ་མི་འདི་ག་འདི་ཨིན་ན།', null, 'After bone comes marrow. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM38', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རྐང།', true, 1), ('B', 'ཚིལ།', false, 2), ('C', 'ཤ།', false, 3), ('D', 'ཁུ་བ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM38';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལུས་ཟུངས་བདུན་ལས་ མཐའ་མ་ཨིན་མི་འདི་ག་འདི་ཨིན་ན།', null, 'The seventh constituent is the regenerative fluid (khu-ba). (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM39', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཁྲག།', false, 1), ('B', 'རྐང།', false, 2), ('C', 'རུས་པ།', false, 3), ('D', 'ཁུ་བ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM39';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'དྲི་མ་གསུམ་ནང་ མི་ཚུད་མི་འདི་ག་འདི་ཨིན་ན།', null, 'The three excretions are faeces, urine and sweat. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM40', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཁྲག།', true, 1), ('B', 'བཤང་བ།', false, 2), ('C', 'གཅིན།', false, 3), ('D', 'རྔུལ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM40';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལུས་ཀྱི་རུས་པ་ག་ཚད་ཡོད་པའི་ཚུལ་དུ་ སྨན་དཔྱད་ནང་བཤད་དེ་ཡོད་ག།', null, 'The Gyud-zhi counts 360 bones (including teeth and nails in the traditional count). (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM41', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༡༢༠', false, 1), ('B', '༢༠༦', false, 2), ('C', '༣༦༠', true, 3), ('D', '༤༢༠', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM41';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རླུང་ལྔ་ནང་ ཟས་འཇུ་བ་ལུ་མེ་དང་མཉམ་དུ་ཕན་མི་རླུང་འདི་ག་འདི་ཨིན་ན།', null, 'Fire-accompanying wind (me-mnyam) aids digestion. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM42', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གྱེན་རྒྱུ།', false, 1), ('B', 'མེ་མཉམ།', true, 2), ('C', 'སྲོག་འཛིན།', false, 3), ('D', 'ཁྱབ་བྱེད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM42';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རླུང་ལྔ་ནང་ བཤང་གཅིན་དང་ཁུ་བ་ལ་སོགས་པ་ཕར་སེལ་བའི་རླུང་འདི་ག་འདི་ཨིན་ན།', null, 'Downward-clearing wind (thur-sel) expels faeces, urine, semen and menses. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM43', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཐུར་སེལ།', true, 1), ('B', 'མེ་མཉམ།', false, 2), ('C', 'གྱེན་རྒྱུ།', false, 3), ('D', 'སྲོག་འཛིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM43';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རླུང་ལྔ་ནང་ ལུས་ཧྲིལ་པོ་ལུ་ཁྱབ་པའི་རླུང་འདི་ག་འདི་ཨིན་ན།', null, 'Pervading wind (khyab-byed) moves through the whole body, controlling movement. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM44', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྲོག་འཛིན།', false, 1), ('B', 'ཐུར་སེལ།', false, 2), ('C', 'ཁྱབ་བྱེད།', true, 3), ('D', 'མེ་མཉམ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM44';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རླུང་ལྔ་ནང་ མགོ་བོ་ལུ་གནས་ཏེ་ ཟས་འཛིན་པ་དང་ཕྱི་རླུང་འབྱུང་བ་ལ་སོགས་པ་ལུ་ཕན་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Life-sustaining wind (srog-''dzin) has its seat in the head/upper chest and governs swallowing, breathing and clear senses. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM45', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གྱེན་རྒྱུ།', false, 1), ('B', 'ཁྱབ་བྱེད།', false, 2), ('C', 'ཐུར་སེལ།', false, 3), ('D', 'སྲོག་འཛིན།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM45';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མཁྲིས་པ་ལྔ་ནང་ ཟས་འཇུ་བ་ལུ་ཕན་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Digestive mkhris-pa (zhu-byed) digests food in the stomach region. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM46', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མཐོང་བྱེད།', false, 1), ('B', 'ཞུ་བྱེད།', true, 2), ('C', 'མདོག་གསལ།', false, 3), ('D', 'སྒྲུབ་བྱེད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM46';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མཁྲིས་པ་ལྔ་ནང་ མིག་གི་མཐོང་བ་ལུ་ཕན་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Sight-giving mkhris-pa (mthong-byed) is in the eyes. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM47', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མདོག་གསལ།', false, 1), ('B', 'ཞུ་བྱེད།', false, 2), ('C', 'སྒྲུབ་བྱེད།', false, 3), ('D', 'མཐོང་བྱེད།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM47';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མཁྲིས་པ་ལྔ་ནང་ པགས་པའི་མདོག་གསལ་བ་ལུ་ཕན་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Complexion-clearing mkhris-pa (mdog-gsal) is in the skin. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM48', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཞུ་བྱེད།', false, 1), ('B', 'སྒྲུབ་བྱེད།', false, 2), ('C', 'མཐོང་བྱེད།', false, 3), ('D', 'མདོག་གསལ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM48';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བད་ཀན་ལྔ་ནང་ ལྕེ་ལུ་གནས་ཏེ་ རོ་མྱོང་བ་ལུ་ཕན་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Tasting bad-kan (myong-byed) is on the tongue. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM49', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མྱོང་བྱེད།', true, 1), ('B', 'འབྱོར་བྱེད།', false, 2), ('C', 'རྟེན་བྱེད།', false, 3), ('D', 'སྨིན་བྱེད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM49';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བད་ཀན་ལྔ་ནང་ ཚིགས་ལུ་གནས་ཏེ་ ཚིགས་ཀྱི་འགུལ་སྐྱོད་ལུ་ཕན་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Connecting bad-kan (''byor-byed) lubricates the joints. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM50', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'འབྱོར་བྱེད།', true, 1), ('B', 'སྨིན་བྱེད།', false, 2), ('C', 'མྱོང་བྱེད།', false, 3), ('D', 'རྟེན་བྱེད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM50';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ནད་དཔྱད་ཀྱི་ཐབས་གསུམ་ལུ་ བལྟ་བ། རེག་པ། དྲི་བ་ཟེར་མི་འདི་ག་ཚད་ཨིན་ན།', null, 'Diagnosis uses three methods: looking (tongue, urine), touching (pulse) and questioning. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM51', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༥', false, 1), ('B', '༢', false, 2), ('C', '༣', true, 3), ('D', '༤', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM51';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ནད་དཔྱད་ནང་ རྩ་བརྟག་པའི་སྐབས་ ཕྱག་ཟུར་མཛུབ་མོ་ག་ཚད་བཀལ་ག།', null, 'The physician places three fingers on the radial pulse. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM52', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༢', false, 1), ('B', '༤', false, 2), ('C', '༥', false, 3), ('D', '༣', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM52';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཆུ་གཅིན་གྱི་མདོག་དམར་སེར་ཅན་དང་ དྲི་ཞིམ་པོ་ཆེ་བ། རླངས་པ་མང་པོ་ཡོད་པའི་ནད་འདི་ག་འདི་གི་རྟགས་ཨིན་ན།', null, 'Mkhris-pa urine is reddish-yellow, strong-smelling and steams a lot. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM53', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མཁྲིས་པའི་ནད།', true, 1), ('B', 'རླུང་གི་ནད།', false, 2), ('C', 'བད་ཀན་གྱི་ནད།', false, 3), ('D', 'ནད་མེད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM53';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཆུ་གཅིན་དཀར་པོ་དང་ དྲི་དང་རླངས་པ་ཉུང་བ་ཡོད་པའི་ནད་འདི་ག་འདི་གི་རྟགས་ཨིན་ན།', null, 'Bad-kan urine is whitish with little smell and little steam. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM54', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ནད་མེད།', false, 1), ('B', 'བད་ཀན་གྱི་ནད།', true, 2), ('C', 'མཁྲིས་པའི་ནད།', false, 3), ('D', 'རླུང་གི་ནད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM54';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཆུ་གཅིན་ཆུ་འདྲ་དང་ སྔོ་མདོག་ཅན་ ཁུ་ཡུག་མང་མི་འདི་ ཉེས་པ་ག་འདི་གི་རྟགས་ཨིན་ན།', null, 'Rlung urine is watery, bluish and bubbly. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM55', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རླུང།', true, 1), ('B', 'ཁྲག།', false, 2), ('C', 'བད་ཀན།', false, 3), ('D', 'མཁྲིས་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM55';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལྕེ་ལུ་སེར་པོ་གཡོགས་ཏེ་ཡོད་པ་འདི་ ཉེས་པ་ག་འདི་གི་རྟགས་ཨིན་ན།', null, 'A yellow-coated tongue points to mkhris-pa. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM56', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'བད་ཀན།', false, 1), ('B', 'ཁྲག།', false, 2), ('C', 'རླུང།', false, 3), ('D', 'མཁྲིས་པ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM56';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལྕེ་དམར་ཞིང་སྐམ་པ་དང་རྩུབ་པ་འདི་ ཉེས་པ་ག་འདི་གི་རྟགས་ཨིན་ན།', null, 'A red, dry, rough tongue points to rlung. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM57', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རླུང།', true, 1), ('B', 'བད་ཀན།', false, 2), ('C', 'ཁྲག།', false, 3), ('D', 'མཁྲིས་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM57';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལྕེ་དཀར་པོ་དང་གཤེར་བ་ཡོད་པ་འདི་ ཉེས་པ་ག་འདི་གི་རྟགས་ཨིན་ན།', null, 'A white, moist, sticky tongue points to bad-kan. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM58', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མཁྲིས་པ།', false, 1), ('B', 'བད་ཀན།', true, 2), ('C', 'རླུང།', false, 3), ('D', 'ཁྲག།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM58';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ནད་ཀྱི་རྩ་བའི་རྒྱུ་ཅི་ཨིན་ན།', null, 'The root cause of illness is ignorance (ma-rig-pa). (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM59', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཡིད་ཆེས།', false, 1), ('B', 'ཟས་བཟང་པོ།', false, 2), ('C', 'སྤྱོད་ལམ་ལེགས་པ།', false, 3), ('D', 'མ་རིག་པ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM59';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མཁྲིས་པའི་ནད་ཀྱི་རྒྱུ་འདི་ག་འདི་ཨིན་ན།', null, 'Anger, hot/spicy food and alcohol aggravate mkhris-pa. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM60', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཟས་ཡང་རྩུབ་པ་དང་ གཉིད་ཉུང་བ།', false, 1), ('B', 'ཁྲོ་བ་མང་བ་དང་ ཚ་བའི་ཟས་དང་ཆང་མང་པོ་འཐུང་བ།', true, 2), ('C', 'ཉལ་མང་བ་དང་ གྲང་བའི་ཟས་མང་པོ་ཟ་བ།', false, 3), ('D', 'འགྲོ་འགུལ་ལེགས་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM60';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བད་ཀན་གྱི་ནད་ཀྱི་རྒྱུ་འདི་ག་འདི་ཨིན་ན།', null, 'Too much sleep, heavy and cold food and lack of exercise aggravate bad-kan. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM61', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཉལ་མང་བ་དང་ ལྕི་བ་དང་གྲང་བའི་ཟས་མང་པོ་ཟ་བ།', true, 1), ('B', 'འགྲོ་འགུལ་མང་བ།', false, 2), ('C', 'ཟས་ཡང་རྩུབ་པ་དང་ གཉིད་ཉུང་བ།', false, 3), ('D', 'ཁྲོ་བ་མང་བ་དང་ ཆང་མང་པོ་འཐུང་བ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM61';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རླུང་གི་ནད་ཀྱི་རྒྱུ་འདི་ག་འདི་ཨིན་ན།', null, 'Light/rough food, lack of sleep and worry aggravate rlung. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM62', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཁྲོ་བ་མང་བ་དང་ ཆང་མང་པོ་འཐུང་བ།', false, 1), ('B', 'སྣུམ་པའི་ཟས་ལེགས་པོ་ཟ་བ།', false, 2), ('C', 'ཉལ་མང་བ་དང་ ལྕི་བའི་ཟས་མང་པོ་ཟ་བ།', false, 3), ('D', 'ཟས་ཡང་རྩུབ་པ་དང་ གཉིད་ཉུང་བ་དང་ སེམས་ཁྲལ་མང་བ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM62';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མངལ་ནང་ཕྲུ་གུ་གནས་པའི་བདུན་ཕྲག་ག་ཚད་ཨིན་ན་ཟེར་ གཡུ་ཐོག་རྒྱུད་བཞི་ནང་བཤད་ག།', null, 'The Gyud-zhi describes 38 weeks of gestation. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM63', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༢༨', false, 1), ('B', '༣༨', true, 2), ('C', '༤༨', false, 3), ('D', '༣༠', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM63';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྨན་གྱི་རྒྱལ་པོ་ཟེར་མི་འདི་ག་འདི་ཨིན་ན།', null, 'A-ru-ra (chebulic myrobalan) is called the king of medicines. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM64', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཀ་ཀོ་ལ།', false, 1), ('B', 'སྐྱུ་རུ་ར།', false, 2), ('C', 'ཨ་རུ་ར།', true, 3), ('D', 'བ་རུ་ར།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM64';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འབྲས་བུ་གསུམ་ལུ་ ཨ་རུ་ར་དང་ བ་རུ་ར་དང་ འདི་ག་འདི་ཨིན་ན།', null, 'The three fruits are a-ru-ra, ba-ru-ra and skyu-ru-ra. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM65', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གུར་གུམ།', false, 1), ('B', 'འབྲས་རྒྱ།', false, 2), ('C', 'སྐྱུ་རུ་ར།', true, 3), ('D', 'ཀ་ཀོ་ལ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM65';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྨན་གྱི་སངས་རྒྱས་ཟེར་མི་འདི་ག་འདི་ཨིན་ན།', null, 'The Medicine Buddha (Sangye Menla) is the Buddha of healing. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM66', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཤཱཀྱ་ཐུབ་པ།', false, 1), ('B', 'སངས་རྒྱས་སྨན་བླ།', true, 2), ('C', 'བྱམས་པ།', false, 3), ('D', 'འོད་དཔག་མེད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM66';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འབྲུག་ནང་ སྲོལ་རྒྱུན་སྨན་དཔྱད་བྱེད་མི་སྨན་པ་ལུ་ མིང་ག་འདི་ཟེར་ག།', null, 'A traditional-medicine physician in Bhutan is called a Drungtsho. (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM67', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'དྲུང་འཚོ།', true, 1), ('B', 'དྲུང་ཡིག', false, 2), ('C', 'ཚོགས་དཔོན།', false, 3), ('D', 'སློབ་དཔོན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM67';
commit;

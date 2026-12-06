-- ME Paper II (Technical, Traditional Medicine): new questions, batch 3: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'general-subject-knowledge'), 'traditional-medicine-general-subject-knowledge', 'Traditional Medicine: general subject knowledge' on conflict (subject_id, slug) do nothing;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'ཉེས་པ་གསུམ་གྱི་མིང་དང་ རེ་རེའི་ཁྱད་ཆོས་གཙོ་བོ་ཚུ་བྲིས། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): ཉེས་པ་གསུམ་ནི་ རླུང་། མཁྲིས་པ། བད་ཀན་ཨིན། རླུང་ནི་ རྩུབ་པ། ཡང་བ། གྲང་བ། ཕྲ་བ། སྲ་བ། གཡོ་བ། མཁྲིས་པ་ནི་ སྣུམ་པ། རྣོན་པ། ཚ་བ། ཡང་བ། དྲི་ང་བ། འཛག་པ། བད་ཀན་ནི་ སྣུམ་པ། བསིལ་བ། ལྕི་བ། ལྕུགས་པ། འཇམ་པ། བརྟན་པ། སྦྱིན་པ།', null, '[{"point": "Answer marked by a Drungtsho against the Gyud-zhi / textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'ཉོན་མོངས་གསུམ་ (ཆགས་སྡང་གཏི་མུག) དང་ ཉེས་པ་གསུམ་གྱི་འབྲེལ་བ་བྲིས། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): ཆགས་པ་ལས་ རླུང་གི་ནད། ཞེ་སྡང་ལས་ མཁྲིས་པའི་ནད། གཏི་མུག་ལས་ བད་ཀན་གྱི་ནད་འཁྲུངས། ནད་ཀྱི་རྩ་བ་ མ་རིག་པ་ཨིན།', null, '[{"point": "Answer marked by a Drungtsho against the Gyud-zhi / textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'རོ་དྲུག་གི་མིང་དང་ རེ་རེ་འཁྲུངས་མི་འབྱུང་བ་གཉིས་རེ་བྲིས། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): མངར་བ་ - ས་ཆུ། སྐྱུར་བ་ - ས་མེ། ལན་ཚྭ་ - ཆུ་མེ། ཁ་བ་ - ཆུ་རླུང་། ཚ་བ་ - མེ་རླུང་། བསྐ་བ་ - ས་རླུང་།', null, '[{"point": "Answer marked by a Drungtsho against the Gyud-zhi / textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'རོ་དྲུག་གིས་ ཉེས་པ་གསུམ་ཞི་བར་བྱེད་ཚུལ་བྲིས། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): རླུང་ - མངར་བ། སྐྱུར་བ། ལན་ཚྭ། མཁྲིས་པ་ - མངར་བ། ཁ་བ། བསྐ་བ། བད་ཀན་ - ཚ་བ། ཁ་བ། བསྐ་བ།', null, '[{"point": "Answer marked by a Drungtsho against the Gyud-zhi / textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD4', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'འབྱུང་བ་ལྔའི་མིང་དང་ རེ་རེའི་ཁྱད་ཆོས་བྲིས། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): ས་ - སྲ་བ། ཆུ་ - གཤེར་བ། མེ་ - ཚ་བ། རླུང་ - གཡོ་བ། ནམ་མཁའ་ - ཐོགས་མེད་པ།', null, '[{"point": "Answer marked by a Drungtsho against the Gyud-zhi / textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD5', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'ལུས་ཟུངས་བདུན་གྱི་མིང་ རིམ་པ་ཐོག་ལས་བྲིས། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): ཟས་ཀྱི་དྭངས་མ། ཁྲག ཤ ཚིལ རུས་པ རྐང་ ཁུ་བ། གཅིག་གི་རྗེས་ལུ་གཅིག་སྐྱེ།', null, '[{"point": "Answer marked by a Drungtsho against the Gyud-zhi / textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD6', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'དྲི་མ་གསུམ་གྱི་མིང་དང་ དེ་ཚུ་འབྱུང་ཚུལ་མདོར་བསྡུས་བྲིས། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): བཤང་བ། གཅིན། རྔུལ་གསུམ་ཨིན། ཟས་འཇུ་བའི་སྐབས་ ཟས་ཀྱི་དྭངས་མ་ལས་ལུས་ཟུངས་བདུན་འགྲུབ་ཞིནམ་ལས་ ལྷག་མ་ཚུ་ དྲི་མ་སྦེ་ཕྱིར་སྡུད།', null, '[{"point": "Answer marked by a Drungtsho against the Gyud-zhi / textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD7', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'རླུང་ལྔའི་མིང་དང་ གཙོ་བོ་ལས་ཀ་མདོར་བསྡུས་བྲིས། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): སྲོག་འཛིན་ - ཟས་འཛིན། དབུགས། ཡིད་གསལ། གྱེན་རྒྱུ་ - སྐད་སྒྲ། སྟོབས། དྲན་པ། ཁྱབ་བྱེད་ - ལུས་འགུལ། མེ་མཉམ་ - ཟས་འཇུ་བ། ཐུར་སེལ་ - བཤང་གཅིན་ཁུ་བ་ཕྱིར་སེལ།', null, '[{"point": "Answer marked by a Drungtsho against the Gyud-zhi / textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD8', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'མཁྲིས་པ་ལྔའི་མིང་དང་ གནས་ས་བྲིས། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): ཞུ་བྱེད་ - ལྟོ་བ། སྒྱུར་བྱེད་ - མཆིན་པ། སྒྲུབ་བྱེད་ - སྙིང་། མཐོང་བྱེད་ - མིག། མདོག་གསལ་ - པགས་པ།', null, '[{"point": "Answer marked by a Drungtsho against the Gyud-zhi / textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD9', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'བད་ཀན་ལྔའི་མིང་དང་ གནས་ས་བྲིས། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): རྟེན་བྱེད་ - སྙིང་ཁ། སྨིན་བྱེད་ - ཕོ་བ། མྱོང་བྱེད་ - ལྕེ། ཚིམ་བྱེད་ - མགོ། འབྱོར་བྱེད་ - ཚིགས།', null, '[{"point": "Answer marked by a Drungtsho against the Gyud-zhi / textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD10', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'རྒྱུད་བཞིའི་མིང་དང་ རེ་རེ་ནང་ལེའུ་ག་ཚད་ཡོད་ག་བྲིས། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): རྩ་རྒྱུད་ ༦། བཤད་རྒྱུད་ ༣༡། མན་ངག་རྒྱུད་ ༩༢། ཕྱི་མ་རྒྱུད་ ༢༧། བསྡོམས་ ༡༥༦།', null, '[{"point": "Answer marked by a Drungtsho against the Gyud-zhi / textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD11', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD11';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD11';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'རྩ་རྒྱུད་ནང་ སྨན་པའི་ཤིང་དཔེར་བཟུམ་གྱི་ཆ་ཚང་བྲིས། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): རྩ་བ་ ༣། ཤིང་སྡོང་ ༩། ལག་པ་ ༤༧། འདབ་མ་ ༢༢༤།', null, '[{"point": "Answer marked by a Drungtsho against the Gyud-zhi / textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD12', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD12';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD12';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'ནད་དཔྱད་ཀྱི་ཐབས་གསུམ་བཀོད་ཞིནམ་ལས་ རེ་རེའི་དོན་བྲིས། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): བལྟ་བ་ (ལྕེ་དང་ཆུ་གཅིན་ལ་སོགས་པ་བལྟ་བ)། རེག་པ་ (རྩ་བརྟག་པ)། དྲི་བ་ (ནད་པའི་ནད་རྟགས་དང་རྒྱུ་འདྲི་བ)།', null, '[{"point": "Answer marked by a Drungtsho against the Gyud-zhi / textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD13', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD13';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD13';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'ཆུ་གཅིན་གྱི་མདོག་དང་རླངས་པ་ལས་ ཉེས་པ་གསུམ་ཁྱད་པར་འབྱེད་ཚུལ་བྲིས། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): རླུང་ - ཆུ་འདྲ་དང་སྔོ་བ་ ཁུ་ཡུག་མང་། མཁྲིས་པ་ - དམར་སེར། དྲི་ང་ཆེ། རླངས་པ་མང་། བད་ཀན་ - དཀར་པོ། དྲི་དང་རླངས་པ་ཉུང་།', null, '[{"point": "Answer marked by a Drungtsho against the Gyud-zhi / textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD14', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD14';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD14';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'ལྕེ་བལྟས་ཏེ་ ཉེས་པ་གསུམ་ཁྱད་པར་འབྱེད་ཚུལ་བྲིས། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): རླུང་ - ལྕེ་དམར་སྐམ་རྩུབ། མཁྲིས་པ་ - སེར་པོའི་གཡོགས་ཡོད། བད་ཀན་ - དཀར་པོ་གཤེར་བ་ཡོད།', null, '[{"point": "Answer marked by a Drungtsho against the Gyud-zhi / textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD15', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD15';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD15';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'ནད་བཅོས་ཀྱི་ཐབས་བཞི་ (ཟས། སྤྱོད་ལམ། སྨན། ཕྱི་ཐབས་) གྱི་རིམ་པ་བྲིས། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): ཐོག་མར་ཟས་དང་སྤྱོད་ལམ་བཟོ་སྦྱོར། དེ་ལས་མ་འགྲིག་པ་ཅིན་ སྨན། དེ་ལས་ཀྱང་མི་ཕན་པ་ཅིན་ ཕྱི་ཐབས་ (གཏར། མེ་བཙའ་ ལ་སོགས་པ)།', null, '[{"point": "Answer marked by a Drungtsho against the Gyud-zhi / textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD16', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD16';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD16';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'ཁྲག་འདོན་དང་ མེ་བཙའ་གཉིས་ཀྱི་ཕན་ཡོན་ལུ་ཁྱད་པར་བྲིས། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): ཁྲག་འདོན་ - ཚ་བའི་ནད། མེ་བཙའ་ - རླུང་དང་བད་ཀན་གྱི་གྲང་བའི་ནད།', null, '[{"point": "Answer marked by a Drungtsho against the Gyud-zhi / textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD17', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD17';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD17';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'ན་ཚོད་དང་འཁྲིལ་ཏེ་ ཉེས་པ་ཤུགས་ཆེ་བའི་རིམ་པ་བྲིས། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): ཆུང་ཀུ་ - བད་ཀན། བར་མ་ - མཁྲིས་པ། རྒས་པ་ - རླུང་།', null, '[{"point": "Answer marked by a Drungtsho against the Gyud-zhi / textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD18', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD18';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD18';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'མངལ་ནང་ཕྲུ་གུ་གནས་པའི་དུས་ཚོད་དང་ རྒྱུད་བཞི་ནང་བཤད་ཚུལ་བྲིས། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): བདུན་ཕྲག་ ༣༨ གནས། དེའི་ནང་ཕྲུ་གུའི་ལུས་ཀྱི་དབུས་པ་དང་ ཡན་ལག་རིམ་པ་ཐོག་ལས་འཕེལ།', null, '[{"point": "Answer marked by a Drungtsho against the Gyud-zhi / textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD19', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD19';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD19';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'འབྲས་བུ་གསུམ་གྱི་མིང་དང་ སྨན་གྱི་རྒྱལ་པོ་ག་འདི་ཨིན་ན་བྲིས། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): ཨ་རུ་ར། བ་རུ་ར། སྐྱུ་རུ་ར། ཨ་རུ་ར་འདི་ སྨན་གྱི་རྒྱལ་པོ་ཨིན།', null, '[{"point": "Answer marked by a Drungtsho against the Gyud-zhi / textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD20', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD20';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD20';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'རིག་གནས་ཆེན་མོ་ལྔ་བཀོད་ཞིནམ་ལས་ གསོ་བ་རིག་པའི་གནས་ཁོངས་བྲིས། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): སྒྲ། གཏན་ཚིགས། བཟོ། གསོ་བ། ནང་དོན་རིག་པ། གསོ་བ་རིག་པ་འདི་ ལུས་སེམས་ཀྱི་ནད་བཅོས་ཀྱི་རིག་པ་ཨིན།', null, '[{"point": "Answer marked by a Drungtsho against the Gyud-zhi / textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD21', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD21';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD21';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'ནུས་པ་བརྒྱད་ཀྱི་མིང་བྲིས། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): ལྕི། སྣུམ། བསིལ། ལྕུགས། ཡང་། རྩུབ། ཚ། རྣོན། (ཁ་གཏད་གཉིས་གཉིས་)', null, '[{"point": "Answer marked by a Drungtsho against the Gyud-zhi / textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD22', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD22';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD22';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'སངས་རྒྱས་སྨན་བླའི་གལ་གནད་དང་ ནད་པའི་སེམས་ཁམས་ལུ་ཕན་ཚུལ་བྲིས། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): སྨན་བླ་འདི་ ནད་དང་འཚེ་བ་སེལ་མི་སངས་རྒྱས་ཨིན། ནད་པའི་ཡིད་ཆེས་དང་སེམས་བདེ་བ་སྐྱེད་ཐོག་ ནད་བཅོས་ལུ་རོགས་རམ།', null, '[{"point": "Answer marked by a Drungtsho against the Gyud-zhi / textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD23', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD23';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD23';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'འབྲུག་ནང་ སོ་རིག་ལུ་ ཁྱིམ་གྱི་ཕན་ཐོགས་ག་ཅི་ཡོད་ག་བྲིས། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): སྲོལ་རྒྱུན་གྱི་ནད་བཅོས་ཀྱི་ཐབས་ཅིག་ཨིནམ་ལས་ ལུང་པ་ནང་གི་ཁྲོམ་ཚོགས་ལུ་ ལག་སླ་བའི་ཞབས་ཏོག། སྨན་རྒྱུ་མཐའ་འཁོར་ནང་གི་རང་བྱུང་སྨན་རྫས་ལས་བཟོ། ལམ་སྲོལ་ཁྱད་ཆོས།', null, '[{"point": "Answer marked by a Drungtsho against the Gyud-zhi / textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD24', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD24';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD24';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'དྲུང་འཚོའི་ལས་འགན་མདོར་བསྡུས་བྲིས། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): ནད་དཔྱད། སྨན་འབྲེལ་གནང་། ནད་པ་ལུ་བརྩེ་བའི་སེམས་ཀྱིས་ཞབས་ཏོག། ཟས་དང་སྤྱོད་ལམ་གྱི་ཁྱད་པར་སྟོན།', null, '[{"point": "Answer marked by a Drungtsho against the Gyud-zhi / textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD25', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD25';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD25';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'སྨན་པ་ལེགས་པའི་ཁྱད་ཆོས་ཚུ་བྲིས། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): ཤེས་ཡོན་བཟང་བ། ནད་པ་ལུ་བརྩེ་བ། ཁ་ཡ་མི་བྱེད། དྲང་བདེན། ནད་པའི་གསང་བ་སྲུང་།', null, '[{"point": "Answer marked by a Drungtsho against the Gyud-zhi / textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD26', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD26';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD26';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'ནད་འབྱུང་བའི་རྒྱུ་ཡུན་རིང་པོ་དང་ ཉེ་བའི་རྒྱུ་དྲུག་རྣམས་བྲིས། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): རྒྱུ་རིང་ - མ་རིག་པ། ཉེ་བ་ - ཟས་མ་འགྲིག་པ། སྤྱོད་ལམ་མ་འགྲིག་པ། དུས་མི་མཐུན་པ་ལ་སོགས་པ།', null, '[{"point": "Answer marked by a Drungtsho against the Gyud-zhi / textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD27', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD27';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD27';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'ལུས་ཀྱི་རྩ་ཆེ་བ་གསུམ་ (དབུ་མ། རོ་མ། རྐྱང་མ) གྱི་མིང་བྲིས། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): དབུ་མ་འདི་ལུས་ཀྱི་དབུས་ལུ་ཡོད། རོ་མ་དང་རྐྱང་མ་འདི་ གཡས་གཡོན་ནང་ཡོད།', null, '[{"point": "Answer marked by a Drungtsho against the Gyud-zhi / textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD28', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD28';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD28';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'ནད་པ་ལུ་ཟས་སྤྱོད་ཀྱི་བསླབ་བྱ་ཅི་ཅི་གནང་དགོཔ་ཨིན་ན་བྲིས། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): དུས་ལུ་ཟ། ཚད་ལྡན་ཟ། ཟས་མི་མཐུན་པ་མ་ཟ། ཁྲོ་བ་དང་ཆགས་པ་བསྐྱུར། སྐམ་པ་དང་གྲང་བ་མ་ཟ་ར། ཉལ་གཟིམ་ལེགས་པོ་བཟོ།', null, '[{"point": "Answer marked by a Drungtsho against the Gyud-zhi / textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD29', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD29';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD29';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'ཟས་ཀྱི་དྭངས་མ་ལས་ ལུས་ཟུངས་བདུན་འཕེལ་ཚུལ་མདོར་བསྡུས་བྲིས། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): ཟས་ཀྱི་དྭངས་མ་ནི་ མེ་དྲོད་ཀྱིས་འཇུ་བའི་རྗེས་ལས་ཁྲག་ཏུ་སྒྱུར། དེ་ལས་ ཤ ཚིལ རུས་པ རྐང་ ཁུ་བ་ཚུ་རིམ་བཞིན་འཕེལ།', null, '[{"point": "Answer marked by a Drungtsho against the Gyud-zhi / textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD30', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD30';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD30';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'རླུང་གི་ནད་དང་ མཁྲིས་པའི་ནད་ཀྱི་རྟགས་ཁྱད་པར་བྲིས། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): རླུང་ནད་ - ལུས་འདར། རྩུབ། གཉིད་ཉུང་། རྒྱུ་བ་མང་། མཁྲིས་ནད་ - ཚ་བ། ངར་བ། སྣུམ་པ། སེར་པོ། ཁ་ཁ་ལ།', null, '[{"point": "Answer marked by a Drungtsho against the Gyud-zhi / textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD31', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD31';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD31';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD31';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'བད་ཀན་གྱི་ནད་ཀྱི་རྟགས་དང་ དེའི་བཅོས་ཐབས་ཀྱི་གཞི་རྩ་བྲིས། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): བད་ཀན་ནད་ - ལྕི་བ། གྲང་། ཉལ་མང་། ཟས་མི་འཇུ། བཅོས་ཐབས་ - ཚ་བ་དང་ཁ་བའི་ཟས་སྨན། འགྲོ་འགུལ།', null, '[{"point": "Answer marked by a Drungtsho against the Gyud-zhi / textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.", "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD32', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD32';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD32';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD32';
commit;

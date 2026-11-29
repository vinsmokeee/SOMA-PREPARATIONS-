-- ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2022, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'dzongkha'), 'comprehension', 'Comprehension' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'dzongkha'), 'essay', 'Essay' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'dzongkha'), 'grammar', 'Grammar' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'dzongkha'), 'grammar-mcq', 'Grammar MCQ' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'dzongkha'), 'translation', 'Translation' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'dzongkha'), 'verb-tenses', 'Verb tenses' on conflict (subject_id, slug) do nothing;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'འོག་ལུ་བཀོད་ཡོད་པའི་ འབྲི་རྩོམ་ དོན་ཚན་གཉིས་ལས་ གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ཚིག་འབྲུ་ ༦༠༠ གི་ནང་འཁོད་བྲིས། (སྐུགས་ ༣༠)
(བརྗོད་དོན་ལུ་སྐུགས་ ༡༧། ཚིག་སྦྱོར་ལུ་སྐུགས་ ༨། འབྲི་བཀོད་ལུ་སྐུགས་ ༥།)

ད་རེས་ནངས་པ་གི་དུས་ལུ་ སློབ་ཕྲུག་ན་གཞོན་ཚུ་ དཀའ་ངལ་དུམ་གྲ་རེ་བྱུང་སྟེ་འབད་རུང་ བཟོད་མ་ཚུགས་པར་ དེ་འཕྲལ་ལས་དཔེ་ཆ་བལྟ་ནི་བཀོ་བཞག་སྟེ་ ཡོན་ཏན་ལུ་སྙིང་རུས་མ་པ་ལས་མི་བསྐྱེད་པས། སློབ་ཕྲུག་ཚུ་ དེ་བཟུམ་མའི་གནས་སྟངས་ནང་མ་བཞག་པར་ ཁོང་གིས་དཀའ་ངལ་དང་གདོང་ལེན་ཚུ་ལུ་འཚེར་སྣང་མེདཔ་སྦེ་ ཤེས་རིག་ཡོན་ཏན་སྦྱང་ནི་ལུ་ གདིང་ལས་ར་སེམས་ཤུགས་བསྐྱེད་ཚུགས་པའི་ཐབས་ཤེས་ཅིག་ ག་དེ་སྦེ་སྟོན་ནི་སྨོ?', 'ལན་གྱི་དཔེ་ (outline)
མགོ་བཙུགས། ད་རེས་ནངས་པ་ སློབ་ཕྲུག་ལ་ལུ་ཅིག་ ཡིག་རྒྱུགས་ནང་ ཕམ་པ་ ཡང་ན་ དཀའ་ངལ་དུམ་གྲ་ཅིག་བྱུང་རུང་ བཟོད་མ་ཚུགས་པར་ སློབ་སྦྱོང་བཀོ་བཞགཔ་ཨིན། རྒྱུ་རྐྱེན་ཡང་ འཇམ་ཏོང་ཏོ་གི་ འཚོ་བ། བརྙན་འཕྲིན་དང་ ཁ་པར་ལུ་ བརྟེན་མི། ཕ་མའི་ རྒྱབ་སྐྱོར་མ་ལང་མི། སེམས་ཀྱི་ ནུས་ཤུགས་ ཆུང་མི་ཚུ་ཨིན།
ཐབས་ཤེས། ༡. སློབ་དཔོན་དང་ ཕ་མ་གིས་ སྐྱོན་བརྗོད་མ་འབད་བར་ སེམས་ཤུགས་བསྐྱེད་ནི། ༢. དམིགས་ཡུལ་ ཆུང་ཀུ་ ལྷོད་ཚུགསཔ་ བཞག་སྟེ་ རིམ་བཞིན་ ཡར་འཕེལ་གཏང་ནི། ༣. ཕམ་ཉེས་འདི་ སློབ་ཚན་ཅིག་ཨིན་པའི་ མནོ་བསམ་ བཟོ་ནི། ༤. གསོ་བའི་བློ་སླབ་པ་དང་ ལམ་སྟོན་ ཞབས་ཏོག། ༥. དཀའ་ངལ་ཡོད་རུང་ གྲུབ་འབྲས་ཐོབ་མི་ མི་ངོ་ཚུ་གི་ ལོ་རྒྱུས་ སྟོན་ནི།
ཆོས་ཀྱི་ལམ་སྟོན། "བརྩོན་འགྲུས་ཡོད་ན་ ཡོན་ཏན་འབྱུང་" ཟེར་དོ་བཟུམ་ བཟོད་པ་དང་ བརྩོན་འགྲུས་ སེམས་གསལ་གྱི་ སྦྱོང་བརྡར་ཚུ་ལག་ལེན་འཐབ།
མཇུག་བསྡུ། སློབ་ཕྲུག་ཚུ་ལུ་ ནང་སེམས་ཀྱི་ ཤུགས་སྟོབས་ བཟོ་བ་ཅིན་ དཀའ་ངལ་ག་ཅི་བྱུང་རུང་ ཡོན་ཏན་ལུ་ སྙིང་རུས་བསྐྱེད་ཚུགས།', null, '[{"point": "མགོ་བཙུགས། ད་ལྟོའི་སློབ་ཕྲུག་ཚུ་ དཀའ་ངལ་ལུ་བཟོད་མ་ཚུགས་པའི་གནས་སྟངས་དང་ དེའི་རྒྱུ་རྐྱེན།", "marks": 5}, {"point": "ཐབས་ཤེས་ (སློབ་དཔོན་དང་ ཕ་མའི་ སེམས་ཤུགས་ཀྱི་རྒྱབ་སྐྱོར། དམིགས་ཡུལ་ཆུང་ཀུ་བཞག་ནི། ཕམ་ཉེས་ལས་ སློབ་ཚན་ལེན་ནི། གསོ་བའི་བློ་སླབ་/ ལམ་སྟོན། དཔེ་སྟོན་མི་ཚུ་གི་ལོ་རྒྱུས།) དཔེ་དང་བཅས།", "marks": 15}, {"point": "ཆོས་ཀྱི་ལམ་སྟོན་ (བཟོད་པ། བརྩོན་འགྲུས། སེམས་གསལ་) དང་ དཔེ་གཏམ་ལུང་འདྲེན།", "marks": 5}, {"point": "མཇུག་བསྡུ།", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2022, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'E1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'E1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 16.5, 1 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 9.0, 2 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 4.5, 3 from me_q where key = 'E1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་གི་དྲི་བ་ ༥ གི་ལན་བྲིས། (སྐུགས་ ༥x༢=༡༠)

a) ཡི་གེའི་སྦྱོར་བ་ལ་འཁྲུལ་ན།། དོན་རྣམས་འཁྲུལ་བ་སྨོས་ཅི་དགོས།། ཟེར་མི་འདིའི་གོ་དོན་བྲིས། (2 marks)', 'a) ཡི་གུ་སྦྱོར་བ་ (ཡིག་སྡེབ) ལུ་ འཛོལ་བ་ཕྱིན་པ་ཅིན་ ཚིག་དོན་ཡང་ འཛོལཝ་ཨིན་ཟེར་ སྨོས་ཅི་དགོས་ཟེརཝ་ཨིན། དཔེར་ན་ སྐྱེས་ (བྱུང) དང་ སྐྱེད་ (གསོ) ཡིག་སྡེབ་ཁྱད་པར་ ཅུང་ཀུ་ར་ཡོད་རུང་ དོན་ མ་འདྲཝ་ཨིན།', null, '[{"point": "ཡི་གུའི་སྦྱོར་བ་ (ཡིག་སྡེབ) ནོར་བ་ཅིན་ དོན་དག་ཡང་ ནོརཝ་ཨིན། (དཔེ་ཅིག་ ཡོད་ན་ ལེགས)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Grammar answers are Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2022, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2022-l1', 1, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'L1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'L1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 1.0, 1 from me_q where key = 'L1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་གི་དྲི་བ་ ༥ གི་ལན་བྲིས། (སྐུགས་ ༥x༢=༡༠)

b) རྫོང་ཁའི་དུས་གསུམ་གྱི་དབྱེ་བ་ཕྱེ་ཐངས་ཀྱི་སྡོམ་ཚིག་ནང་ འདས་ལ་འཕུལ་དང་ཡང་འཇུག་ཡོད། །མ་འོངས་འཕུལ་ཡོད་ཡང་འཇུག་མེད། །ཟེར་བའི་རྩ་ཚིག་གི་འགྲེལ་པ་བྲིས། (2 marks)', 'b) བྱ་ཚིག་ཚུ་ འདས་པ་ལུ་ སྔོན་འཇུག་ (འཕུལ) དང་ ཡང་འཇུག་ ས་ གཉིས་ཆ་ར་ཡོདཔ་ (དཔེ། བསྒྲུབས།) དང་ མ་འོངས་པ་ལུ་ སྔོན་འཇུག་ཡོད་རུང་ ཡང་འཇུག་ས་ མེདཔ་ (དཔེ། བསྒྲུབ།) ཨིན།', null, '[{"point": "འདས་པ་ལུ་ སྔོན་འཇུག་ (འཕུལ) དང་ ཡང་འཇུག་ ས་ ཡོད། མ་འོངས་པ་ལུ་ སྔོན་འཇུག་ཡོད་རུང་ ཡང་འཇུག་མེད། དཔེ། བསྒྲུབས་ (འདས) བསྒྲུབ་ (མ)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Grammar answers are Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2022, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2022-l1', 2, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'L1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'L1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 1.0, 1 from me_q where key = 'L1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་གི་དྲི་བ་ ༥ གི་ལན་བྲིས། (སྐུགས་ ༥x༢=༡༠)

c) རྫོང་ཁའི་ཡི་གུ་ནང་ དུས་གསུམ་ཆ་ར་ལུ་ ཡིག་སྡེབ་འགྱུར་བ་མེད་པར་གཅིག་སྦེ་ར་འཇུག་མི་ བྱ་ཚིག་ ༤ བྲིས། (2 marks)', 'c) བཞུགས། གནང་། བཞེས། མཛད། (Claude''s examples: check)', null, '[{"point": "དཔེ། བཞུགས། གནང་། བཞེས། མཛད། (ཡང་ན་ འགྱུར་བ་མེད་པའི་ བྱ་ཚིག་གཞན) ༤", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Grammar answers are Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2022, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2022-l1', 3, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'L1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'L1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 1.0, 1 from me_q where key = 'L1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་གི་དྲི་བ་ ༥ གི་ལན་བྲིས། (སྐུགས་ ༥x༢=༡༠)

d) སྦྱར་བྱ་ཡི་གུའི་རྣམ་གཞག་དང་ སྦྱོར་ཚུལ་ཚིག་ཕྲད་ཀྱི་འཇུག་པ་ཟེར་བའི་སྐབས་ཀྱི་ སྦྱར་བྱ་ཡི་གུའི་རྣམ་གཞག་ཟེར་མི་འདི་ ག་ཅི་ལུ་ར་གོཝ་སྨོ? (2 marks)', 'd) སྦྱར་བྱ་ཡི་གུའི་རྣམ་གཞག་ཟེར་མི་འདི་ མགོ་ཅན་ (ར་ ལ་ ས་ མགོ) དང་ འདོགས་ཅན་ (ཡ་ ར་ ལ་ ཝ་ བཏགས) གྱི་ ཡི་གུ་ ག་དེ་སྦེ་ སྦྱོར་ཐངས་ལུ་གོཝ་ཨིན།', null, '[{"point": "མགོ་ཅན་ (ར་ ལ་ ས་) དང་ འདོགས་ཅན་ (ཡ་ ར་ ལ་ ཝ་) གྱི་ ཡི་གུ་ སྦྱོར་ཐངས།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Grammar answers are Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2022, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2022-l1', 4, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'L1d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'L1d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 1.0, 1 from me_q where key = 'L1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་གི་དྲི་བ་ ༥ གི་ལན་བྲིས། (སྐུགས་ ༥x༢=༡༠)

e) ཡི་གུའི་སྦྱོར་བ་མ་ཤེས་པ་ཅིན་ སྐྱོན་ག་དེ་སྦེ་འོང་ནི་མས་གོ? བསམ་འཆར་ དོན་མཚམས་ཐུང་ཀུ་ཅིག་བྲིས། (2 marks)', 'e) ཡི་གུའི་སྦྱོར་བ་ མ་ཤེས་པ་ཅིན་ ཡིག་སྡེབ་ནོར་ཏེ་ ཚིག་དོན་ ནོར་བ་དང་ ལྷག་མི་གིས་ གོ་བ་ལོག་སྟེ་ལེནམ་ཨིན། ཡིག་ཆ་ ཞུ་ཡིག་ཚུ་ནང་ ངོ་ཚ་ནི་དང་ ལཱ་ཡང་ སྤུས་ཚད་མི་ལྡན། ཕུག་ལུ་ སྐད་ཡིག་ རང་སོ་ར་ ཉམས་འགྱོ་ནི་གི་ ཉེན་ཁ་ཡང་ཡོད།', null, '[{"point": "ཡིག་སྡེབ་ནོར་བ་ཅིན་ དོན་ནོར་ནི། གོ་བ་ལོག་ནི། བརྡ་དོན་ བརྗེ་སོར་ནང་ དཀའ་ངལ། སྐད་ཡིག་ ཉམས་ནི། (དོན་མཚམས་ཐུང་ཀུ)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Grammar answers are Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2022, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2022-l1', 5, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'L1e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'L1e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 1.0, 1 from me_q where key = 'L1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྣམ་དབྱེ་དང་པོ་ ངོ་བོ་ཙམ་སྟོན་པ་ཟེར་མི་འདི།', null, 'རྣམ་དབྱེ་དང་པོ་ - མིང་གི་ངོ་བོ་ཙམ་སྟོན། (ཁ་ - བོད་པ། ག་ - འབྲེལ་སྒྲ། ང་ - བྱེད་པ་པོ།)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2022, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'K1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'K1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གང་ཟག་མཆོག་དམན་འབྲིང་གསུམ་ག་ར་ཨིན་རུང་ དེ་ཚུ་གི་མིང་མ་བཏོན་པར་དྲན་པ་བཀུག་ནིའི་ཚིག་ཅིག་ལུ་གོཝ་ཨིན།', false, 1), ('B', 'བྱ་ལས་དང་ཁྱད་ཆོས་ལ་སོགས་པའི་ དོན་གྱི་ཁྱད་པར་ག་ནི་ཡང་མ་སྟོན་པར་ མིང་གི་ཐ་སྙད་ཙམ་ཅིག་སྟོན་མི་ལུ་གོཝ་ཨིན།', true, 2), ('C', 'གང་ཟག་དང་དངོས་པོ་ གང་ཟག་དང་གང་ཟག་ དངོས་པོ་དང་དངོས་པོ་ཚུ་གི་བར་ནང་འབྲེལ་བ་སྟོན་མི་ལུ་གོཝ་ཨིན།', false, 3), ('D', 'བྱ་བའི་ལཱ་ག་ཅི་ར་འབད་རུང་ དེ་འབད་མི་དང་མ་འབད་མི་ གང་ཟག་དང་དངོས་པོ་ག་ཨིན་ན་སྟོན་མི་ལུ་གོཝ་ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འོག་གི་ཚུ་ལས་ བྱེད་མེད་ལས་ཚིག་ འཛོལ་བ་མེད་མི་འདི།', null, 'རལ་ (བྱེད་མེད) + ཡར་སོང་ ཕོག་ཅི། ཧྲལ་ (བྱེད་འབྲེལ) དང་ བཏང་ ཚུ་ མི་འཆམ། (Claude: check)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2022, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'K4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'K4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གོ་ལ་སྤེད་ཡར་སོང་ནུག།', false, 1), ('B', 'གོ་ལ་རལ་བཏང་ནུག།', false, 2), ('C', 'གོ་ལ་རལ་ཡར་སོང་ནུག།', true, 3), ('D', 'གོ་ལ་ཧྲལ་ཡར་སོང་ནུག།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འོག་གི་རྗོད་ཚིག་ཚུ་ལས་ ཡིག་སྡེབ་དང་ཕྲད་ འཛོལ་བ་མེད་མི་འདི།', null, 'ཨའི་ (མཐའ་མེད) ལུ་ གིས་ ཕོག། ས་ མཐའ་ལུ་ ཏེ་ ཕོག། (Claude: check)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2022, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'K5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'K5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཨའི་གིས་ ལྟོ་འབད་སྦེ་ ང་ལུ་བསྒུགས་ཏེ་སྡོད་ནུག།', true, 1), ('B', 'ཨའི་ཀྱིས་ ལྟོ་སྦེ་འབད་ ང་ལུ་སྒུགས་སྟེ་སྡོད་ནུག།', false, 2), ('C', 'ཨའི་གི་ ལྟོ་འབད་འབད་ ང་ལུ་འགུག་སྟེ་སྡོད་ནུག།', false, 3), ('D', 'ཨའི་གྱིས་ ལྟོ་འབད་སྦེ་ ང་ལུ་སྒུག་ཏེ་སྡོད་ནུག།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་བཀོད་ཡོད་པའི་ དྲི་བ་ཚུ་གི་ལན་བྲིས། (སྐུགས་ ༥x༡=༥)

a) ཤིང་། མེ་ཏོག། ཟེར་མི་ཚུ་ སྤྱི་མིང་ཨིན་པ་ཅིན་ དེ་གཉིས་ཀྱི་སྒེར་མིང་རེ་བཀོད། (1 mark)', 'a) ཤིང་ - ཐང་ཤིང་། མེ་ཏོག་ - པད་མ།', null, '[{"point": "ཤིང་ - དཔེ། ཐང་ཤིང་། སོམ་ཤིང་། མེ་ཏོག་ - དཔེ། འཇག་ཀ་ (པད་མ)། ཚུ་ལས་རེ།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'verb-tenses'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Parts b) and e) are new: the real parts (a person''s རྟགས་མིང་, and examples with དོ་ and དེས་) were left out because the expected answers could not be confirmed."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2022, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2022-v1', 1, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'V1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'V1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 0.5, 1 from me_q where key = 'V1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'V1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་བཀོད་ཡོད་པའི་ དྲི་བ་ཚུ་གི་ལན་བྲིས། (སྐུགས་ ༥x༡=༥)

b) (New question) ཞེ་ས་བྲིས། གྱོན་ཆས། ཁ། (1 mark)', 'b) གྱོན་ཆས་ - ན་བཟའ། ཁ་ - ཞལ།', null, '[{"point": "ན་བཟའ། ཞལ།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'verb-tenses'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Parts b) and e) are new: the real parts (a person''s རྟགས་མིང་, and examples with དོ་ and དེས་) were left out because the expected answers could not be confirmed."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2022, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2022-v1', 2, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'V1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'V1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 0.5, 1 from me_q where key = 'V1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'V1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་བཀོད་ཡོད་པའི་ དྲི་བ་ཚུ་གི་ལན་བྲིས། (སྐུགས་ ༥x༡=༥)

c) འབྲེལ་སྒྲའི་ཕྲད་ གྱི་ དང་ བྱེད་སྒྲའི་ཕྲད་ ཀྱིས་ བཙུགས་ཏེ་ དཔེར་བརྗོད་རེ་རེ་བྲིས། (1 mark)', 'c) གྱི་ - ལམ་གྱི་ཁ་ལུ་ མེ་ཏོག་ཤར་ཡོད། ཀྱིས་ - ཡབ་ཀྱིས་ ང་ལུ་ དཔེ་ཆ་གནང་ཡི།', null, '[{"point": "གྱི་ (ན་ མ་ ར་ ལ་ གི་མཐའ - དཔེ། ལམ་གྱི་ཁ།) ཀྱིས་ (ད་ བ་ ས་ གི་མཐའ - དཔེ། ཡབ་ཀྱིས་)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'verb-tenses'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Parts b) and e) are new: the real parts (a person''s རྟགས་མིང་, and examples with དོ་ and དེས་) were left out because the expected answers could not be confirmed."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2022, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2022-v1', 3, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'V1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'V1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 0.5, 1 from me_q where key = 'V1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'V1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་བཀོད་ཡོད་པའི་ དྲི་བ་ཚུ་གི་ལན་བྲིས། (སྐུགས་ ༥x༡=༥)

d) གང་ཟག་གི་མིང་ཚབ་ནང་ ཁྱོད། ཁོ/མོ། ཟེར་མི་ཚུ་གཅིག་ཚིག་ཨིན་མས། དེ་ཚུ་གི་མང་ཚིག་ག་དེ་སྦེ་སྨོ? (1 mark)', 'd) ཁྱོད་ - ཁྱོད་ཚུ། ཁོ/མོ་ - ཁོང་ཚུ།', null, '[{"point": "ཁྱོད་ཚུ། ཁོང་ཚུ། (མོ་ཚུ།)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'verb-tenses'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Parts b) and e) are new: the real parts (a person''s རྟགས་མིང་, and examples with དོ་ and དེས་) were left out because the expected answers could not be confirmed."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2022, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2022-v1', 4, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'V1d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'V1d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 0.5, 1 from me_q where key = 'V1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'V1d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་བཀོད་ཡོད་པའི་ དྲི་བ་ཚུ་གི་ལན་བྲིས། (སྐུགས་ ༥x༡=༥)

e) (New question) བྱ་ཚིག་གི་ཚིག་གྲོགས་ ནི་ (མ་འོངས་པ) དང་ ཡི་ (འདས་པ) ལག་ལེན་འཐབ་སྟེ་ དཔེར་བརྗོད་རེ་རེ་བྲིས། (1 mark)', 'e) ནི་ - ང་ ནངས་པ་ ཐིམ་ཕུ་ལུ་ འགྱོ་ནི་ཨིན། ཡི་ - ཁོ་ ཁ་ཙ་ ཁྱིམ་ལུ་ ལྷོད་ཡི།', null, '[{"point": "ནི་ - དཔེ། ང་ ནངས་པ་ ཐིམ་ཕུ་ལུ་འགྱོ་ནི། ཡི་ - དཔེ། ཁོ་ ཁ་ཙ་ ལྷོད་ཡི།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'verb-tenses'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Parts b) and e) are new: the real parts (a person''s རྟགས་མིང་, and examples with དོ་ and དེས་) were left out because the expected answers could not be confirmed."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2022, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2022-v1', 5, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'V1e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'V1e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 0.5, 1 from me_q where key = 'V1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'V1e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'འོག་གི་ཡིག་རྒྱུགས་འདི་ ལེགས་ཤོམ་སྦེ་ལྷག་ཞིནམ་ལས་ དྲི་བའི་ལན་བྲིས།

༉ ཧེ་མ་སྟོན་པ་སངས་རྒྱས་བཅོམ་ལྡན་འདས་ཞལ་བཞུགས་པའི་དུས་ལུ་ མནོ་ཅན་གྱི་མི་དང་མནོ་མེད་སེམས་ཅན་ག་ར་གིས་ རང་ར་

སོ་སོའི་བདེ་སྡུག་ཚུ་ སྟོན་པ་མཆོག་ལུ་ཞུ། ལས་དགེ་སྡིག་གི་རྣམ་སྨིན་འཁོར་ཐངས་ཚུ་ཡང་ ག་དེ་སྦེ་ཨིན་ན? སྟོན་པ་རིན་པོ་ཆེ་ལས་

ཞུ་དོཝ་ཡོདཔ་མས། ཚར་ཅིག་འབདཝ་ད་ མི་སྤྱང་ཀ་ཅིག་གིས་ སྟོན་པ་རིན་པོ་ཆེ་ལུ་ ང་ཚེ་ད་རེས་ཀྱི་མི་ཚེ་འདི་ནང་ སྣང་ཆུང་ཤོས་དྲོ་

པ་ལས་ཕྱི་རུ་ཚུན་ཚོད་ ལྟོ་དུས་ཕོགས་གསུམ་ཟ་ནིའི་རྒྱུ་ཆ་ཡང་མེད་པར་ ནང་དོགཔ་དོག་ས་ར་ སྡོད་དགོ་པའི་སྤྱང་ཀ་ཅིག་སྦེ་ སྐྱེས་

ཡོད་མི་འདི་ ག་ཅི་ལས་བརྟེན་ཏེ་ཨིན་ན་ཟེར་ཞུཝ་ད་ སངས་རྒྱས་ཀྱིས་མངོན་ཤེས་གཟིགས་ཞིན་ན་ མི་དེ་ལུ་ ཨའེ་་་ ཁྱོད་སྤྱང་ཀ་གི་

ལུས་ལུ་ཐུག་མི་འདི་ ཁྱོད་ཀྱིས་སྐྱེ་བ་ཧེ་མ་གི་དུས་ལུ་ སྦྱིན་པ་ཟེར་མི་འདི་ མ་པ་ལས་བཏང་བཏངམ་མིན་འདུག། དེ་གིས་འབད་ ཁྱོད་

ཚེ་ད་རེས་སྤྱང་ཀ་ལུ་ སྐྱེ་བ་ལེན་ཡོདཔ་ཨིན་མས། ཟེར་གསུངས་ནུག།

དེ་ལས་མི་དེ་གིས་ སྟོན་པ་རིན་པོ་ཆེ་ ང་འ་ནཱི་བཟུམ་མའི་སྡུག་བསྔལ་མྱོངས་ཏེ་སྡོདཔ་ད་ ང་ལུ་ཐུགས་སྙིང་རྗེ་གི་སྒོ་ལས་གཟིགས་ཏེ་

རྒྱུ་ནོར་ལོངས་སྤྱོད་ཡོདཔ་ཅིག་སྦེ་ བཟོ་གནང་མི་ཚུགས་ག་ལགས། ཟེར་ཞུ་བའི་སྐབས་ལུ་ སངས་རྒྱས་ཀྱིས་ མ་གཞི་ང་གིས་ཁྱོད་ལུ་

ལྟཝ་ད་ ང་ཡང་སེམས་ཁར་སྙིང་རྗེ་བསྐྱེད་དེ་འོངམ་མས། དེ་འབདཝ་ད་ ཁྱོད་ལུ་སྙིང་རྗེ་བསྐྱེད་པའི་སེམས་འདི་གིས་ ང་ར་ལུ་ཕན་ནི་མ་

གཏོགས་ཁྱོད་ལུ་མི་ཕན། ལྷག་པར་དུ་ རྒྱུ་ནོར་ལོངས་སྤྱོད་ཡོདཔ་སྦེ་བཟོ་ནིའི་ཐད་ཁར་ དཔེར་ན། ལ་ཕུག་གི་སོན་ས་ཁར་བཏབ་ཞིན་

ན་ འབྲས་བུ་ཀེ་བ་ཚོ་བཅུག་ཟེར་ མནོ་སྟེ་སྡོདཔ་ཙམ་ཅིག་གིས་ ཀེ་བ་མི་ཚོ། རང་ལུ་བདེ་བ་དགོ་པ་ཅིན་ རྒྱུ་དགེ་བའི་ལཱ་འབད་དགོ།

སྟེ་ ཁྱོད་ཀྱིས་ རྒྱུ་དགེ་བའི་ལཱ་སྦྱིན་པ་གཏང་པ་ཅིན་ འབྲས་བུ་ རྒྱུ་ནོར་འཐོབ་ཚུགས། ཟེར་གསུངས་ནུག། དེ་ལས་མི་འདི་གིས་ ད་ལྟོ་

ཟ་བའི་ལྟོ་ཡང་མེད་པའི་སྤྱང་ཀ་ང་བཟུམ་ཅིག་གིས་ སྦྱིན་པ་ག་ཅི་ཟེར་མི་འདི་གཏང་ནི་ལགས། ཟེར་ཞུཝ་ད་རྫོགས་པའི་སངས་རྒྱས་

མཆོག་གིས་ ཁྱོད་ལུ་ཡོདཔ་ལེ་ཤ་ར་འདུག། དཔྱེ་ཅིག་འབདན་ ཁྱོད་ཀྱི་གདོང་གུར་འཛུམ་མདངས་ཡོད་མི་དེ་ ག་ལས་ཡང་ བརྙ་མི་

དགོ། འཛུམ་མདངས་སྟོན་པ་ལུ་ཁེ་ཀོ་ཡང་བཏོན་མི་དགོ། འ་ནཱི་འཛུམ་མདངས་དེ་ རོགས་ལུ་སྟོན་བྱིན་རུང་སྦྱིན་པ་ཨིན། ཁྱོད་ཀྱི་ཁ་

ལས་ རོགས་ཀྱི་སེམས་ཁར་བབས་པའི་བློ་ ལེགས་ཤོམ་ཚུ་སླབ་པ་ལུ་ གླ་ཆ་ཡང་སྤྲོད་མི་དགོ། རོགས་ལུ་སེམས་ཁར་བབས་པའི་གཏམ་

སླབ་རུང་སྦྱིན་པ་ཨིན། ཁྱོད་ཀྱི་སེམས་ཁར་མནོ་བསམ་བཟང་ངན་སྣ་ཚོགས་སྦེ་འབྱུང་ནི་འདི་ རང་བཞིན་ཅིག་ཨིན་རུང་ མནོ་བསམ་ངན་

པ་ཚུ་བཀོ་བཞག་སྟེ་ བཟང་པོ་ཚུ་དྲན་ཞིན་ན་ རོགས་ལུ་ཕན་པའི་མནོ་བསམ་གཏང་ནི་ལུ་ ག་གིས་ཡང་བཀག་མི་རྐྱབ། དེ་འབདཝ་

ལས་ རོགས་ལུ་བསམ་པ་བཟང་པོའི་ཐོག་ལས་ མནོ་ནི་འདི་ཡང་སྦྱིན་པ་ཨིན། སྟེ་ འ་ནཱི་ལུས་ངག་ཡིད་གསུམ་གྱི་སྦྱིན་པ་དེ་ཚུ་གཏང་

ནིའི་དོན་ལུ་ ཁྱོད་ལུ་རྒྱུ་ནོར་ཡང་མི་དགོ། དེ་ཚུ་རོགས་ལས་ལྷང་ཡང་མ་དགོ་པར་ འགྲོ་བ་མི་ཅིག་ཨིན་པའི་ཆ་ལས་ ང་བཅས་ར་ལུ་

ཡོད་པའི་ རང་བཞིན་གྱི་རྒྱུ་ནོར་ཅིག་ཨིན། འ་ནཱི་སྦྱིན་པ་ཚུ་ ཁྱོད་ཀྱིས་གཏང་ཚུགས་པ་ཅིན་ ཚེ་ད་རེས་དགའ་བའི་ཁར་ སྐྱེ་བ་ཕྱི་མ་ལུ་

རྒྱུ་ནོར་ཡོད་མི་གི་སྐྱེ་བ་ཡང་ ལེན་སྲིད་འོང་ཟེར་གསུངས་ནུག། དུས་དེ་ལས་ཚུར་ མི་དེ་གིས་ རྒྱུ་ནོར་མེད་དེ་ར་འབད་རུང་ སྦྱིན་པ་

གཏང་ནི་གི་རྐྱེན་དེ་ཚུ་ཧ་གོ་སྟེ་ ཨ་རྟག་ར་ གདོང་གུར་འཛུམ་གྱི་རྒྱན་ཆ་བཏགས་ ཁ་ལས་གཏམ་གྱི་མེ་ཏོག་ཤར་བ་གིས་མ་ཚད་

སེམས་ཁ་ལུནི་ བཤེས་སྤྲིང་ལས། སེམས་ནི་ཆུ་དང་ས་དང་རྡོ་བ་ལ། །རི་མོ་བྲིས་པ་དེ་འདྲར་རིག་པར་བགྱི། །དེའི་ནང་ཉོན་མོངས་ཅན་

ལ་དང་པོ་ནི། །མཆོག་སྟེ་ཆོས་འདོད་རྣམས་ལ་མཐའ་མ་ལགས། །ཟེར་གསུངས་ཡོདཔ་བཟུམ་སྦེ་ ཉོན་མོངས་པའི་མནོ་བསམ་འཆརཝ་

ཅིག་ དེ་འཕྲལ་ལས་སྤངས། ཞི་བདེའི་རྒྱུ་ མནོ་བསམ་ལེགས་ཤོམ་ཚུ་ རྡོའི་གུ་བྲིས་ཡོད་པའི་རི་མོ་བཟུམ་སྦེ་ ཡལ་མ་བཅུག་པར་

བཞག་སྟེ་འབད་བའི་བསྒང་ལས་ ཁོ་ལུ་ མི་ག་གིས་ཡང་ དགའ་ཚོར་དང་དག་སྣང་སྐྱེདཔ་ལས་བརྟེན་ ལཱ་དང་གཡོག་ཡང་ཐོབ་སྟེ་ ཁོ་

གི་ཚེ་སྟོད་ལུ་ དཀའ་ངལ་ཚུ་བྱུང་སྟེ་ར་འབད་རུང་ ཚེ་སྨད་ལུ་སེམས་དགའ་ ལུས་སྐྱིད་པའི་ཐོག་ལས་སྡོད་ནི་ཐོབ་ནུག། དེ་འབདཝ་

ལས་ ཐམས་ཅད་མཁྱེན་པ་ཁོ་ར་གི་ཞལ་ལས། ངས་ནི་ཁྱོད་ལ་ཐར་པའི་ལམ་སྟོན་བགྱི། །ཐར་པ་རང་ལ་རག་ལས་ཤེས་པར་བྱ། །ཟེར་

གསུངས་ཡོད་དོཝ་བཟུམ་སྦེ་ སངས་རྒྱས་ཀྱིས་སེམས་ཅན་ཚུ་ འཁོར་བ་སྡུག་བསྔལ་གྱི་རྒྱ་མཚོ་ལས་ཐོན་ཏེ་ ཐར་པའི་གོ་འཕང་ལུ་ལྷོད་

ནིའི་ལམ་སྟོན་གནང་ཡོད་རུང་ དཔེར་ན། རང་ལྟོཝ་བཀྱེསཔ་ད་ ལྟོ་རོགས་ཀྱིས་ཟ་སྟེ་ རང་ཕོཝ་མི་འགྲང་དོཝ་བཟུམ་སྦེ་ རང་གི་བདེ་

སྐྱིད་བསྒྲུབ་ནིའི་རྒྱུ་འདི་ཡང་ རང་གིས་ར་འབད་དགོཔ་ཨིནམ་སྦེ་ཧ་གོ་ནུག་གོ།།

(ཀ) ༡) རོགས་ལུ་སྦྱིན་པ་གཏངམ་ད་ རང་ལུ་རྒྱུ་ནོར་འཕེལ་འོང་ཟེར་མི་འདི་ལུ་ ཁྱོད་ཀྱིས་ཡིད་ཆེས་ག་དེ་སྦེ་ཡོད? དཔེ་དང་བཅསཔ་སྦེ་ ཁུངས་ དོན་མཚམས་ཅིག་བྲིས། (སྐུགས་ 4)', 'ང་ལུ་ ཡིད་ཆེས་ཡོད། ཡིག་རྒྱུགས་ནང་ སངས་རྒྱས་ཀྱིས་ གསུངས་དོ་བཟུམ་ རྒྱུ་དགེ་བ་ སྦྱིན་པ་གཏང་པ་ཅིན་ འབྲས་བུ་ རྒྱུ་ནོར་ཐོབ་ཨིན། ཚེ་ད་རེས་ ང་བཅས་ཀྱིས་ མི་གཞན་ལུ་ རོགས་རམ་འབད་བ་ཅིན་ ཁོང་གིས་ ཡང་ དགའ་ཚོར་དང་ ཡིད་ཆེས་ བསྐྱེད་དེ་ དཀའ་ངལ་ཡོད་པའི་སྐབས་ ང་ལུ་ རོགས་རམ་འབདཝ་ཨིན། ཡིག་རྒྱུགས་ནང་གི་ མི་སྤྱང་ཀ་དེ་ཡང་ འཛུམ་མདངས་དང་ ཁ་ཧནམ་ སྦྱིན་པ་གཏང་ཞིནམ་ལས་ ལཱ་དང་གཡོག་ཐོབ་སྟེ་ ཚེ་སྨད་ལུ་ སྐྱིད་ཏོག་ཏོ་སྦེ་ སྡོད་ནི་ཐོབ་ཅི། དེ་འབདཝ་ལས་ སྦྱིན་པ་འདི་ ལས་རྒྱུ་འབྲས་ཀྱི་ཐོག་ལས་ རང་ལུ་ཕན་ཨིན།', null, '[{"point": "རང་གི་ཡིད་ཆེས་ ཁ་གསལ་ (ལས་རྒྱུ་འབྲས)", "marks": 2}, {"point": "དཔེ་དང་ ཁུངས་ དོན་མཚམས་གཅིག", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2022, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2022-cp', 1, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.0, 2 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཀ) ༢) དགའ་འཛུམ་སྟོན་ནི། ཁ་ཧནམ་སླབ་ནི་དང་ མནོ་བསམ་ལེགས་ཤོམ་གཏང་ནི་ཚུ་ལུ་བརྟེན་ཏེ་ ཚེ་ད་རེས་རང་ལུ་དགའ་བ་ ག་དེ་སྦེ་ར་འབྱུང་འོང་ག? བཤད་པ་མདོར་བསྡུས་ཅིག་རྐྱབ། (སྐུགས་ 4)', 'འཛུམ་མདངས་དང་ ཁ་ཧནམ་སླབ་པ་ཅིན་ མི་གཞན་ཚུ་གིས་ ང་ལུ་ དགའ་ཚོར་དང་ དག་སྣང་ བསྐྱེད་དེ་ འབྲེལ་བ་ ལེགས་ཤོམ་ཡོདཔ་ཨིན། མནོ་བསམ་ལེགས་ཤོམ་གཏང་པ་ཅིན་ རང་གི་ སེམས་ ཞི་བདེ་སྦེ་སྡོད་དེ་ ཁྲོ་བ་དང་ ཕྲག་དོག་ཉུང་སུ་འབྱུངམ་ཨིན། ཡིག་རྒྱུགས་ནང་གི་ མི་དེ་བཟུམ་ ལཱ་དང་གཡོག་ ཐོབ་སྟེ་ སེམས་དགའ་ ལུས་སྐྱིད་ཀྱི་ཐོག་ལས་ སྡོད་ཚུགས།', null, '[{"point": "འཛུམ་མདངས་དང་ ཁ་ཧནམ་ - མི་གཞན་གྱི་ དགའ་ཚོར་དང་ ཡིད་ཆེས་ཐོབ། འབྲེལ་བ་ལེགས།", "marks": 2}, {"point": "མནོ་བསམ་ལེགས་ཤོམ་ - སེམས་ཞི་བདེ། ལཱ་དང་ གོ་སྐབས་ཐོབ། (ཡིག་རྒྱུགས་ནང་གི་ མི་དེ་བཟུམ)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2022, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2022-cp', 2, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.0, 2 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཀ) ༣) སེམས་ནི་ཆུ་དང་ས་དང་རྡོ་བ་ལ། །རི་མོ་བྲིས་པ་དེ་འདྲར་རིག་པར་བགྱི། །དེའི་ནང་ཉོན་མོངས་ཅན་ལ་དང་པོ་ནི། །མཆོག་སྟེ་ཆོས་འདོད་རྣམས་ལ་མཐའ་མ་ལགས། །ཟེར་མི་ཚིགས་བཅད་དེ་ནང་ ཉོན་མོངས་པའི་སེམས་འཆརཝ་ད་ ག་ཅི་གུར་རི་མོ་བྲིས་བྲིསཝ་བཟུམ་སྦེ་བརྩི་དགོ་ཟེརཝ་སྨོ? ག་ཅི་སྦེ་ཨིན་ན? (སྐུགས་ 4)', 'ཉོན་མོངས་པའི་ སེམས་འཆརཝ་ད་ ཆུ་གུར་ རི་མོ་བྲིས་བྲིསཝ་བཟུམ་སྦེ་ བརྩི་དགོ་ཟེརཝ་ཨིན། ག་ཅི་སྦེ་ཟེར་བ་ཅིན་ ཆུ་གུ་ཡི་ རི་མོ་འདི་ བྲིས་དོ་ར་ ཡལ་འགྱོཝ་བཟུམ་ ཁྲོ་བ་ འདོད་ཆགས་ ཕྲག་དོག་ཚུ་ ཡང་ སེམས་ནང་ མ་བཞག་པར་ དེ་འཕྲལ་ལས་ སྤང་དགོཔ་ཨིན། ཆོས་དང་ མནོ་བསམ་ལེགས་ཤོམ་ཚུ་ཡང་ རྡོ་གུ་ཡི་ རི་མོ་བཟུམ་སྦེ་ ཡུན་རིངམ་ བཞག་དགོ།', null, '[{"point": "ཆུ་གུར་ རི་མོ་བྲིས་བྲིསཝ་བཟུམ།", "marks": 2}, {"point": "རྒྱུ་མཚན་ - ཆུ་གུ་ཡི་རི་མོ་ དེ་འཕྲལ་ལས་ཡལཝ་བཟུམ་ ཉོན་མོངས་ དེ་འཕྲལ་སྤང་དགོ། མནོ་བསམ་ལེགས་ཤོམ་ཚུ་ རྡོའི་གུ་བཟུམ་ ཡུན་རིངམ་བཞག།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2022, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2022-cp', 3, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.0, 2 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཀ) ༤) འཁོར་བ་སྡུག་བསྔལ་གྱི་རྒྱ་མཚོ། ཟེརཝ་ད་ དོན་དག་ངོ་མ་ག་ཅི་ལུ་གོཝ་སྨོ? དཔེ་ག་ཅི་ལུ་བཞག་ནུག? (སྐུགས་ 4)', 'འཁོར་བ་ཟེར་མི་འདི་ སེམས་ཅན་ཚུ་ ལས་ཀྱི་དབང་གིས་ སྐྱེ་ཤི་ཡང་ཡང་ འཁོར་བའི་ ཡུལ་ཨིན། དེ་ནང་ སྐྱེ་བ་ རྒ་བ་ ན་བ་ འཆི་བ་ལ་སོགས་པའི་ སྡུག་བསྔལ་ མཐའ་མེད་ཡོདཔ་ལས་ དཔེ་ རྒྱ་མཚོ་ལུ་ བཞག་ཡོདཔ་ཨིན། རྒྱ་མཚོ་ ཆེ་ཏོག་ཏོ་ མཐའ་མེད་ ཐོན་ནི་དཀའ་བ་བཟུམ་ འཁོར་བ་ལས་ ཐར་ནི་ཡང་ དཀའཝ་ཨིན།', null, '[{"point": "དོན་དག - འཁོར་བ་ (སྐྱེ་ཤི་འཁོར་བ) ནང་ སྐྱེ་རྒ་ན་འཆི་ལ་སོགས་པའི་ སྡུག་བསྔལ་ མཐའ་མེད།", "marks": 2}, {"point": "དཔེ - རྒྱ་མཚོ་ (ཆེ་ཏོག་ཏོ་ མཐའ་མེད་ ཐོན་ནི་དཀའ་བ)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2022, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2022-cp', 4, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.0, 2 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཀ) ༥) ངས་ནི་ཁྱོད་ལ་ཐར་པའི་ལམ་སྟོན་བགྱི། །ཐར་པ་རང་ལ་རག་ལས་ཤེས་པར་བྱ། །ཟེར་མི་དེའི་འགྲེལ་བཤད་ཅིག་རྫོང་ཁའི་ནང་བྲིས། (སྐུགས་ 4)', 'སངས་རྒྱས་ཀྱིས་ ཁྱོད་ལུ་ ཐར་པའི་ལམ་ སྟོན་གནང་འོང་། ཨིན་རུང་ ཐར་པ་ཐོབ་ནི་འདི་ ཁྱོད་རའི་ ལག་ལེན་ལུ་ རག་ལསཔ་ཨིན་ཟེར་ཤེས་དགོ་ཟེར་ གསུངས་ཡོདཔ་ཨིན། ཡིག་རྒྱུགས་ནང་ ལྟོཝ་བཀྱེསཔ་ད་ རོགས་ཀྱིས་ ཟ་རུང་ རང་ཕོཝ་ མི་འགྲང་དོ་བཟུམ་ ལམ་སྟོན་ཐོབ་རུང་ རང་གིས་ ལག་ལེན་མ་འཐབ་པ་ཅིན་ ཐར་པ་ མི་ཐོབ།', null, '[{"point": "སངས་རྒྱས་ཀྱིས་ ཐར་པའི་ལམ་ (ཆོས) རྐྱངམ་ཅིག་སྟོན་ཚུགས།", "marks": 2}, {"point": "ཐར་པ་ཐོབ་ནི་འདི་ རང་གི་ ལག་ལེན་ལུ་ རག་ལསཔ། (ཡིག་རྒྱུགས་ནང་གི་ ལྟོ་དཔེ)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2022, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2022-cp', 5, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.0, 2 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཁ) འོག་གི་དྲི་བ་རེ་ལུ་ ལན་ ཀ་ ཁ་ ག་ ང་ སྦེ་བཞི་རེ་ཡོད་ས་ལས་ ལན་ངོ་མ་ག་ཨིན་མི་འདི་གདམ་ཁ་རྐྱབ། (སྐུགས་ ༥x༡=༥)
༡) (New question) ཡིག་རྒྱུགས་དང་འཁྲིལ་བ་ཅིན་ མི་དེ་ སྤྱང་ཀ་ཅིག་སྦེ་ སྐྱེ་མི་འདི་ ག་ཅི་ལས་བརྟེན་ཨིན་ན? ཀ ཚེ་ད་རེས་ ལཱ་མ་འབད་བ་ལས། ཁ སྐྱེ་བ་ཧེ་མ་ སྦྱིན་པ་མ་བཏང་བ་ལས། ག ཕ་མ་ སྤྱང་ཀ་ཨིན་པ་ལས། ང ཆོས་མ་ཤེས་པ་ལས།
༢) གདོང་གུར་འཛུམ་གྱི་རྒྱན་ཆ་བཏགས། ཟེར་མི་འདི། ཀ གདོང་འཛུམ་མདངས་ཤིག་ཤི་སྦེ་སྡོད་པའི་བློ་ཨིན། ཁ གདོང་སྐྱོམོ་མདོག་ཤིག་ཤི་སྦེ་སྡོད་པའི་བློ་ཨིན། ག གདོང་འཕྲུལ་སྐོར་ཤིག་ཤི་སྦེ་སྡོད་པའི་བློ་ཨིན། ང གདོང་གནག་ལོང་ལོ་སྦེ་སྡོད་པའི་བློ་ཨིན།
༣) (New question) སངས་རྒྱས་ཀྱིས་ རྒྱུ་ནོར་མེད་རུང་ གཏང་ཚུགས་པའི་ སྦྱིན་པ་ ག་ཅི་ར་ གསུངས་ཡི? ཀ དངུལ་དང་ ཟས། ཁ ལུས་ངག་ཡིད་གསུམ་གྱི་ སྦྱིན་པ་ (འཛུམ་མདངས། ཁ་ཧནམ། མནོ་བསམ་བཟང་པོ)། ག གྱོན་ཆས་དང་ ཁྱིམ། ང ལཱ་དང་ གླ་ཆ།
༤) (New question) ལ་ཕུག་གི་སོན་ས་ཁར་བཏབ་སྟེ་ ཀེ་བ་ཚོ་བཅུག་ཟེར་ མནོ་སྡོད་པའི་ དཔེ་གིས་ ག་ཅི་སྟོནམ་སྨོ? ཀ རྒྱུ་མ་བསགས་པར་ འབྲས་བུ་ མི་འཐོབ། ཁ ཞིང་ལཱ་འདི་ དཀའཝ་ཨིན། ག ལ་ཕུག་ལས་ ཀེ་བ་ ཚོཝ་ཨིན། ང སྨོན་ལམ་རྐྱངམ་ཅིག་གིས་ ལང་།
༥) ཁ་ལས་གཏམ་གྱི་མེ་ཏོག་ཤར། ཟེར་མི་འདི། ཀ ཁ་ལས་བློ་འཕྲུལ་སྐོར་ཤིག་ཤི་སྦེ་སླབ་ཟེར་བའི་དོན་དག་ཨིན་པས། ཁ ཁ་ལས་བློ་སེམས་ཁར་འབབ་ཏོག་ཏོ་སྦེ་སླབ་ཟེར་བའི་དོན་དག་ཨིན་པས། ག ཁ་ལས་བློ་ཧིང་ཁར་ཕོག་སི་སི་སྦེ་སླབ་ཟེར་བའི་དོན་དག་ཨིན་པས། ང ཁ་ལས་བློ་དཔའ་མདོག་ཤིག་ཤི་སྦེ་སླབ་ཟེར་བའི་དོན་དག་ཨིན་པས། (སྐུགས་ 5)', '༡) ཁ  ༢) ཀ  ༣) ཁ  ༤) ཀ  ༥) ཁ', null, '[{"point": "༡) ཁ (new)", "marks": 1}, {"point": "༢) ཀ", "marks": 1}, {"point": "༣) ཁ (new)", "marks": 1}, {"point": "༤) ཀ (new)", "marks": 1}, {"point": "༥) ཁ", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2022, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2022-cp', 6, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 1.0, 3 from me_q where key = 'C6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ག) འོག་གི་མིང་ཚིག་ཚུ་གི་ དོན་དག་ཆ་འདྲཝ་ གོང་གི་ཡིག་རྒྱུགས་ནང་ལས་འཚོལ་ཏེ་བྲིས། (སྐུགས་ ༥x༡=༥)
༡) (New) དགའ་འཛུམ། ༢) (New) རོགས་རམ། ༣) (New) ཁ་ཟས། ༤) རིན་གོང་། ༥) མ་འདྲཝ། (སྐུགས་ 5)', '༡) འཛུམ་མདངས། ༢) ལྷང་། ༣) ལྟོ། ༤) གླ་ཆ། ༥) སྣ་ཚོགས། (Claude''s answers: check)', null, '[{"point": "༡) འཛུམ་མདངས། (new)", "marks": 1}, {"point": "༢) ལྷང་། (new)", "marks": 1}, {"point": "༣) ལྟོ། (new)", "marks": 1}, {"point": "༤) གླ་ཆ།", "marks": 1}, {"point": "༥) སྣ་ཚོགས།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2022, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2022-cp', 7, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 1.0, 3 from me_q where key = 'C7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ང) འོག་གི་ མིང་ཚིག་ཚུ་གི་ གོ་དོན་བྲིས། (སྐུགས་ ༥x༡=༥)
༡) ཚེ་སྟོད། ༢) ཐར་པ། ༣) འཁོར་བ། ༤) རྣམ་སྨིན། ༥) གླ་ཆ། (སྐུགས་ 5)', '༡) ཚེ་སྟོད་ - མི་ཚེ་གི་ སྔ་ཆ། ༢) ཐར་པ་ - འཁོར་བའི་ སྡུག་བསྔལ་ལས་ ཐར་བ། ༣) འཁོར་བ་ - སྐྱེ་ཤི་ ཡང་ཡང་ འཁོར་བའི་ ཡུལ། ༤) རྣམ་སྨིན་ - ལས་ཀྱི་ འབྲས་བུ་ སྨིན་པ། ༥) གླ་ཆ་ - ལཱ་གི་ རིན་དུ་ ཐོབ་པའི་ དངུལ།', null, '[{"point": "༡) ཚེ་སྟོད་ - མི་ཚེ་གི་ སྔ་ཆ་ (ན་གཞོན་གྱི་དུས)", "marks": 1}, {"point": "༢) ཐར་པ་ - འཁོར་བའི་ སྡུག་བསྔལ་ལས་ ཐར་བ", "marks": 1}, {"point": "༣) འཁོར་བ་ - སྐྱེ་ཤི་ ཡང་ཡང་ འཁོར་བའི་ ཡུལ", "marks": 1}, {"point": "༤) རྣམ་སྨིན་ - ལས་དགེ་སྡིག་གི་ འབྲས་བུ་ སྨིན་པ", "marks": 1}, {"point": "༥) གླ་ཆ་ - ལཱ་འབད་ཞིནམ་ལས་ ཐོབ་པའི་ དངུལ", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2022, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2022-cp', 8, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 1.0, 3 from me_q where key = 'C8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'translation', 'འོག་ལུ་ཨིང་སྐད་ནང་བཀོད་ཡོད་མི་འདི་ རྫོང་ཁའི་ཐོག་ལུ་སྐད་སྒྱུར་འབད། (སྐུགས་ ༡༥)

Advancing Gross National Happiness through a Holistic School Approach

 Schools are suggested to adopt a whole-school approach to transmit the inherent values and principles of Gross National Happiness. This approach demands the use of whole school behaviour starting with the school management and administration practices, morning assembly, classroom teaching, co-curricular activities, formal and non- formal student-teacher interactions. However, it is all the more important for teachers and principals to collectively realize that the sacred onus to make this possible through whatever specific innovative strategies that work best in their schools. It is also the responsibility of each of them to contribute equally rather than leaving it only to a few of the teachers.  The whole-school approach is suggested so that the elements of Gross National Happiness values and principles are imparted through the daily school activities until it becomes a culture for all schools. This strategy makes Educating for Gross National Happiness a responsibility of every individual in the school from the principal to the teachers, the support staff and the students. The members should practice and live by these inherent values and principles. This holistic approach encourages schools to take conscious and deliberate efforts to transmit the Gross National Happiness values and principles through broad dimensions: Leadership and management practices, Green School system (physical and psycho-social ambience), curriculum delivery (classroom teaching, holistic assessment system, co-curricular activities and school-community relationship.', 'ལན་གྱི་དཔེ།
སློབ་གྲྭ་ཆ་ཚང་གི་ ཐབས་ལམ་ཐོག་ལས་ རྒྱལ་ཡོངས་དགའ་སྐྱིད་ ཡར་དྲག་གཏང་ནི།
རྒྱལ་ཡོངས་དགའ་སྐྱིད་ཀྱི་ གཞི་རྩའི་ རིན་ཐང་དང་ གཞི་རྩ་ཚུ་ སྤེལ་ནིའི་དོན་ལུ་ སློབ་གྲྭ་ཚུ་གིས་ སློབ་གྲྭ་ཆ་ཚང་གི་ ཐབས་ལམ་ ལག་ལེན་འཐབ་དགོ་ཟེར་ བསམ་འཆར་བཀོད་ཡོདཔ་ཨིན། ཐབས་ལམ་འདི་གིས་ སློབ་གྲྭའི་ འཛིན་སྐྱོང་དང་ བདག་སྐྱོང་གི་ ལག་ལེན་ལས་ འགོ་བཙུགས་ཏེ་ སྔ་དྲོའི་འཛོམས་ སློབ་ཁང་ནང་གི་ སློབ་སྟོན་ ལས་རིམ་ཟུར་སྣོན་ སློབ་དཔོན་དང་ སློབ་ཕྲུག་བར་ན་ ལམ་ལུགས་དང་ ལམ་ལུགས་མིན་པའི་ འབྲེལ་བ་ཚུ་ཚུན་ སློབ་གྲྭ་ཆ་ཚང་གི་ སྤྱོད་ལམ་ ལག་ལེན་འཐབ་དགོཔ་ཨིན། ཨིན་རུང་ སློབ་དཔོན་དང་ སློབ་དཔོན་འགོ་དཔོན་ཚུ་གིས་ རང་སོའི་ སློབ་གྲྭ་ནང་ ཕན་ཐོགས་ཆེ་བའི་ གསར་བཏོད་ཀྱི་ ཐབས་བྱུས་ ག་ཅི་ཨིན་རུང་ ལག་ལེན་འཐབ་སྟེ་ འདི་ མངོན་གྱུར་བཟོ་ནིའི་ འགན་ཁུར་ དམ་པ་ ཁོང་ག་ར་ལུ་ཡོདཔ་ མཉམ་རུབ་ཐོག་ལས་ ཧ་གོ་དགོཔ་འདི་ ལྷག་པར་ གལ་ཆེ། སློབ་དཔོན་ ཁ་ཙང་ཅིག་ལུ་ རྐྱངམ་ཅིག་ བཞག་ནི་མེན་པར་ ཁོང་རེ་རེ་གིས་ འདྲ་མཉམ་སྦེ་ ཞལ་འདེབས་ཕུལ་ནི་ཡང་ ཁོང་གི་འགན་ཁུར་ཨིན།
སློབ་གྲྭ་ཆ་ཚང་གི་ ཐབས་ལམ་འདི་ རྒྱལ་ཡོངས་དགའ་སྐྱིད་ཀྱི་ རིན་ཐང་དང་ གཞི་རྩ་ཚུ་ སློབ་གྲྭའི་ ཉིན་བསར་གྱི་ ལཱ་ཚུ་ཐོག་ལས་ སློབ་གྲྭ་ག་ར་གི་ ལམ་ལུགས་ཅིག་ མ་ཆགས་ཚུན་ཚོད་ སྤེལ་ནིའི་དོན་ལུ་ བསམ་འཆར་བཀོད་ཡོདཔ་ཨིན། ཐབས་བྱུས་འདི་གིས་ རྒྱལ་ཡོངས་དགའ་སྐྱིད་ཀྱི་དོན་ལུ་ ཤེས་རིག་འདི་ སློབ་དཔོན་འགོ་དཔོན་ལས་ སློབ་དཔོན་ རྒྱབ་སྐྱོར་ལས་བྱེད་ དེ་ལས་ སློབ་ཕྲུག་ཚུན་ སློབ་གྲྭའི་ མི་ངོ་ག་ར་གི་ འགན་ཁུར་བཟོཝ་ཨིན། འཐུས་མི་ཚུ་གིས་ གཞི་རྩའི་ རིན་ཐང་དང་ གཞི་རྩ་ཚུ་ ལག་ལེན་འཐབ་སྟེ་ དེ་དང་འཁྲིལ་ཏེ་ འཚོ་བ་སྐྱེལ་དགོ། ཆ་ཚང་གི་ ཐབས་ལམ་འདི་གིས་ སློབ་གྲྭ་ཚུ་ལུ་ རྒྱལ་ཡོངས་དགའ་སྐྱིད་ཀྱི་ རིན་ཐང་དང་ གཞི་རྩ་ཚུ་ ཁྱབ་ཚད་ཆེ་བའི་ ཁྱབ་ཁོངས་ - འགོ་འདྲེན་དང་ འཛིན་སྐྱོང་གི་ ལག་ལེན། ལྗང་ཁུ་སློབ་གྲྭའི་ རིམ་ལུགས་ (ཕྱི་ཁའི་ མཐའ་འཁོར་དང་ སེམས་ཁམས་སྤྱི་ཚོགས་ཀྱི་ མཐའ་འཁོར)། སློབ་རིམ་ (སློབ་ཁང་གི་ སློབ་སྟོན། ཆ་ཚང་གི་ སྐུགས་བརྟག་ རིམ་ལུགས། ལས་རིམ་ཟུར་སྣོན་ དེ་ལས་ སློབ་གྲྭ་དང་ མི་སྡེའི་ འབྲེལ་བ) ཚུ་ཐོག་ལས་ སྤེལ་ནིའི་དོན་ལུ་ ཤེས་བཞིན་དང་ དམིགས་བསལ་གྱི་ བརྩོན་ཤུགས་བསྐྱེད་ནི་ལུ་ སེམས་ཤུགས་བྱིནམ་ཨིན།', null, '[{"point": "མགོ་མིང་དང་ དོན་ཚན་དང་པ་ - སློབ་གྲྭ་ཆ་ཚང་གི་ཐབས་ལམ་ (whole-school approach) ལག་ལེན། འཛིན་སྐྱོང་ སྔ་དྲོའི་འཛོམས་ སློབ་ཁང་ ལས་རིམ་ཟུར་སྣོན་ སློབ་དཔོན་སློབ་ཕྲུག་གི་ འབྲེལ་བ། སློབ་དཔོན་དང་ སློབ་དཔོན་འགོ་དཔོན་ག་ར་གི་ འགན་ཁུར།", "marks": 6}, {"point": "དོན་ཚན་གཉིས་པ་ - ཉིན་བསར་གྱི་ ལཱ་ཚུ་ནང་ རྒྱལ་ཡོངས་དགའ་སྐྱིད་ཀྱི་ གཞི་རྩ་ སྤེལ་ཏེ་ ལམ་ལུགས་ཅིག་བཟོ་ནི། སློབ་གྲྭའི་ ག་ར་གི་ འགན་ཁུར། འགོ་འདྲེན་དང་འཛིན་སྐྱོང་། ལྗང་ཁུ་སློབ་གྲྭ། སློབ་རིམ་ (སློབ་ཁང་ སྐུགས་བརྟག་ ལས་རིམ་ཟུར་སྣོན་ མི་སྡེ་དང་ འབྲེལ་བ)", "marks": 7}, {"point": "ཚིག་སྦྱོར་དང་ ཡིག་སྦྱོར་ ངེས་བདེན།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'translation'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2022, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'T1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'T1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 8.5, 1 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 4.5, 2 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 2.0, 3 from me_q where key = 'T1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '(New question) ཞེ་ས་ ཕྱག། ཟེར་མི་འདི་ ཐ་མལ་གྱི་ཚིག་ ག་འདི་གི་ ཞེ་ས་སྨོ?', null, 'ལགཔ་ - ཕྱག། (རྐངམ་ - ཞབས། མགོ་ - དབུ། མིག་ - སྤྱན།)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'K2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མིག།', false, 1), ('B', 'རྐངམ།', false, 2), ('C', 'མགོ།', false, 3), ('D', 'ལགཔ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'K2';
commit;

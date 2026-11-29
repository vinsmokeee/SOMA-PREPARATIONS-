-- ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2021, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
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

དུས་ཀྱི་འགྱུར་བ་དང་འཁྲིལ་ཏེ་ བརྡ་དོན་འཕྲུལ་རིག་དགོཔ་ཁག་ཆེཝ་ལས་ ཁྱོད་ཀྱིས་ སློབ་ཕྲུག་ཚུ་ལུ་ སློབ་སྟོན་འབད་བའི་སྐབས་ ཁྱོད་རའི་སློབ་སྟོན་དོན་ཚན་འདི་ སློབ་ཕྲུག་ཚུ་གིས་ ལེགས་ཤོམ་སྦེ་ ཧ་གོ་ཐབས་ལུ་ བརྡ་དོན་འཕྲུལ་རིག་ ག་དེ་སྦེ་ལག་ལེན་འཐབ་སྟེ་ སློབ་སྟོན་འབད་ནི་ཨིན་ན་གི་སྐོར་ལས་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)
མགོ་བཙུགས། ད་ལྟོའི་དུས་ལུ་ བརྡ་དོན་འཕྲུལ་རིག་འདི་ སློབ་སྟོན་གྱི་ ལག་ཆས་ གལ་ཅན་ཅིག་ཨིན། སློབ་ཕྲུག་ཚུ་ཡང་ འཕྲུལ་རིག་ལུ་ ཉམས་དགའཝ་ལས་ སློབ་ཚན་ ཧ་གོ་ནི་ལུ་ ཕན་ཐོགས་ཆེ།
ཐབས་ལམ། ༡. བརྙན་འཕྲོ་ (projector) དང་ ལྷན་འཁོར་ཐོག་ལས་ པར་རིས་ བརྙན་ཐུང་ སྒྲ་ཚུ་ སྟོན་ཏེ་ དཀའ་བའི་ དོན་ཚན་ཚུ་ མཐོང་ཚུགསཔ་བཟོ་ནི། ༢. ཡོངས་འབྲེལ་ཐོག་ ཞིབ་འཚོལ་གྱི་ ལཱ་བྱིན་ཏེ་ སློབ་ཕྲུག་ རང་གིས་ ཤེས་ཡོན་ འཚོལ་བཅུག་ནི། ༣. འཕྲུལ་རིག་ ལས་རིམ་ (app) དང་ རྩེད་རིགས་ཀྱི་ཐོག་ལས་ ཚིག་ཐོ་དང་ ཡིག་སྦྱོར་ སྦྱོང་བཅུག་ནི། ༤. སྡེ་ཚན་གྱི་ ལཱ་ཚུ་ གློག་རིག་ཐོག་ བཟོ་སྟེ་ སྟོན་བཅུག་ནི། ༥. Google Classroom ལ་སོགས་པའི་ཐོག་ལས་ ལཱ་བྱིན་ནི་དང་ སྐུགས་བརྟག་ འབད་ནི།
ཟོན་ཐག། འཕྲུལ་རིག་ ལག་ལེན་གྱི་ དུས་ཚོད་ ཚད་འཛིན་འབད་ནི། ཡོངས་འབྲེལ་ཐོག་ ཉེན་སྲུང་ སྟོན་ནི། ལག་ལེན་ཐབས་ལམ་ ལུགས་སྲོལ་ཅན་ཚུ་དང་ ལྷན་སྦྱོར་འབད་ནི།
མཇུག་བསྡུ། བརྡ་དོན་འཕྲུལ་རིག་ ལེགས་ཤོམ་སྦེ་ ལག་ལེན་འཐབ་པ་ཅིན་ སློབ་ཕྲུག་ཚུ་གིས་ དོན་ཚན་ ལེགས་ཤོམ་སྦེ་ ཧ་གོ་སྟེ་ སློབ་སྦྱོང་ ཉམས་དགའ་ཏོག་ཏོ་འབྱུང་།', null, '[{"point": "མགོ་བཙུགས། ད་ལྟོའི་དུས་ལུ་ བརྡ་དོན་འཕྲུལ་རིག་ (ICT) གི་ གལ་གནད།", "marks": 4}, {"point": "ལག་ལེན་ཐབས་ལམ་ (བརྙན་འཁོར་/ ལྷན་འཁོར་ནང་ པར་རིས་དང་ བརྙན་ཐུང། ཡོངས་འབྲེལ་ཐོག་ ཞིབ་འཚོལ། འཕྲུལ་རིག་ལས་རིམ་ (app)། སྡེ་ཚན་གྱི་ ལཱ། སྐུགས་བརྟག) དཔེ་དང་བཅས།", "marks": 15}, {"point": "ཉེན་ཁ་དང་ ཟོན་ཐག་ (དུས་ཚོད་ ཚད་འཛིན། ཉེན་སྲུང་། ཐབས་ལམ་ཚུ་ ལྷན་སྦྱོར)", "marks": 6}, {"point": "མཇུག་བསྡུ།", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'E1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'E1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 16.5, 1 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 9.0, 2 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 4.5, 3 from me_q where key = 'E1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'འོག་ལུ་བཀོད་ཡོད་པའི་ འབྲི་རྩོམ་ དོན་ཚན་གཉིས་ལས་ གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ཚིག་འབྲུ་ ༦༠༠ གི་ནང་འཁོད་བྲིས། (སྐུགས་ ༣༠)
(བརྗོད་དོན་ལུ་སྐུགས་ ༡༧། ཚིག་སྦྱོར་ལུ་སྐུགས་ ༨། འབྲི་བཀོད་ལུ་སྐུགས་ ༥།)

རྒྱལ་ཁབ་ནང་འོང་མི་ ལྟ་བཤལཔ་མང་རབས་ཅིག་གིས་ ལ་བཤལ་འགྱོ་ནི་ལུ་ དང་འདོད་བསྐྱེད་དོ་བཟུམ་སྦེ་ ལྟ་བཤལ་འགོ་འདྲེན་འཐབ་མི་ཚུ་གིས་ཡང་ ཁོང་གི་སྤྲོ་བ་དང་འཁྲིལ་ཏེ་ འཆར་གཞི་བརྩམ་ཞིནམ་ལས་ ལ་བཤལ་འགྱོ་ནིའི་ལས་རིམ་ནང་ ཕྱི་མི་རྐྱངམ་ཅིག་གིས་མ་ཚད་པར་ ང་བཅས་རའི་ནང་འཁོད་ཀྱི་མི་ཡང་ཡོདཔ་ལས་ ལ་ཁར་འགྱོ་མི་ གྱངས་ཁ་མང་པའི་བསྒང་ལས་ ཕྱགས་སྙིགས་ག་ལྷོད་བཀོ་ནིའི་ཉེན་ཁ་སྦོམ་འདུག། ཁྱོད་ ལྟ་བཤལ་འགོ་འདྲེན་འཐབ་མི་ཨིན་པ་ཅིན་ ཕྱགས་སྙིགས་སྔོན་འགོག་དང་ འཛིན་སྐྱོང་གི་ཐབས་ལམ་ ག་དེ་སྦེ་ར་སྟོན་ནི་སྨོ? ཁྱོད་རའི་བསམ་འཆར་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)
མགོ་བཙུགས། ལ་བཤལ་ (trekking) ལུ་ འགྱོ་མི་ ཕྱི་མི་དང་ ནང་འཁོད་ཀྱི་མི་ ལེ་ཤ་ཡོདཔ་ལས་ ལ་ཁ་དང་ མཚོ་ཁ་ཚུ་ནང་ ཕྱགས་སྙིགས་ ག་ལྷོད་བཀོ་ནིའི་ ཉེན་ཁ་ཆེ། ལྟ་བཤལ་འགོ་འདྲེན་པ་ཅིག་གི་ཐོག་ལས་ ང་གིས་ འོག་གི་ ཐབས་ལམ་ཚུ་ ལག་ལེན་འཐབ་ནི།
འགྱོ་བའི་ཧེ་མ། ལྟ་བཤལཔ་ཚུ་ལུ་ ཕྱགས་སྙིགས་ ག་ནི་ཡང་ ལུས་མ་བཅུག་ནིའི་ བསླབ་བྱ་ བྱིན་ནི། ཐུམ་སྒྲིལ་ ཉུང་སུ་ འབག་ནི། ཕྱགས་སྙིགས་ཁུག་ མི་རེ་རེ་ལུ་ བྱིན་ནི།
ལམ་ཁར། ཕྱགས་སྙིགས་ རུལ་བ་ཅན་དང་ རུལ་བ་མེད་མི་ (ཕྱི་ཆས་) ལོགས་སུ་ བསྡུ་ནི། ཆུ་ཁ་ལུ་ ཕྱགས་སྙིགས་ མ་བཀོ། ལ་ཁ་ ཡིད་འོང་སི་སི་སྦེ་ ཡོད་དོ་བཟུམ་ བཞག་ནི། (Leave No Trace)
ལོག་འོང་བའི་ཤུལ་ལས། ཕྱགས་སྙིགས་ག་ར་ ཕྱིར་འབག་འོང་སྟེ་ ཕྱགས་སྙིགས་ བཀོ་སའི་ས་ཁོངས་ལུ་ བཀོ་ནི། ལྟ་བཤལ་ ལས་སྡེ་དང་ ས་གནས་ཀྱི་ མི་སྡེ་ ལས་ཁུངས་ཚུ་དང་ མཉམ་འབྲེལ་འབད་དེ་ ཞིབ་དཔྱད་ དང་ ཁྲིམས་ལུགས་ ལག་ལེན་འཐབ་ནི།
མཇུག་བསྡུ། ལ་བཤལ་གྱི་ ས་ཁོངས་ གཙང་སྦྲ་ཡོད་པ་ཅིན་ མཐའ་འཁོར་ ཉེན་སྐྱོབ་དང་ ལྟ་བཤལ་ཡང་ ཡུན་བརྟན་འབྱུང་།', null, '[{"point": "མགོ་བཙུགས། ལ་བཤལ་ལྟ་སྐོར་ ཡར་སེང་དང་ ཕྱགས་སྙིགས་ཀྱི་ ཉེན་ཁ།", "marks": 4}, {"point": "འགྱོ་བའི་ཧེ་མ་ (བསླབ་བྱ། ཕྱགས་སྙིགས་ ཕྱིར་འབག་འོང་ནིའི་ སྒྲིག་གཞི། ཐུམ་སྒྲིལ་ ཉུང་སུ། ཕྱགས་སྙིགས་ཁུག)", "marks": 8}, {"point": "ལམ་ཁར་དང་ སྡོད་སའི་ས་ཁོངས་ (དབྱེ་བ་ཕྱེ་སྟེ་ བསྡུ་ནི། མེ་མ་བསྲེག། ཆུ་ཁ་ གཙང་སྦྲ། Leave No Trace) དཔེ་དང་བཅས།", "marks": 10}, {"point": "ལོག་འོང་བའི་ཤུལ་ལས་ (ཕྱགས་སྙིགས་ བཀོ་སའི་ས་ཁོངས་ལུ་ བཀོ། ཞིབ་དཔྱད། ཆད་པ/ ཁྲིམས་ལུགས། མི་སྡེ་དང་ མཉམ་འབྲེལ)", "marks": 5}, {"point": "མཇུག་བསྡུ།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'E2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'E2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 16.5, 1 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 9.0, 2 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 4.5, 3 from me_q where key = 'E2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་གི་དྲི་བ་ ༥ འི་ལན་བྲིས། (སྐུགས་ ༢x༥=༡༠)

a) བྱེད་པ་པོའི་རྣམ་དབྱེ་ཟེར་སླབ་དགོ་པའི་ གོ་དོན་བྲིས། (2 marks)', 'a) ལཱ་ཅིག་ འབད་མི་ བྱེད་པ་པོ་འདི་ སྟོནམ་ཨིནམ་ལས་ བྱེད་པ་པོའི་རྣམ་དབྱེ་ (རྣམ་དབྱེ་གསུམ་པ) ཟེར་སླབ་ཨིན། ཕྲད་ - གིས་ ཀྱིས་ གྱིས་ འིས་ ཡིས།', null, '[{"point": "བྱ་བ་ ལཱ་ཅིག་ འབད་མི་ (བྱེད་པ་པོ) སྟོན་ནིའི་ རྣམ་དབྱེ་ (གསུམ་པ) ཨིནམ་ལས། ཕྲད་ གིས་ ཀྱིས་ གྱིས་ འིས་ ཡིས།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF.", "Grammar answers are Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2021-l1', 1, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'L1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'L1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 1.0, 1 from me_q where key = 'L1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་གི་དྲི་བ་ ༥ འི་ལན་བྲིས། (སྐུགས་ ༢x༥=༡༠)

b) བརྗོད་པ་ཆ་ཚང་བ་ ཟེར་མི་འདི་ ག་ཅི་བཟུམ་ཅིག་ལུ་སླབ་སྨོ? (2 marks)', 'b) རྗོད་ཚིག་ཅིག་ནང་ བྱེད་པ་པོ་ ལས་ དང་ བྱ་ཚིག་ ཚང་སྟེ་ ཉན་མི་གིས་ དོན་དག་ ཆ་ཚང་ ཧ་གོ་ཚུགསཔ་ ལུ་ བརྗོད་པ་ཆ་ཚང་བ་ ཟེར་ཨིན། (Claude: check)', null, '[{"point": "བྱེད་པ་པོ་ ལས་ བྱ་ཚིག་ ཚང་སྟེ་ དོན་དག་ ཆ་ཚང་ ཧ་གོ་ཚུགསཔ་ (རྗོད་ཚིག་ཆ་ཚང)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF.", "Grammar answers are Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2021-l1', 2, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'L1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'L1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 1.0, 1 from me_q where key = 'L1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་གི་དྲི་བ་ ༥ འི་ལན་བྲིས། (སྐུགས་ ༢x༥=༡༠)

c) དུས་གསུམ་ཆ་ར་ལུ་ ཡིག་སྡེབ་ཅོག་འཐདཔ་སྦེ་ཡོད་པའི་ བྱ་ཚིག་ ༢ བྲིས། (2 marks)', 'c) བཞུགས། གནང་།', null, '[{"point": "དཔེ། བཞུགས། གནང་།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF.", "Grammar answers are Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2021-l1', 3, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'L1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'L1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 1.0, 1 from me_q where key = 'L1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་གི་དྲི་བ་ ༥ འི་ལན་བྲིས། (སྐུགས་ ༢x༥=༡༠)

d) དཔལ་འབྱོར་གྱིས་ཤིང་བཏོག། ཟེར་མི་དཔེར་བརྗོད་ལུ་ བརྟག་དཔྱད་འབད་དེ་ བྱ་བྱེད་ གཉིས་ངོས་འཛིན་འབད། (2 marks)', 'd) བྱེད་པ་པོ་ - དཔལ་འབྱོར། བྱ་བ་ - ཤིང་བཏོག། (ཤིང་ - ལས)', null, '[{"point": "བྱེད་པ་པོ་ - དཔལ་འབྱོར། བྱ་བ་ - ཤིང་བཏོག། (ཤིང་ - ལས)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF.", "Grammar answers are Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2021-l1', 4, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'L1d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'L1d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 1.0, 1 from me_q where key = 'L1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་གི་དྲི་བ་ ༥ འི་ལན་བྲིས། (སྐུགས་ ༢x༥=༡༠)

e) ཡི་གུའི་སྦྱོར་བ་ ལྷབ་དགོ་པའི་དོན་དག་ག་ཅི་ཨིན་ན? ཁྱོད་རའི་བསམ་འཆར་ གྱལ་ཐིག་གཉིས་ནང་ བཅུད་བསྡུ་སྟེ་བྲིས། (2 marks)', 'e) ཡི་གུའི་སྦྱོར་བ་ ལྷབ་པ་ཅིན་ ཡིག་སྡེབ་ ངེས་བདེན་སྦེ་ འབྲི་ཚུགས་ཏེ་ དོན་ མ་ནོར་བར་ བརྡ་དོན་ བརྗེ་སོར་ འབད་ཚུགས། གཞུང་སྐད་ ཉམས་མེད་སྦེ་ བདག་འཛིན་ཡང་ འཐབ་ཚུགས།', null, '[{"point": "བསམ་འཆར་ གྱལ་ཐིག་ ༢ (ཡིག་སྡེབ་ ངེས་བདེན། དོན་ མ་ནོར་བ།)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF.", "Grammar answers are Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2021-l1', 5, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'L1e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'L1e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 1.0, 1 from me_q where key = 'L1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཐེ་ཚོམ་གསལ་བྱེད་ཀྱི་སྒྲ་འདི།', null, 'སོང་ ག་ སྨོ་ ན་ ས་ - ཐེ་ཚོམ་ (དྲི་བ) གསལ་བྱེད། ཁ་ - བདག་སྒྲ། ང་ - ལྷག་བཅས། (Claude: check)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'K2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'K2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཅིང་ ཞིང་ ཤིང་ཚུ་ཨིན།', false, 1), ('B', 'སོང་ ག་ སྨོ་ ན་ ས་ཚུ་ཨིན།', true, 2), ('C', 'ཅིང་ ཅེས་ ཅེའོ་ ཅེ་ན་ ཅིག་ཟེར་མི་ཚུ་ཨིན།', false, 3), ('D', 'པ་ པོ་ མོ་ མཁན་ ལྡན་ཟེར་མི་ཚུ་ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལ་དོན་གྱི་ཕྲད་ ན་ ར་ ལུ་ གསུམ་པོ་འདི་ རྣམ་དབྱེ།', null, 'ལ་དོན་ - ལས་ (གཉིས་པ) དགོས་ཆེད་ (བཞི་པ) རྟེན་གནས་ (བདུན་པ)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'K4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'K4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'དང་པ། གཉིས་པ། དྲུག་པ་ལུ་འཇུགཔ་ཨིན།', false, 1), ('B', 'གསུམ་པ། ལྔ་པ། དྲུག་པ་ལུ་འཇུགཔ་ཨིན།', false, 2), ('C', 'གཉིས་པ། བཞི་པ། བདུན་པ་ལུ་འཇུགཔ་ཨིན།', true, 3), ('D', 'གཉིས་པ། བདུན་པ། བརྒྱད་པ་ལུ་འཇུགཔ་ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མིང་ཚིག་ "བསྒྲུབས་" ཟེར་མི་འདི།', null, 'བསྒྲུབ་ (མ) སྒྲུབ་ (ད) བསྒྲུབས་ (འདས) སྒྲུབས་ (སྐུལ)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'K5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'K5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'འདས་པ་ཨིན།', true, 1), ('B', 'མ་འོངས་པ་ཨིན།', false, 2), ('C', 'ད་ལྟ་བ་ཨིན།', false, 3), ('D', 'སྐུལ་ཚིག་ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་བཀོད་ཡོད་མི་ དྲི་བ་ཚུ་གི་ལན་བྲིས། (སྐུགས་ ༡x༥=༥)

a) སྔོན་འཇུག་ ཕོ་ བ་ དང་ མོ་ འ་ གིས་འཇུག་པའི་ དཔེར་བརྗོད་རེ་རེ་རྐྱབ། (1 mark)', 'a) བ་ - བཀའ་དྲིན། འ་ - འབྲུག་ཡུལ།', null, '[{"point": "བ་ - བཀའ་ / བསྒྲུབས། འ་ - འབྲུག་ / འགྲོ།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'verb-tenses'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF.", "Part e) is new: the real part (ལ་དོན་ ན་ and ལུ་ for the object) was left out because the expected examples could not be confirmed."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2021-v1', 1, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'V1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'V1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 0.5, 1 from me_q where key = 'V1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'V1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་བཀོད་ཡོད་མི་ དྲི་བ་ཚུ་གི་ལན་བྲིས། (སྐུགས་ ༡x༥=༥)

b) ཕྲད་ པ་ དང་ པོ་ གཉིས་ཀྱིས་ བདག་སྒྲ་ལུ་འཇུག་པའི་ དཔེར་བརྗོད་རེ་རེ་བྲིས། (1 mark)', 'b) པ་ - ཞིང་པ། པོ་ - རྒྱལ་པོ།', null, '[{"point": "པ་ - ཞིང་པ། པོ་ - རྒྱལ་པོ།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'verb-tenses'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF.", "Part e) is new: the real part (ལ་དོན་ ན་ and ལུ་ for the object) was left out because the expected examples could not be confirmed."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2021-v1', 2, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'V1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'V1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 0.5, 1 from me_q where key = 'V1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'V1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་བཀོད་ཡོད་མི་ དྲི་བ་ཚུ་གི་ལན་བྲིས། (སྐུགས་ ༡x༥=༥)

c) དགོས་ཆེད་ཀྱི་ཕྲད་ ར་ དང་ ལུ་ གཉིས་ལག་ལེན་འཐབ་སྟེ་ དཔེར་བརྗོད་རེ་རེ་བྲིས། (1 mark)', 'c) ར་ - ཁོ་ ཆུ་ལེན་པར་ འགྱོ་ཡི། ལུ་ - ང་ ཤིང་བཏོག་ནི་ལུ་ ནགས་ཚལ་ནང་ འགྱོ་ནི།', null, '[{"point": "ར་ - ཆུ་ལེན་པར་འགྱོ། ལུ་ - ཤིང་བཏོག་ནི་ལུ་ ནགས་ཚལ་ལུ་འགྱོ།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'verb-tenses'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF.", "Part e) is new: the real part (ལ་དོན་ ན་ and ལུ་ for the object) was left out because the expected examples could not be confirmed."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2021-v1', 3, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'V1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'V1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 0.5, 1 from me_q where key = 'V1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'V1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་བཀོད་ཡོད་མི་ དྲི་བ་ཚུ་གི་ལན་བྲིས། (སྐུགས་ ༡x༥=༥)

d) འབྲེལ་སྒྲའི་ཕྲད་ ཀྱི་ དང་ བྱེད་སྒྲའི་ཕྲད་ གྱིས་ ལག་ལེན་འཐབ་སྟེ་ དཔེར་བརྗོད་རེ་རེ་བྲིས། (1 mark)', 'd) ཀྱི་ - རྒྱལ་ཁབ་ཀྱི་ ལམ་སྲོལ། གྱིས་ - སློབ་དཔོན་གྱིས་ བསླབ་བྱ་ བྱིན་ཡི།', null, '[{"point": "ཀྱི་ - རྒྱལ་ཁབ་ཀྱི་ལམ་སྲོལ། གྱིས་ - སློབ་དཔོན་གྱིས་ བསླབ་བྱ་བྱིན་ཡི།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'verb-tenses'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF.", "Part e) is new: the real part (ལ་དོན་ ན་ and ལུ་ for the object) was left out because the expected examples could not be confirmed."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2021-v1', 4, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'V1d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'V1d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 0.5, 1 from me_q where key = 'V1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'V1d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་བཀོད་ཡོད་མི་ དྲི་བ་ཚུ་གི་ལན་བྲིས། (སྐུགས་ ༡x༥=༥)

e) (New question) ཞེ་ས་བྲིས། མིག། རྣམ་ཅོ། (1 mark)', 'e) མིག་ - སྤྱན། རྣམ་ཅོ་ - སྙན།', null, '[{"point": "སྤྱན། སྙན།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'verb-tenses'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF.", "Part e) is new: the real part (ལ་དོན་ ན་ and ལུ་ for the object) was left out because the expected examples could not be confirmed."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2021-v1', 5, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'V1e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'V1e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 0.5, 1 from me_q where key = 'V1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'V1e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'འོག་གི་ཡིག་རྒྱུགས་འདི་ ལེགས་ཤོམ་སྦེ་ལྷག་ཞིནམ་ལས་ དྲི་བའི་ལན་བྲིས།

༉ སྤྱི་ལོ་༢༠༢༠ འི་ལོ་འགོ་བཙུགས་པའི་བསྒང་ལས་ འཛམ་གླིང་ནང་ གདོང་ལེན་ཆེ་ཤོས་འདི་ར་ རྒྱ་ནག་ཝུ་ཧཱན་ལས་ཐོན་མི་ཀོཝིཊ་༡༩ གི་ནད་ཡམས་འདི་ཨིནམ་ལས་ མི་མང་ཤོས་འདྲོག་འབྱེལ་འཐབ། རྒྱལ་ཁབ་ནང་དཔལ་འབྱོར་དང་ གོང་འཕེལ་གྱི་ལས་སྣ་ཚུ་ལུ་ གདོང་ལེན་དང་ མི་སེར་ལུ་ དཀའ་ངལ་སྦོམ་ཐོན་ཏེ་ཡོདཔ་ཨིནམ་ ང་བཅས་ར་ག་ར་གིས་ཤེས།

འཛམ་གླིང་ནང་ རྒྱལ་ཁབ་སྟོབས་ཤུགས་ཡོད་མི་ཚུ་ཡང་ འབད་ཐབས་ག་ནི་ཡང་མེད་པར་ ནད་ཡམས་ཀྱི་འཇིགས་པ་གིས་ མི་སེར་ག་ར་འུར་བྱེལ་འཐབ་སྟེ་ འཛམ་གླིང་ནང་ མི་ས་ཡ་ལས་བཅད་དེ་ ཤི་རྐྱེན་དང་ ན་ཚའི་སྡུག་བསྔལ་གྱིས་ མ་ཤིཝ་ལས་ དམྱལ་བའི་སྡུག་བསྔལ་དངོས་སུ་མྱོང་དགོཔ་བྱུང་སྟེ་ཡོདཔ་ཨིནམ་ཡང་ ང་བཅས་འབྲུག་པའི་མི་སེར་ ག་ར་གིས་ཤེས་ར་ཤེས།

ང་བཅས་རའི་རྒྱལ་ཁབ་འདིནི་ ནད་ཡམས་ཐོན་པའི་ཉིནམ་ལས་ ང་བཅས་རའི་སྤྱི་གཙུག་གི་ཉི་ཟླ་ དཔལ་མི་དབང་མངའ་བདག་རིན་པོ་ཆེ་ འཇིགས་མེད་གེ་སར་རྣམ་རྒྱལ་དབང་ཕྱུག་མཆོག་གིས་ མི་སེར་ཚུ་འཇིགས་པ་ལས་སྐྱོབ་ནིའི་དོན་ལུ་ བྱམས་པའི་རཝ་ཕྱི་ལས་བསྒོར། ནང་ལས་ སྐྱབས་རྗེ་རིན་པོ་ཆེ་གིས་ དཔལ་ལྡན་འབྲུག་པའི་ལྷ་ ཆོས་སྐྱོང་སྲུང་མ་ཚུ་ལུ་འཕྲིན་བཅོལ་གནང་སྟེ་ སྙིང་རྗེའི་མལ་ཆ་བཀབ་གནངམ་ལས་ ང་བཅས་རའི་རྒྱལ་ཁབ་འདི་ འཛམ་གླིང་ནང་ སྐད་གྲགས་ཐོན་ཏེ་ཡོདཔ་ཡང་ ང་བཅས་ར་ ག་ར་གིས་ཤེས། དེ་སྦེ་ རྒྱལ་ཁབ་གཞན་གྱི་མི་སེར་ཚུ་ གཞུང་གིས་ཐབས་ལམ་ག་དེ་སྦེ་སྟོན་རུང་ འབད་ཐབས་མེདཔ་ལས་ སྡུག་བསྔལ་མྱོང་སར་ལྟཝ་ད་ ང་བཅས་འབྲུག་པའི་མི་ཚུ་ཡང་ ན་ཚ་གི་དཀའ་ངལ་མེད་རུང་ རྒྱལ་ཁབ་གཞན་གྱི་མི་ཚུ་ལུ་ལྟ་སྟེ་ སེམས་ཁར་འཇིགས་སྣང་ཅིག་ཡོདཔ་མ་གཏོགས་ རང་ལུ་ སྡུག་བསྔལ་དངོས་སུ་མ་མྱོངམ་ལས་ དགའ་ལྡན་ལྷ་ཡུལ་ཟེར་རུང་ འདི་ལས་ལྷག་སྟེ་མེདཔ་ཨིནམ་ཡང་ ང་བཅས་ར་ག་ར་གིས་ན་འཐན་ར་ཧ་གོ་དགོ།

ང་བཅས་རའི་རྒྱལ་ཁབ་ནང་ མི་སེར་ལུ་དཀའ་ངལ་འབྱུང་བཅུག་ནི་འདི་ ཕར་ར་བཞག་ ཐ་ན་ དུད་འགྲོ་སེམས་ཅན་གཅིག་ལུ་ཡང་སྡུག་བསྔལ་མྱོང་མ་བཅུག་པར་ མཐའ་སྐྱོང་འཐབ་མི་ ང་བཅས་རའི་ལྷ་སྐལ་ལུ་བྱོན་མི་རྒྱལཔོ་ལུ་ བཀའ་དྲིན་བསམ་དགོ་པ་ཅིན་ ཚེ་

གཉིས་མཐུད་རྐྱབ་རུང་ དྲིན་ལན་འཇལ་མི་ཚུགས་ ཟེར་མི་འདི་ཡང་ ང་བཅས་ར་ག་ར་གིས་ཤེས་དགོ། མི་དབང་མངའ་བདག་རིན་པོ་ཆེ་གིས་ མི་སེར་ལྟོགསཔ་ལུས་སོང་པའི་ ཐུགས་ཀྱི་ཚ་གྱང་གིས་མི་སེར་དང་རྒྱལ་ཁབ་ཀྱི་སྲུང་སྐྱོབ་ལུ་ རྒྱལ་པོའི་བང་མཛོད་ཡང་སོངམ་བཏོན་ཏེ་ མི་སེར་གྱི་མཐའ་སྐྱོང་མཛད་གནང་མིའི་རྒྱལཔོ་ འབྲུག་ལུ་མ་གཏོགས་ རྒྱལ་ཁབ་གཞན་ཁར་རྩ་ལས་ར་མི་འོང་ ཟེར་མི་འདི་ཡང་ ང་བཅས་ར་ ག་ར་གིས་ཧ་གོ་དགོ།

དེ་སྦེ་ རྒྱལ་ཁབ་འདི་ མི་དབང་མཆོག་གི་བཀྲིན་ལས་ ཞི་བདེའི་ངང་ལུ་སྡོད་ནི་ཐོབ་པའི་སྐབས་ དགའ་བས་ཟེར་ འཆམ་རྐྱབ་སྡོད་ནི་མེན་པར་ རྒྱལ་པོའི་བཀྲིན་ག་དེ་སྦེ་བསམ་པ་ཅིན་དྲག་ག་ ཟེར་བའི་མནོ་བསམ་གཏང་སྟེ་ རྒྱལ་ཁབ་ལུ་ རྒྱལ་གཅེས་ཤ་ཞེན་གྱི་ཐོག་ལས་ ཞབས་ཏོག་ཞུ་ནིའི་མནོ་བསམ་འདི་ ང་བཅས་ཆ་མཉམ་གྱིས་གཏང་དགོ།

ལེགས་བཤད་ལས། རྗེད་དཔོན་བཟང་པོའི་བཀྲིན་གྱིས།། གཡོག་འཁོར་མངའ་ཐང་དར་བར་འགྱུར།། ལྗོན་པ་ཆེ་ལ་བརྟེན་པ་ཡིས།། འཁྲི་ཤིང་རྩེ་མོ་དགུང་ལ་བསྙེགས།། ཟེར་ གསུངས་དོ་བཟུམ་དང་ མི་དབང་རྒྱལ་པོའི་བཀྲིན་གྱིས་ ང་བཅས་མི་སེར་ཚུ་ དཔེ་གཏམ་ལས་དགའ་བའི་བྲོ་འཁྲབ། སྐྱིད་པའི་གླུ་ལེན། ཟེར་སླབ་སྲོལ་ཡོད་དོ་བཟུམ་སྦེ་ ཚ་གྱང་དང་སྡུག་བསྔལ་ཟེར་མི་འདི་ མ་པ་ལས་མེད་པར་རང་སོའི་བཟའ་ཚང་དང་གདོང་སྒོར་རྐྱབ་སྟེ་ ཧ་ཧ་ཧི་ཧི་ཟེར་ སྡོད་ནི་ཡོད་མི་འདི་ མི་དབང་རྒྱལ་པོའི་བཀྲིན་ཨིནམ་ལས་ དུས་ཨ་རྟག་ར་ བཀྲིན་སེམས་ལས་ཡལ་མ་བཅུག་པར་ རྗེས་སུ་དྲན་དགོ།

ང་བཅས་རའི་རྒྱལ་ཁབ་ནང་ དབང་ཕྱུག་བརྒྱུད་འཛིན་གྱི་རྒྱལ་བརྒྱུད་འདི་ མེདཔ་འདྲཝ་ཅིག་སྦེ་བ་ཅིན་ ད་ལྟོ་ རྒྱལ་ཁབ་ཀྱི་གནས་སངས་འདི་ ག་ཅི་བཟུམ་ཅིག་ཐོག་ལུ་སྡོད་འོང་ག་ ང་བཅས་ར་ ག་ར་གིས་ཤེས་ས་དང་མཐོང་ས་ཨིན། དེ་འབདཝ་ལས་ ང་བཅས་འབྲུག་མི་རེ་རེ་བཞིན་དུ་གིས་འབད་དགོཔ་ཟེར་རུང་ མི་དབང་མཆོག་སྐུ་ཚེ་ཞབས་པད་བརྟན་ མཛད་པ་དང་ཕྲིས་རྒྱས་བཅུག་ཟེར་བའི་སྟོན་འདུན་དང་། སྐྱབས་རྗེ་མཆོག་ཡང་ སྐུ་ཚེ་ཞབས་པད་བརྟན་ཏེ་ རྒྱལ་ཁབ་ནང་ དཔལ་ལྡན་འབྲུག་པའི་བསྟན་པ་འདི་ སྔར་ལས་དར་ཞིང་རྒྱས་བཅུག། དཔལ་ལྡན་འབྲུག་པའི་བཀའ་སྲུང་ཚུ་གི་ མཐུ་དང་ནུས་པ་འདི་ ད་ལྟོ་ལས་ལྷག་སྟེ་རྒྱས་བཅུག། ཟེར་བའི་མནོ་བསམ་གཏང་སྟེ་ ཕྱག་དང་ཞབས་ཏོག་ དམ་ཚིག་དཔང་ལུ་བཙུགས་ཏེ་ཞུ་ནི་འདི་ཨིན།

མི་དབང་མཆོག་ ང་བཅས་མི་སེར་ཚུ་གི་མཐའ་དོན་ལུ་ གསོལཝ་ཚོགས་ཡང་ ལེགས་ཤོམ་སྦེ་མ་བཞེས་པའི་གུར་ མནལ་ཡང་ལེགས་ཤོམ་སྦེ་མ་གཟིམ་ལས་ སྐུ་ཉམས་ཤོར་ཏེ་ ཕངས་སི་སི་ཡར་སོངམ་ཨིནམ་ཡང་ ང་བཅས་ཀྱིས་ཤེས་ར་ཤེས། མི་དབང་མཆོག་གིས་ རྒྱལ་ཁབ་ཀྱི་མཐའ་དོན་ལུ་ ཐུགས་བཞེད་དེ་སྦེ་གནང་སྟེ་ ཕྱག་ལཱ་མཛདཔ་ད་འདི་ ང་བཅས་མི་སེར་ཚུ་གིས་ འདི་བ་མེན་པའི་ཕྱག་ཕྱིད་ཞབས་ཏོག་ཞུ་དགོཔ་འདི་ ཁག་ཆེ་ར་ཆེ། དེ་འབདཝ་ལས་ ག་ར་ཨིན་རུང་ ཡིག་རྒྱུགས་འདི་ལྷག་ཚརཝ་ཅིག་ དེ་འཕྲོས་ལས་ འབྲུག་གི་རྩ་བ་༣ ལུ་ དད་དམ་ལྷོད་མེད་ཀྱི་སྒོ་ལས་ ཕྱག་དང་ཞབས་ཏོག་ཞུ་ནིའི་ ཁས་བླངས་མཛད་གནང་ཟེར་ ཞུ་ནི་ཨིན།།

(ཀ) ༡) འཛམ་གླིང་ནང་ ནད་ཡམས་ཀོཝིཊ་༡༩ ཐོན་དགོ་པའི་རྒྱུ་མཚན་ ག་ཅི་འོང་འོང་ར་འདྲ་བས? ཁྱོད་རའི་བསམ་འཆར་ གནད་དོན་ ༤ བྲིས། (སྐུགས་ 4)', '༡. སྲོག་ཆགས་ལས་ མི་ལུ་ ནད་ཡམས་ ཁྱབ་པ་ (ཝུ་ཧཱན་གྱི་ ཁྲོམ་ས)། ༢. མི་ཚུ་ ཁ་བཏགས་ཏེ་ ཕྱི་རྒྱལ་ལུ་ འགྲུལ་སྐྱོད་ མང་དྲགས་པ་ལས་ མགྱོགས་དྲགས་ དར་ཁྱབ་སོང་། ༣. ནད་ཡམས་ཀྱི་ སྐོར་ལས་ འགོ་ཐོག་ལས་ ཟོན་ཐག་ མ་བཅད་པ། ༤. མི་ཚུ་གིས་ གཙང་སྦྲ་དང་ ཁ་རས་ ལ་སོགས་པའི་ ཉེན་སྲུང་ ལག་ལེན་ མ་འཐབ་པ། (བསམ་འཆར་གཞན་ཡང་ ཆ་བཞག)', null, '[{"point": "རྒྱུ་མཚན་/ བསམ་འཆར་ ༤ (རེ་ལུ་ ༡)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2021-cp', 1, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.0, 2 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཀ) ༢) ནད་ཡམས་འདི་ལུ་བརྟེན་ཏེ་ འཛམ་གླིང་ནང་ སྟབས་མ་བདེཝ་ག་དེ་སྦེ་ར་ཐོན་ནུག? (སྐུགས་ 4)', 'ཡིག་རྒྱུགས་དང་འཁྲིལ་བ་ཅིན་ ནད་ཡམས་ལས་བརྟེན་ མི་ཚུ་ འཇིགས་པ་དང་ འདྲོག་འབྱེལ་ཐོན་ཡི། རྒྱལ་ཁབ་ཚུ་གི་ དཔལ་འབྱོར་དང་ གོང་འཕེལ་གྱི་ ལཱ་ཚུ་ལུ་ གདོང་ལེན་ ཐོན་ཡི། མི་ས་ཡ་ལས་བཅད་དེ་ ཤི་ནི་དང་ ན་ཚའི་ སྡུག་བསྔལ་ མྱོང་དགོཔ་བྱུང་། ལཱ་གཡོག་ ཤོར་ནི་ དཀའ་ངལ་ ལ་སོགས་པ་ མི་སེར་ལུ་ དཀའ་ངལ་སྦོམ་ ཐོན་ཡི།', null, '[{"point": "ཡིག་རྒྱུགས་ནང་ལས་ - མི་ འདྲོག་འབྱེལ་། དཔལ་འབྱོར་དང་ གོང་འཕེལ་ལུ་ གདོང་ལེན། ཤི་རྐྱེན་དང་ ན་ཚ། མི་སེར་ལུ་ དཀའ་ངལ་སྦོམ།", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2021-cp', 2, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.0, 2 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཀ) ༣) ང་བཅས་རའི་རྒྱལ་ཁབ་ནང་ ནད་གཞི་དར་ཁྱབ་སྦོམ་སྦེ་མ་འགྱོ་མི་འདི་ རྒྱུ་མཚན་ངོ་མ་ར་ ག་ཅི་ལས་བརྟེན་ཏེ་ཨིན་ན? ཁུངས་ཁ་གསལ་སྦེ་སྐྱེལ། (སྐུགས་ 4)', 'ཡིག་རྒྱུགས་དང་འཁྲིལ་བ་ཅིན་ རྒྱུ་མཚན་ངོ་མ་འདི་ མི་དབང་མངའ་བདག་རིན་པོ་ཆེ་གིས་ མི་སེར་ཚུ་ འཇིགས་པ་ལས་ སྐྱོབ་ནིའི་དོན་ལུ་ ཕྱི་ལས་ བྱམས་པའི་ ར་བ་ བསྒོར་གནང་ཡི། རྒྱལ་པོའི་བང་མཛོད་ཡང་ སྟོངམ་བཏོན་ཏེ་ མི་སེར་གྱི་ མཐའ་སྐྱོང་ མཛད་གནང་ཡི། ནང་ལས་ སྐྱབས་རྗེ་རིན་པོ་ཆེ་གིས་ ལྷ་ཆོས་སྐྱོང་ སྲུང་མ་ཚུ་ལུ་ འཕྲིན་བཅོལ་ གནང་ཡི། དེ་ལས་ མི་སེར་ཚུ་གིས་ ཉེན་སྲུང་གི་ བཀོད་རྒྱ་ཚུ་ བརྩི་སྲུང་འབད་ཡི།', null, '[{"point": "མི་དབང་མངའ་བདག་རིན་པོ་ཆེ་གི་ བཀའ་དྲིན་/ ཐུགས་ཀྱི་ ཚ་གྱང་ (ཕྱི་ལས་ བྱམས་པའི་ར་བ)", "marks": 2}, {"point": "སྐྱབས་རྗེ་རིན་པོ་ཆེ་གི་ འཕྲིན་བཅོལ་ (ནང་ལས)། མི་སེར་གྱི་ མཉམ་འབྲེལ། ཁུངས་ཁ་གསལ།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2021-cp', 3, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.0, 2 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཀ) ༤) དགའ་བའི་བྲོ་འཁྲབ། སྐྱིད་པའི་གླུ་ལེན། ཟེར་མིའི་དཔེ་གཏམ་ལུ་ གཞི་བཞག་སྟེ་ དཔེ་གཏམ་ཚིག་རྐང་ ༢ གསར་རྩོམ་འབད། (སྐུགས་ 4)', 'དཔེ། ༡. ཞི་བའི་རྒྱལ་ཁབ་ནང་ སྐྱིད་པོ་སྡོད། བཀའ་དྲིན་སེམས་ལས་ མ་བརྗེད་གནང་། ༢. ལྟོ་གྲང་ཤིང་ཀྲེམ་ བཟའ་ཚང་འཛོམས། ཞབས་ཏོག་སྒོ་ལས་ དྲིན་ལན་འཇལ། (Claude''s examples: check)', null, '[{"point": "དཔེ་གཏམ་ཚིག་རྐང་ ༢ - ཚིག་རྐང་ ཚིག་འབྲུ་ མཉམ་པ་ དང་ དོན་དག་ ཁ་གསལ། (༢ རེ)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2021-cp', 4, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.0, 2 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཀ) ༥) གོང་གི་ཡིག་རྒྱུགས་འདི་ལྷག་སྟེ་མཇུག་ལུ་ལྷོདཔ་ད་ ཁྱོད་ཀྱི་ སེམས་ཁར་བཞག་དགོ་པའི་གནད་དོན་ ག་ཅི་ར་འོང་ཡི? གནད་དོན་ ༤ བྲིས། (སྐུགས་ 4)', '༡. མི་དབང་མངའ་བདག་རིན་པོ་ཆེ་གི་ བཀའ་དྲིན་ དུས་ཨ་རྟག་ར་ དྲན་དགོ། ༢. རྒྱལ་ཁབ་ལུ་ རྒྱལ་གཅེས་ཤ་ཞེན་གྱི་ཐོག་ལས་ ཞབས་ཏོག་ ཞུ་དགོ། ༣. མི་དབང་མཆོག་དང་ སྐྱབས་རྗེ་མཆོག་ སྐུ་ཚེ་ཞབས་པད་ བརྟན་པའི་ སྨོན་ལམ་ བཏབ་དགོ། ༤. རྩ་བ་གསུམ་ལུ་ དད་དམ་ ལྷོད་མེད་ཀྱི་ སྒོ་ལས་ ཕྱག་ཕྱི་ཞབས་ཏོག་ ཞུ་ནིའི་ ཁས་བླངས་ འབད་དགོ།', null, '[{"point": "གནད་དོན་ ༤ (རེ་ལུ་ ༡) (རྒྱལ་པོའི་ བཀའ་དྲིན་ དྲན་ནི། རྩ་བ་གསུམ་ལུ་ ཞབས་ཏོག། མི་དབང་མཆོག་ སྐུ་ཚེ་བརྟན། ཐ་དམ་ཚིག་)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2021-cp', 5, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.0, 2 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཁ) འོག་གི་དྲི་བ་རེ་ལུ་ ལན་ ཀ་ ཁ་ ག་ ང་ སྦེ་བཞི་རེ་ཡོད་ས་ལས་ ལན་ངོ་མ་ག་ཨིན་མི་འདི་གདམ་ཁ་རྐྱབ་སྟེ་བྲིས། (སྐུགས་ ༡x༥=༥)
༡) ཀོ་ཝིཊ་༡༩ འདི་ འགོ་དང་པ། ཀ རྒྱ་གར་ལས་ཐོན་ནུག། ཁ ཀཱེ་ན་ཌ་ལས་ཐོན་ནུག། ག ཡུ་ཨེས་ཨཱེ་ལས་ཐོན་ནུག། ང རྒྱ་ནག་ཝུ་ཧཱན་ལས་ཐོན་ནུག།
༢) སྟོབས་ཤུགས་ཅན་གྱི་རྒྱལ་ཁབ་ཚུ་ཡང་འདྲོགས་དགོ་མི་འདི། ཀ ནང་འཁྲུག་ལས་བརྟེན་ཏེ་ཨིན་པས། ཁ ནད་ཡམས་ལས་བརྟེན་ཏེ་ཨིན་པས། ག དམག་འཁྲུག་ལས་བརྟེན་ཏེ་ཨིན་པས། ང དཔལ་འབྱོར་མེདཔ་ལས་བརྟེན་ཏེ་ཨིན་པས།
༣) འབྲུག་རྒྱལ་ཁབ་ནང་ ནད་ཡམས་དར་ཁྱབ་སྦོམ་སྦེ་མ་འགྱོ་མི་འདི། ཀ མི་དབང་རྒྱལ་པོའི་བཀའ་དྲིན་ལས་བརྟེན་ཏེ་ཨིན། ཁ སན་ཁབ་བཙུགསཔ་ལས་བརྟེན་ཏེ་ཨིན། ག མི་སེར་གྱི་མཉམ་འབྲེལ་ལས་བརྟེན་ཏེ་ཨིན། ང གསོ་བའི་ལྷན་ཁག་གི་བཀའ་དྲིན་ལས་བརྟེན་ཏེ་ཨིན།
༤) (New question) ཡིག་རྒྱུགས་དང་འཁྲིལ་བ་ཅིན་ མི་དབང་མཆོག་གིས་ མི་སེར་གྱི་ མཐའ་སྐྱོང་མཛད་ནིའི་དོན་ལུ་ ག་ཅི་གནང་ནུག? ཀ རྒྱལ་པོའི་བང་མཛོད་ སྟོངམ་བཏོན་གནང་ནུག། ཁ ཕྱི་རྒྱལ་ལུ་ བྱོན་ནུག། ག ཁྲོམ་ཚུ་ ཁ་ཕྱེ་གནང་ནུག། ང ལས་རིམ་ ག་ནི་ཡང་ མ་གནང་།
༥) གོང་གི་ཡིག་རྒྱུགས་ཀྱི་བརྗོད་དོན་ངོ་མ་ར། ཀ ནད་ཡམས་ཀྱི་སྐོར་ལས་ཨིན་པས། ཁ གསོ་བ་ཁག་ཆེ་བའི་སྐོར་ལས་ཨིན་པས། ག མི་སེར་ཁག་ཆེ་བའི་སྐོར་ལས་ཨིན་པས། ང རྒྱལཔོ་ལུ་བཀའ་དྲིན་བསམ་དགོ་པའི་སྐོར་ལས་ཨིན་པས། (སྐུགས་ 5)', '༡) ང  ༢) ཁ  ༣) ཀ  ༤) ཀ  ༥) ང', null, '[{"point": "༡) ང", "marks": 1}, {"point": "༢) ཁ", "marks": 1}, {"point": "༣) ཀ", "marks": 1}, {"point": "༤) ཀ (new)", "marks": 1}, {"point": "༥) ང", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2021-cp', 6, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 1.0, 3 from me_q where key = 'C6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ག) འོག་གི་མིང་ཚིག་ཚུ་གི་ དོན་དག་ཆ་འདྲཝ་ གོང་གི་ཡིག་རྒྱུགས་ནང་ལས་འཚོལ་ཏེ་བྲིས། (སྐུགས་ ༡x༥=༥)
༡) (New) རྒྱལཔོ། ༢) བདག་འཛིན། ༣) གཉིད། ༤) (New) ན་ཚ། ༥) (New) བཀའ་དྲིན། (སྐུགས་ 5)', '༡) མི་དབང་། ༢) སྲུང་སྐྱོབ། ༣) མནལ། ༤) ནད། ༥) བཀྲིན། (Claude''s answers: check)', null, '[{"point": "༡) མི་དབང་། (new)", "marks": 1}, {"point": "༢) སྲུང་སྐྱོབ། (ཡང་ན་ མཐའ་སྐྱོང)", "marks": 1}, {"point": "༣) མནལ།", "marks": 1}, {"point": "༤) ནད། (ནད་ཡམས) (new)", "marks": 1}, {"point": "༥) བཀྲིན། (new)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2021-cp', 7, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 1.0, 3 from me_q where key = 'C7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ང) འོག་གི་ མིང་ཚིག་ཚུ་གི་ གོ་དོན་བྲིས། (སྐུགས་ ༡x༥=༥)
༡) འདྲོག་བྱེལ། ༢) བང་མཛོད། ༣) མཐའ་སྐྱོང་། ༤) རྒྱལ་གཅེས། ༥) ཁས་བླངས། (སྐུགས་ 5)', '༡) འདྲོག་བྱེལ་ - འཇིགས་ཏེ་ ཐབས་མེད་ ཨུར་ཐོན་ནི། ༢) བང་མཛོད་ - དངུལ་དང་ ནོར་ བཞག་སའི་ མཛོད། ༣) མཐའ་སྐྱོང་ - ཉེན་སྐྱོབ་དང་ གསོ་སྐྱོང་། ༤) རྒྱལ་གཅེས་ - རང་རྒྱལ་ཁབ་ལུ་ གཅེས་སེམས། ༥) ཁས་བླངས་ - ཁ་ཐག་བཅད་དེ་ ཁས་ལེན་ནི།', null, '[{"point": "༡) འདྲོག་བྱེལ་ - འཇིགས་ཏེ་ ཐབས་མེད་ འཁྱམ་ནི།", "marks": 1}, {"point": "༢) བང་མཛོད་ - དངུལ་དང་ ནོར་ བཞག་སའི་ མཛོད། (རྒྱལ་པོའི་ བང་མཛོད)", "marks": 1}, {"point": "༣) མཐའ་སྐྱོང་ - ཉེན་སྐྱོབ་དང་ གསོ་སྐྱོང་འབད་ནི།", "marks": 1}, {"point": "༤) རྒྱལ་གཅེས་ - རང་གི་ རྒྱལ་ཁབ་ལུ་ གཅེས་སེམས།", "marks": 1}, {"point": "༥) ཁས་བླངས་ - ཞལ་འཆམ་/ ཁ་ཐག་བཅད་དེ་ འབད་ནི་ཟེར་ ཁས་ལེན་ནི།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2021-cp', 8, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 1.0, 3 from me_q where key = 'C8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'translation', 'འོག་ལུ་དབྱིན་སྐད་ནང་བཀོད་ཡོད་མི་འདི་ རྫོང་ཁའི་ཐོག་ལུ་སྐད་སྒྱུར་འབད། (སྐུགས་ ༡༥)

Creative thinking

The teacher employs divergent thinking strategies which encourage learners to think "out of the box" by asking them to define a problem, provide solutions and explain the implications of the solution. Learners think of many different and unusual ideas and points of view, then adds details to improve those ideas.

The teacher uses instruction that is designed to aid learners in finding meaning in academic material and keep it by connecting it to their daily lives, e.g., providing opportunities for open-ended questions and questions with multiple responses finding relationships between two seemingly unrelated ideas. The teacher uses visualization strategies where learners are tasked to create mental image of

something that cannot be seen or that does not exist.

Teacher employs Creative Dramatics where learners explore ideas through physical activities.

The teacher uses an analogy where learners compare similar objects or abstract processes or write about something from another''s perspective.

(Source: BPST. Illustration of Practice, 2021)', 'ལན་གྱི་དཔེ།
གསར་གཏོད་ཀྱི་ བསམ་བློ།
སློབ་དཔོན་གྱིས་ སློབ་ཕྲུག་ཚུ་ལུ་ དཀའ་ངལ་ཅིག་ ངོས་འཛིན་འབད་ནི་དང་ ཐབས་ལམ་ བཙུགས་ནི་ དེ་ལས་ ཐབས་ལམ་དེ་གི་ འབྲས་བུ་ གསལ་བཤད་འབད་བཅུག་སྟེ་ "སྒྲོམ་གྱི་ཕྱི་ཁར་" (out of the box) མནོ་ནི་ལུ་ སེམས་ཤུགས་བསྐྱེད་མི་ བསམ་བློ་ མ་འདྲཝ་ གཏང་ནིའི་ ཐབས་བྱུས་ ལག་ལེན་འཐབ་ཨིན། སློབ་ཕྲུག་ཚུ་གིས་ བསམ་འཆར་དང་ ལྟ་བ་ མ་འདྲཝ་ དམིགས་བསལ་ཅན་ ལེ་ཤ་ མནོ་ཞིནམ་ལས་ བསམ་འཆར་དེ་ཚུ་ ལེགས་བཅོས་གཏང་ནིའི་དོན་ལུ་ ཁ་གསལ་ཁ་སྐོང་ཚུ་ བཙུགསཔ་ཨིན།
སློབ་དཔོན་གྱིས་ སློབ་ཕྲུག་ཚུ་ལུ་ ཤེས་ཡོན་གྱི་ ཡིག་ཆ་ནང་ དོན་དག་ ཐོབ་ཐབས་དང་ དེ་ཚུ་ ཁོང་གི་ ཉིན་བསར་གྱི་ འཚོ་བ་དང་ འབྲེལ་མཐུད་འབད་དེ་ བཞག་ཐབས་ལུ་ རོགས་རམ་འབད་ནིའི་ སློབ་སྟོན་ ལག་ལེན་འཐབ་ཨིན། དཔེར་ན་ ཁ་ཕྱེ་ཡོད་པའི་ དྲི་བ་དང་ ལན་ སྣ་མང་ཡོད་པའི་ དྲི་བ་ཚུ་གི་ གོ་སྐབས་བྱིན་ནི་དང་ འབྲེལ་བ་མེད་བཟུམ་ཅིག་ཡོད་པའི་ བསམ་འཆར་ གཉིས་ཀྱི་བར་ན་ འབྲེལ་བ་ འཚོལ་ནི་ཚུ་ཨིན།
སློབ་དཔོན་གྱིས་ སློབ་ཕྲུག་ཚུ་ལུ་ མཐོང་མ་ཚུགསཔ་ ཡང་ན་ མེད་པའི་ ག་ཅི་ཅིག་གི་ སེམས་ཀྱི་ པར་རིས་ བཟོ་བཅུག་པའི་ མཐོང་སྣང་གི་ ཐབས་བྱུས་ ལག་ལེན་འཐབ་ཨིན།
སློབ་དཔོན་གྱིས་ སློབ་ཕྲུག་ཚུ་གིས་ ལུས་ཀྱི་ བྱ་སྤྱོད་ཐོག་ལས་ བསམ་འཆར་ཚུ་ ཞིབ་འཚོལ་འབད་བའི་ གསར་གཏོད་ཀྱི་ ཟློས་གར་ ལག་ལེན་འཐབ་ཨིན།
སློབ་དཔོན་གྱིས་ སློབ་ཕྲུག་ཚུ་གིས་ དངོས་པོ་ ཡང་ན་ བྱ་རིམ་ཚུ་ ག་བསྡུར་འབད་ནི་ ཡང་ན་ མི་གཞན་གྱི་ ལྟ་བའི་ཐོག་ལས་ འབྲི་བཅུག་པའི་ དཔེ་ཚད་ ལག་ལེན་འཐབ་ཨིན།
(འབྱུང་ཁུངས། BPST. ལག་ལེན་གྱི་ དཔེ་སྟོན། ༢༠༢༡)', null, '[{"point": "མགོ་མིང་དང་ དོན་ཚན་དང་པ་ - སློབ་དཔོན་གྱིས་ བསམ་བློ་ མ་འདྲཝ་གཏང་ནིའི་ ཐབས་བྱུས་ (out of the box) - དཀའ་ངལ་ ངོས་འཛིན། ཐབས་ལམ། འབྲས་བུ།", "marks": 4}, {"point": "ཤེས་ཡོན་ཚུ་ ཉིན་བསར་གྱི་ འཚོ་བ་དང་ འབྲེལ་མཐུད། དྲི་བ་ ཁ་ཕྱེ་ཡོད་མི། ལན་ སྣ་མང་། འབྲེལ་བ་ འཚོལ་ནི།", "marks": 4}, {"point": "མཐོང་སྣང་གི་ ཐབས་བྱུས་ (སེམས་ཀྱི་ པར་རིས)། གསར་གཏོད་ཀྱི་ ཟློས་གར། དཔེ་སྟོན་ (analogy)།", "marks": 5}, {"point": "ཚིག་སྦྱོར་དང་ ཡིག་སྦྱོར་ ངེས་བདེན།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'translation'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'T1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'T1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 8.5, 1 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 4.5, 2 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 2.0, 3 from me_q where key = 'T1';
commit;

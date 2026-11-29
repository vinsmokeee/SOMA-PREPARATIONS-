-- ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2023, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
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

ཁྱོད་རའི་མི་ཚེ་ནང་ དགའ་ཤོས་ཀྱི་སློབ་དཔོན་ཅིག་སེམས་ཁར་བཞག་ཞིན་ན་ སློབ་དཔོན་དེ་ལུ་ ག་ཅི་སྦེ་དགའཝ་ཨིན་ན་གི་ཁུངས་དང་ དེ་ལས་ མ་པ་ལས་མིག་ཁར་མེད་པའི་སློབ་དཔོན་ཅིག་ཡང་ཡོདཔ་འོང་། སྟེ་ འ་ནི་སློབ་དཔོན་དེ་ལུ་ ག་ཅི་སྦེ་ མ་དགའཝ་སྨོ? ར་ཁུངས་བཀལ་ཏེ་བྲིས། སློབ་དཔོན་གཉིས་ཀྱི་མཚན་ངོ་མ་བཀོད་མི་ཆོག།', 'ལན་གྱི་དཔེ་ (outline)
མགོ་བཙུགས། སློབ་དཔོན་ཟེར་མི་འདི་ སློབ་ཕྲུག་ཚུ་གི་ མི་ཚེ་ལུ་ ཤུགས་རྐྱེན་ཆེ་ཤོས་བྱིན་མི་ཅིག་ཨིན། ང་གི་མི་ཚེ་ནང་ སློབ་དཔོན་ཁ་ཙང་དྲན་ཚུགས་མི་ཚུ་ལས་ གཉིས་ཀྱི་སྐོར་ལས་བྲི་ནི།
དགའ་ཤོས་ཀྱི་སློབ་དཔོན། ཁོ་/མོ་ སློབ་ཕྲུག་ག་ར་ལུ་ བརྩེ་བ་དང་ འདྲ་མཉམ་སྦེ་བལྟཝ་ཨིན། སློབ་ཚན་ཚུ་ དཔེ་དང་ བྱ་སྒོ་ མཉམ་འབྲེལ་གྱི་ཐོག་ལས་ གོ་བ་ལེན་འཇམ་ཏོང་ཏོ་སྦེ་སྟོནམ་ཨིན། ང་ ཡིག་རྒྱུགས་ནང་ ཕམ་པའི་སྐབས་ སྐྱོན་མ་བརྗོད་པར་ སྤྲོ་སེམས་བསྐྱེད་དེ་ དུས་ཚོད་བཏང་ཞིནམ་ལས་ ཡང་བསྐྱར་སྟོན་གནང་ཡི། དུས་ཚོད་ལུ་གཟབ་ནི་དང་ དྲང་བདེན་ ཚིག་ལུ་ཡིད་ཆེས་ཚུགས་མི་ ཁོ་རའི་སྤྱོད་ལམ་གྱིས་ ང་ལུ་དཔེ་སྟོན་འབད་ཡི།
དགའ་མ་བཏུབ་པའི་སློབ་དཔོན། ཁོ་/མོ་ སློབ་ཕྲུག་ལ་ལུ་ཅིག་ལུ་ ཉེ་རིང་ཕྱེ་སྟེ་ ཤེས་རབ་ཅན་ཚུ་ལུ་རྐྱངམ་ཅིག་ བརྩི་མཐོང་འབདཝ་ཨིན། འཛོལ་བ་ཅིག་འབད་བ་ཅིན་ སློབ་ཕྲུག་ག་ར་གི་མདུན་ལུ་ ངོ་ཚ་བཅུག་ཨིན། སློབ་ཁང་ནང་ ལཱ་ཡང་ དུས་ཚོད་ལུ་མ་ལྷོད་པར་ སློབ་ཚན་ཚུ་ ཉམས་དགའ་མེད་པར་སྟོནམ་ལས་ སློབ་ཕྲུག་ཚུ་གི་ སྤྲོ་བ་ཆགཔ་ཨིན། (སློབ་དཔོན་གཉིས་ཀྱི་མཚན་ངོ་མ་ བཀོད་མི་ཆོག)
སློབ་ཚན། ང་ སློབ་དཔོན་ཅིག་འབད་བ་ཅིན་ དགའ་ཤོས་ཀྱི་སློབ་དཔོན་དེ་བཟུམ་ སློབ་ཕྲུག་ག་ར་ལུ་ འདྲ་མཉམ་དང་ བརྩེ་བའི་ཐོག་ལས་ སློབ་སྟོན་འབད་ནི། མ་དགའ་བའི་ཁྱད་ཆོས་ཚུ་ ང་རའི་ལཱ་ནང་ སྤང་ནི།
མཇུག་བསྡུ། སློབ་དཔོན་ལེགས་ཤོམ་གྱིས་ སློབ་ཕྲུག་གི་མི་ཚེ་ ལེགས་བཅོས་གཏང་ཚུགས། འདི་འབདཝ་ལས་ སློབ་དཔོན་ག་ར་གིས་ དཔེ་སྟོན་ལེགས་ཤོམ་འབད་དགོ།', null, '[{"point": "མགོ་བཙུགས། སློབ་དཔོན་གྱི་གལ་གནད་དང་ བརྗོད་དོན་གྱི་ངོ་སྤྲོད།", "marks": 4}, {"point": "དགའ་ཤོས་ཀྱི་སློབ་དཔོན། ཁྱད་ཆོས་ (བརྩེ་བ། དྲང་བདེན། སློབ་སྟོན་ཐབས་ལམ་ལེགས་ཤོམ། སྤྲོ་སེམས་བསྐྱེད་མི། དཔེ་སྟོན།) དཔེ་དང་ཁུངས་དང་བཅས།", "marks": 10}, {"point": "དགའ་མ་བཏུབ་པའི་སློབ་དཔོན། ཁྱད་ཆོས་ (ཉེ་རིང་ཕྱེ་མི། ཁྲོ་ཞེ་ཆེ་མི། དུས་ཚོད་དང་ལཱ་ལུ་གཟབ་མ་གཟབ། སློབ་ཕྲུག་ལུ་སྤྲོ་བ་མ་བསྐྱེད་མི།) ཁུངས་དང་བཅས། མཚན་ངོ་མ་མ་བཀོད།", "marks": 10}, {"point": "རང་གིས་ཐོབ་པའི་སློབ་ཚན་དང་ སློབ་དཔོན་ལེགས་ཤོམ་ཅིག་འབད་ནིའི་འདུན་པ།", "marks": 3}, {"point": "མཇུག་བསྡུ།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'E1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'E1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 16.5, 1 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 9.0, 2 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 4.5, 3 from me_q where key = 'E1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'འོག་ལུ་བཀོད་ཡོད་པའི་ འབྲི་རྩོམ་ དོན་ཚན་གཉིས་ལས་ གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ཚིག་འབྲུ་ ༦༠༠ གི་ནང་འཁོད་བྲིས། (སྐུགས་ ༣༠)
(བརྗོད་དོན་ལུ་སྐུགས་ ༡༧། ཚིག་སྦྱོར་ལུ་སྐུགས་ ༨། འབྲི་བཀོད་ལུ་སྐུགས་ ༥།)

འབྲུག་རྒྱལ་ཁབ་འདི་ ནཱ་ལས་ཕར་ ལོ་ངོ་ ༡༠ གྱི་ནང་འཁོད་ ག་དེ་སྦེ་སྡོད་འོང་ག? ཁྱོད་རའི་སེམས་ཀྱིས་ ན་འཐན་སྦེ་དཔྱད་དེ་བལྟ་ཞིན་ན་ འཆར་སྣང་གི་གནས་སྟངས་ཅིག་ ངེས་ཤེས་འདྲོངས་ཏོག་ཏོ་སྦེ་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)
མགོ་བཙུགས། ད་ལྟོ་ འབྲུག་རྒྱལ་ཁབ་འདི་ མི་དབང་མངའ་བདག་རིན་པོ་ཆེའི་ཐུགས་དགོངས་དང་འཁྲིལ་ཏེ་ གཞི་སྒྱུར་གྱི་དུས་སྐབས་ཅིག་ནང་ཡོད། ན་གཞོན་ལེ་ཤ་ ཕྱི་རྒྱལ་ལུ་འགྱོ་མི་ཡང་ ང་བཅས་ཀྱི་ གདོང་ལེན་ཅིག་ཨིན།
ལོ་ ༡༠ གི་ཤུལ་ལས་ - དཔལ་འབྱོར། དགེ་ལེགས་ཕུ་ (Gelephu Mindfulness City) གྲུབ་སྟེ་ ཚོང་འབྲེལ་ འཕྲུལ་རིག་ ལཱ་གཡོག་གསརཔ་ ལེ་ཤ་ཐོན་འོང་། རང་མགོ་རང་འདྲོངས་ཀྱི་ དཔལ་འབྱོར་ལུ་ ཉེ་འོང་།
སྤྱི་ཚོགས་དང་ཤེས་རིག། སློབ་གྲྭ་ཚུ་ནང་ འཕྲུལ་རིག་དང་ ལག་ལེན་གྱི་ཤེས་ཡོན་ ཡར་དྲག་སོང་ཞིནམ་ལས་ ན་གཞོན་ཚུ་ རྒྱལ་ཁབ་ནང་ར་ ལཱ་འབད་ནི་ལུ་ དགའ་འོང་། འཕྲོད་བསྟེན་ཞབས་ཏོག་ཡང་ ཡར་དྲག་འགྱོ་འོང་།
ལམ་སྲོལ་དང་མཐའ་འཁོར། གཞུང་སྐད་རྫོང་ཁ་ ལམ་སྲོལ་ ཆོས་ལུགས་ཚུ་ བདག་འཛིན་འཐབ་ཞིནམ་ལས་ ཀར་བཱོན་མེད་པའི་ རྒྱལ་ཁབ་ཅིག་སྦེ་ ཡུན་བརྟན་སྡོད་འོང་།
གདོང་ལེན། ན་གཞོན་ཕྱི་རྒྱལ་ལུ་འགྱོ་མི་ ཆུང་ཀུ་མ་འབད་བ་ཅིན་ ལཱ་མི་མ་ལྡང་བ། ཕྱི་རྒྱལ་གྱི་ལམ་ལུགས་ཀྱི་ ཤུགས་རྐྱེན། འདི་ཚུ་ ང་བཅས་ར་གིས་ ཐབས་ཤེས་འཚོལ་དགོ།
འགན་ཁུར། མི་སེར་ག་ར་གིས་ ཚ་གྱང་བསྐྱེད་དེ་ རྩ་བ་གསུམ་ལུ་ ཞབས་ཏོག་ཞུ་བ་ཅིན་ འཆར་སྣང་འདི་ མངོན་གྱུར་འབྱུང་འོང་།
མཇུག་བསྡུ། ལོ་ ༡༠ གི་ཤུལ་ལས་ འབྲུག་འདི་ དཔལ་འབྱོར་ཡར་དྲག་དང་ ལམ་སྲོལ་ཁྱད་ཆོས་ བདག་འཛིན་འཐབ་མི་ རྒྱལ་ཁབ་ བདེ་སྐྱིད་ཅིག་ ཨིན་འོང་ཟེར་ ང་ལུ་ཡིད་ཆེས་ཡོད།', null, '[{"point": "མགོ་བཙུགས། ད་ལྟོའི་གནས་སྟངས་ (གཞི་སྒྱུར་ ལས་ཁུངས་བཅོས་བསྒྱུར། ན་གཞོན་ཕྱི་རྒྱལ་ལུ་འགྱོ་མི།)", "marks": 4}, {"point": "དཔལ་འབྱོར་དང་ གོང་འཕེལ། (དགེ་ལེགས་ཕུ་ GMC། འཕྲུལ་རིག་ དཔལ་འབྱོར་ ལཱ་གཡོག་གསརཔ།)", "marks": 8}, {"point": "སྤྱི་ཚོགས་ ཤེས་རིག་ འཕྲོད་བསྟེན་ ལམ་སྲོལ་ཁྱད་ཆོས་ མཐའ་འཁོར་ཉེན་སྐྱོབ་ཚུ་གི་ འཆར་སྣང་། (ཡར་དྲག་དང་ གདོང་ལེན་གཉིས་ཆ་ར།)", "marks": 10}, {"point": "འཆར་སྣང་འདི་ མངོན་གྱུར་འབྱུང་ནིའི་དོན་ལུ་ མི་སེར་ ན་གཞོན་ སློབ་དཔོན་ཚུ་གི་ འགན་ཁུར།", "marks": 5}, {"point": "མཇུག་བསྡུ།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'E2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'E2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 16.5, 1 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 9.0, 2 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 4.5, 3 from me_q where key = 'E2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་གི་དྲི་བ་ ༥ གི་ལན་བྲིས། (སྐུགས་ ༥x༢=༡༠)

a) ཡི་གུ་སྦྱོར་བའི་རྣམ་གཞག་ནང་ སྔོན་འཇུག་ རྗེས་འཇུག་ ཡང་འཇུག་ཟེར་ཡོད་ས་ལས་ སྔོན་འཇུག་དང་རྗེས་འཇུག་ཟེར་སླབ་དགོ་པའི་དོན་དག་ག་ཅི་སྨོ? ངེས་ཚིག་བྲིས། (2 marks)', 'a) སྔོན་འཇུག་ - ཡི་གུ་ (ག ད བ མ འ) འདི་ཚུ་ མིང་གཞིའི་སྔོན་ལུ་ འཇུག་པས་ན་ སྔོན་འཇུག་ཟེར། རྗེས་འཇུག་ - ཡི་གུ་ (ག ང ད ན བ མ འ ར ལ ས) འདི་ཚུ་ མིང་གཞིའི་རྗེས་ལུ་ འཇུག་པས་ན་ རྗེས་འཇུག་ཟེར།', null, '[{"point": "སྔོན་འཇུག - མིང་གཞིའི་སྔོན་ལུ་འཇུག་པས་ན། རྗེས་འཇུག - མིང་གཞིའི་རྗེས་ལུ་འཇུག་པས་ན། (1+1)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Grammar answers are Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2023-l1', 1, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'L1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'L1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 1.0, 1 from me_q where key = 'L1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་གི་དྲི་བ་ ༥ གི་ལན་བྲིས། (སྐུགས་ ༥x༢=༡༠)

b) རྗེས་འཇུག་ (ག་ ན་) གཉིས་ཀྱི་མཐའ་མར་ ལྷག་བཅས་ཀྱི་ཕྲད་བཙུགས་ཏེ་དཔེར་བརྗོད་རེ་བྲིས། (2 marks)', 'b) ག་ - སྟེ། དཔེ། ཤིང་བཏོག་སྟེ་ ཁྱིམ་ནང་འབག་འོངས་ཡི། ན་ - ཏེ། དཔེ། ཁོ་ སློབ་གྲྭ་ལུ་ཕྱིན་ཏེ་ ཡིག་རྒྱུགས་བྱིན་ཡི།', null, '[{"point": "ག་ - སྟེ (དཔེ། བཏོག་སྟེ།) ན་ - ཏེ (དཔེ། ཕྱིན་ཏེ།) དཔེར་བརྗོད་ ༢", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Grammar answers are Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2023-l1', 2, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'L1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'L1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 1.0, 1 from me_q where key = 'L1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་གི་དྲི་བ་ ༥ གི་ལན་བྲིས། (སྐུགས་ ༥x༢=༡༠)

c) བྱ་ཚིག་ སྒྲུབ་དང་ གྲུབ་ གཉིས་བཙུགས་ཏེ་རྗོད་ཚིག་རེ་བཟོ། (2 marks)', 'c) སྒྲུབ། ང་གིས་ ལཱ་འདི་ ལེགས་ཤོམ་སྦེ་ སྒྲུབ་ནི་ཨིན། གྲུབ། ལཱ་འདི་ ལེགས་ཤོམ་སྦེ་ གྲུབ་ཅི།', null, '[{"point": "སྒྲུབ་ (བྱེད་པ་པོ་དང་བཅས་ ལཱ་འབད་ནི) དང་ གྲུབ་ (ལཱ་ཚར་ཡོདཔ) གི་རྗོད་ཚིག་ ༢", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Grammar answers are Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2023-l1', 3, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'L1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'L1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 1.0, 1 from me_q where key = 'L1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་གི་དྲི་བ་ ༥ གི་ལན་བྲིས། (སྐུགས་ ༥x༢=༡༠)

d) རྫོང་ཁའི་ཡི་གུ་ནང་ དུས་གསུམ་ཆ་ར་ལུ་ ཡིག་སྡེབ་འགྱུར་བ་མེད་པར་གཅིག་འབད་ར་འཇུག་མི་ བྱ་ཚིག་ ༢ བྲིས་ཞིན་ན་ བྱ་ཚིག་དེ་གཉིས་བཙུགས་ཏེ་ རྗོད་ཚིག་རེ་བཟོ། (2 marks)', 'd) བཞུགས། གནང་། དཔེ། བླམ་ ལྷ་ཁང་ནང་ བཞུགས་ཡི། ཡབ་ཀྱིས་ ང་ལུ་ དཔེ་ཆ་གནང་ཡི།', null, '[{"point": "བཞུགས། གནང་། (ཡང་ན་ འགྱུར་བ་མེད་པའི་བྱ་ཚིག་གཞན) རྗོད་ཚིག་ ༢", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Grammar answers are Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2023-l1', 4, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'L1d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'L1d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 1.0, 1 from me_q where key = 'L1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་གི་དྲི་བ་ ༥ གི་ལན་བྲིས། (སྐུགས་ ༥x༢=༡༠)

e) འབྲེལ་སྒྲའི་ཕྲད་ ཀྱི་ དང་ བྱེད་སྒྲའི་ཕྲད་ གྱིས་ འཇུག་པའི་དཔེར་བརྗོད་རེ་བྲིས། (2 marks)', 'e) ཀྱི་ - རྒྱལ་ཁབ་ཀྱི་ ལམ་སྲོལ། (ཁབ་ - བ་ མཐའ་) གྱིས་ - སློབ་དཔོན་གྱིས་ དཔེ་ཆ་བྲིས་ཡི། (སློབ་དཔོན་ - ན་ མཐའ་)', null, '[{"point": "ཀྱི་ (ད་ བ་ ས་ གི་མཐའ་མར་) དང་ གྱིས་ (ན་ མ་ ར་ ལ་ གི་མཐའ་མར་) དཔེར་བརྗོད་ ༢", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Grammar answers are Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2023-l1', 5, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'L1e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'L1e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 1.0, 1 from me_q where key = 'L1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བྱ་ལས་དང་ཁྱད་ཆོས་ལ་སོགས་པའི་ དོན་གྱི་ཁྱད་པར་ག་ནི་ཡང་མ་སྟོན་པར་ མིང་གི་ཐ་སྙད་ཙམ་ཅིག་སྟོན་མི་འདི།', null, 'རྣམ་དབྱེ་དང་པ་ (ངོ་བོ་ཙམ་) གིས་ མིང་གི་ངོ་བོ་རྐྱངམ་ཅིག་སྟོནམ་ཨིན།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'K1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'K1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རྣམ་དབྱེ་གཉིས་པ་ ལས་སུ་བྱ་བ་ཨིན།', false, 1), ('B', 'རྣམ་དབྱེ་དང་པ་ ངོ་བོ་ཙམ་སྟོན་པ་ཨིན།', true, 2), ('C', 'རྣམ་དབྱེ་གསུམ་པ་ བྱེད་པ་པོ་ཨིན།', false, 3), ('D', 'རྣམ་དབྱེ་བཞི་པ་ དགོས་ཆེད་ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འོག་གི་གདམ་ཁ་ནང་ལས་ བྱེད་མེད་ལས་ཚིག་ ཨིན་མི་འདི།', null, 'གང་ འཁྱིལ་ ཆག་ འཛག་ ཚུ་ལུ་ བྱེད་པ་པོ་མི་དགོ།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'K2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'K2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'འཕུར་ བཟུང་ བདའ་ བཀང་།', false, 1), ('B', 'སླབ་ བྲི་ ལྷག་ སྐྲོག།', false, 2), ('C', 'བཙོང་ བལྟ་ བཙོ་ གཏང་།', false, 3), ('D', 'གང་ འཁྱིལ་ ཆག་ འཛག།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'K2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འོག་གི་གདམ་ཁ་ནང་ལས་ དགག་སྒྲའི་ཕྲད་ ཨིན་མི་འདི།', null, 'དགག་སྒྲ་ - མ་ མི་ མེད་ མིན།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'K3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'K3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མ་ མི་ མེད་ མིན་ ཚུ་ཨིན།', true, 1), ('B', 'པ་ པོ་ མ་ མོ་ ཚུ་ཨིན།', false, 2), ('C', 'ག་ ག་ཅི་ ནམ་ ག་ཏེ་ ཚུ་ཨིན།', false, 3), ('D', 'སྤའོ་ ཀྱེ་ དབའེ་ ཀྭ་ལས་ ཚུ་ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འོག་གི་རྗོད་ཚིག་ཚུ་ལས་ བྱེད་འབྲེལ་བྱ་ཚིག་ འཛོལ་བ་མེད་མི་འདི།', null, 'ཧྲམ་ (བྱེད་འབྲེལ) + བཏང་ ཕོག་ཅི། ཆག་ (བཅག) དང་ རལ་ (ཧྲལ) ཚུ་ བྱེད་མེད་ཨིན། (Claude: check)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'K4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'K4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གོ་ལ་སྤེད་ཡར་སོང་ནུག།', false, 1), ('B', 'ཤོག་ཀུ་རལ་བཏང་ནུག།', false, 2), ('C', 'ཁྱིམ་ཧྲམ་བཏང་ནུག།', true, 3), ('D', 'ཕོརཔ་ཆག་བཏང་ནུག།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འོག་གི་གདམ་ཁ་ནང་ལས་ དུས་ཀྱི་སྤྱི་སྒྲ་ལུ་འཇུག་མི་འདི།', null, 'ནམ་ - དུས་ཀྱི་སྤྱི་སྒྲ་ཨིན།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'K5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'K5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཆརཔ་ནམ་རྐྱབ་འོང་ག?', true, 1), ('B', 'མེ་ཏོག་ལེ་ཤ་ཤར་ནུག་ཡ?', false, 2), ('C', 'རྟ་ག་དེམ་ཅིག་འདུག?', false, 3), ('D', 'མི་དེམ་ཅི་ར་དགོ་ག?', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་བཀོད་ཡོད་པའི་ དྲི་བ་ཚུ་གི་ལན་བྲིས། (སྐུགས་ ༥x༡=༥)

a) འོག་གི་གུག་ཤད་ནང་ དངོས་པོའི་ཞེ་ས་དང་ བྱ་ཚིག་གི་ཞེ་ས་ཚུ་ཡོད་ས་ལས་ དངོས་པོའི་ཞེ་ས་ ༢ ངོས་འཛིན་འབད་དེ་བྲིས། (གསོལ་ཇ། ཆིབས་འཁོར། དབུ་འཁོར། ཞབས་ལྷམ། ཕྱག་བསིལ། བཞེས་ཆ། བཀའ་གནང་། ན་བཟའ་) (1 mark)', 'a) ཆིབས་འཁོར། ན་བཟའ།', null, '[{"point": "ཆིབས་འཁོར། དབུ་འཁོར། ཞབས་ལྷམ། ན་བཟའ། གསོལ་ཇ། ཚུ་ལས་ ༢", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'verb-tenses'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Part d) is new: the real part (what a person''s རྟགས་མིང་ is) was left out because the expected answer could not be confirmed."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2023-v1', 1, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'V1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'V1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 0.5, 1 from me_q where key = 'V1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'V1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་བཀོད་ཡོད་པའི་ དྲི་བ་ཚུ་གི་ལན་བྲིས། (སྐུགས་ ༥x༡=༥)

b) འོག་ལུ་ཡོད་པའི་བྱ་ཚིག་ཚུ་ལས་ བྱེད་མེད་ལས་ཚིག་ཟེར་ བྱེད་པ་པོ་མེད་པའི་བྱ་ཚིག་ ༢ ངོས་འཛིན་འབད་དེ་བྲིས། (གོ་ལ་རལ། ཤོ་གུ་སྤེད། སྒོང་རྡོག་བཅག། དཀར་ཡོལ་ཆག། ས་རུད་ཆད། སྣུམ་འཁོར་བཀག། དར་ཤིང་འགྱེལ།) (1 mark)', 'b) དཀར་ཡོལ་ཆག། དར་ཤིང་འགྱེལ།', null, '[{"point": "དཀར་ཡོལ་ཆག། དར་ཤིང་འགྱེལ། (ཡང་ན་ ས་རུད་ཆད། གོ་ལ་རལ།) ཚུ་ལས་ ༢", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'verb-tenses'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Part d) is new: the real part (what a person''s རྟགས་མིང་ is) was left out because the expected answer could not be confirmed."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2023-v1', 2, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'V1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'V1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 0.5, 1 from me_q where key = 'V1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'V1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་བཀོད་ཡོད་པའི་ དྲི་བ་ཚུ་གི་ལན་བྲིས། (སྐུགས་ ༥x༡=༥)

c) རྫོང་ཁ་ཡི་གུ་སྦྱོར་བའི་ནང་ དུས་གསུམ་གྱི་རྣམ་གཞག་དང་འཁྲིལ་ཏེ་ བྱ་ཚིག་གི་ཡིག་སྡེབ་གྱུར་ཏེ་འགྱོ་མི་ བྱ་ཚིག་ ༢ དུས་གསུམ་ (མ་འོངས་པ། ད་ལྟ་བ། འདས་པ།) ལུ་ ག་དེ་སྦེ་ར་འགྱུར་འགྱོ་འོང་ག? དབྱེ་བ་ཕྱེ་སྟེ་བྲིས། (1 mark)', 'c) བསྒྲུབ་ - སྒྲུབ་ - བསྒྲུབས། (མ་འོངས་པ་ - ད་ལྟ་བ་ - འདས་པ) བྲི་ - འབྲི་ - བྲིས།', null, '[{"point": "དཔེ། བསྒྲུབ་ (མ) སྒྲུབ་ (ད) བསྒྲུབས་ (འདས)། བྲི་ (མ) འབྲི་ (ད) བྲིས་ (འདས)།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'verb-tenses'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Part d) is new: the real part (what a person''s རྟགས་མིང་ is) was left out because the expected answer could not be confirmed."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2023-v1', 3, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'V1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'V1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 0.5, 1 from me_q where key = 'V1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'V1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་བཀོད་ཡོད་པའི་ དྲི་བ་ཚུ་གི་ལན་བྲིས། (སྐུགས་ ༥x༡=༥)

d) (New question) ཞེ་ས་བྲིས། མིང་། ལོ། (1 mark)', 'd) མིང་ - མཚན། ལོ་ - དགུང་ལོ།', null, '[{"point": "མཚན། དགུང་ལོ།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'verb-tenses'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Part d) is new: the real part (what a person''s རྟགས་མིང་ is) was left out because the expected answer could not be confirmed."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2023-v1', 4, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'V1d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'V1d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 0.5, 1 from me_q where key = 'V1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'V1d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་བཀོད་ཡོད་པའི་ དྲི་བ་ཚུ་གི་ལན་བྲིས། (སྐུགས་ ༥x༡=༥)

e) དུས་གསུམ་ལས་ མ་འོངས་པའི་བྱ་ཚིག་ ཚིག་གྲོགས་འདི་ (ནི་ འོང་ གེ) གསུམ་ཨིན་པ་ཅིན་ ད་ལྟ་བའི་བྱ་ཚིག་ ཚིག་གྲོགས་ག་ཅི་ར་སྨོ? (1 mark)', 'e) དོ། (དཔེ། ཁོ་ དཔེ་ཆ་ལྷག་དོ།) བཞིན་དུ་ཡོད། (Claude''s answer: check)', null, '[{"point": "དོ་ (དཔེ། ལྷག་དོ།) ཡང་ན་ བཞིན་དུ་ཡོད།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'verb-tenses'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Part d) is new: the real part (what a person''s རྟགས་མིང་ is) was left out because the expected answer could not be confirmed."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2023-v1', 5, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'V1e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'V1e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 0.5, 1 from me_q where key = 'V1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'V1e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'འོག་གི་ཡིག་རྒྱུགས་འདི་ ལེགས་ཤོམ་སྦེ་ལྷག་ཞིནམ་ལས་ དྲི་བའི་ལན་བྲིས།

༉ ང་བཅས་ར་དཔལ་ལྡན་འབྲུག་པའི་སྒྲིག་ལམ་རྣམ་གཞག་ནང་ལུ་ ལུས་ ངག་ ཡིད་གསུམ་གྱི་སྒྲིག་ལམ་སོ་སོ་སྦེ་ཡོད། དང་པ་ལུས་ཀྱི་སྒྲིག་ལམ་ནང་ གཙོ་བོ་ བཟའ་བཅའ་འགྲོ་གསུམ་འདི་ཨིན། འདི་ཚུ་ཡང་ བཟའ་བ་ ཟས་ཀྱི་སྒྲིག་ལམ་དང་། བཅའ་བ་ འབད་བཞག་བཅའ་བཞག་གི་སྒྲིག་ལམ། འགྲོ་བ་ འགྲོ་ལུགས་སྡོད་ལུགས་ཀྱི་སྒྲིག་ལམ་ཟེར་ཡོད་པའི་ནང་ལས་ བཟའ་བ་ཟས་ཀྱི་སྒྲིག་ལམ་ཟེརཝ་ད་ བཞེས་སྒོ་ཟ་བའི་སྐབས་སུ་ དོམ་ལྟོགསཔ་ཤ་དང་འཕྱད་ཕྱདཔ་བཟུམ་སྦེ་མེན་པར་ བཤེས་སྤྲིངས་ལས་ ཁ་ཟས་སྨན་དང་འདྲ་བར་རིག་པ་ཡིས།། འདོད་ཆགས་ཞེ་སྡང་མེད་པར་བསྟེན་བགྱི་སྟེ།། ཟེར་གསུངས་ཡོད་དོ་བཟུམ་སྦེ་སྤྱོད་ཤེས་དགོ་པའི་ཁར་ བཅའ་བ་

འབད་བཞག་བཅའ་བཞག་ཟེརཝ་ད་ཡང་ དཔེར་ན་ རྩ་བར་སྡོདན་བྱི་ལི་བསྣས། ཡར་ལོངན་ལྷང་ཁུག་བཏེག། ཕར་འགྱོནི་ རྫེ་ཀོ་འདྲུད།ཟེར་དོ་བཟུམ་སྦེ་མེན་པར་འབད་བཞག་གཟབ་ཏོག་ཏོ་སྦེ་འབད་ནི། འདི་བཟུམ་སྦེ་ འགྲོ་ལུགས་སྡོད་ལུགས་ནང་ལུ་ཡང་ ལོའི་རྒན་གཞོན་དང་ ཡོན་ཏན་གྱི་མཐོ་དམན། ཏོག་གོ་སའི་ཆེ་ཆུང་དང་ ཕམ་བུ་གཞིའི་དག་སྣང་ ལ་སོགས་པ་ལས་བརྟེན་ཏེ་ ལམ་འགྱོ་ནི་དང་རྩ་བར་སྡོད་ཐངས་ཚུ་མ་འདྲཝ་སྦེ་ཡོདཔ་ཨིན།

གཉིས་པ་ ངག་གི་སྒྲིག་ཟེར་མི་འདི་ གཙོ་བོ་ བྱཱར་གསུམ་ཆུའི་ཉེན།། དགུན་གསུམ་མེའི་ཉེན།། གཏན་ཀྱང་ཁ་ཡི་ཉེན།། ཟེར་དོ་བཟུམ་ངག་ཐོག་ལས་ཡུལ་དུས་དང་བསྟུན་ཏེ་ བློ་ག་ཅི་ར་སླབ་རུང་ དུས་རྟག་བུ་ར་དྲན་པ་དང་ཤེས་བཞིན་གྱི་ཐོག་ལས་ སྒྲ་དག་གསལ་གསུམ་དང་ལྡན་པའི་ཁར་ ཚིག་ཡང་ བསྐྱར་བ་མེདཔ་སྦེ་སླབ་དགོཔ་ཨིན། ཁ་མཁསཔ་མིའི་དཔོན། ཟས་ཞིམ་ཅིག་ཟ་རུང་དེ་གིས་ཟ། ཟེར་དོ་བཟུམ་སྦེ་ ང་བཅས་ར་ ཕར་ལོགས་མའི་མི་དང་འབྲེལ་བ་འཐབ་ད་ལུ་ ཁ་ལས་བློ་ཚུ་རྣ་བར་འཛུལ་ཏོག་ཏོ་དང་ སེམས་ཁར་འབབ་ཏོག་ཏོ་སྦེ་སླབ་པ་ཅིན་ ག་ར་གིས་དགའཝ་ཨིན།

ཆོས་དང་འཇིག་རྟེན་ག་ཅིའི་ཐད་ལས་འབད་རུང་ སེམས་ནི་ཀུན་ལ་དབང་བྱེད་རྒྱལ་པོ་འདྲ།། ལུས་ངག་དགེ་སྡིག་ཀུན་གྱི་གཡོག་པོ་ཡིན།།ཟེར་གསུངས་ཡོདཔ་བཟུམ་སྦེ་ སྒྲིག་ལམ་རྣམ་གཞག་ནང་ལུ་ གཙོ་ཆེ་ཤོས་ར་ སེམས་ཀྱི་སྒྲིག་ལམ་འདི་ཨིན། ག་ཅི་སྦེ་ཟེར་བ་ཅིན་ ཁ་ལས་སླབ་པའི་གཏམ་ ཧན་དང་མི་ཧན་གྱི་རྣམ་གཞག་དང་ ལུས་ཀྱི་སྤྱོད་ལམ་གཟབ་དང་མི་གཟབ་ཀྱི་ཁྱད་པར་ཚུ་ག་ར་ སེམས་ཀྱི་མནོ་ལུགས་བཟང་ངན་ལུ་བརྟེན་ཏེ་བྱུངམ་འབད་ནི་འདི་གིས་ཨིན། གཙོ་བོ་སེམས་ཀྱི་ཀུན་སློང་བཟང་པོའི་ཐོག་ལས་ དཀོན་མཆོག་གསུམ་ལུ་ཚེ་འདི་ཕྱི་གཉིས་ཀྱི་སྐྱབས་གནས་ སླུ་བ་མེདཔ་ཨིནམ་ཤེས་ཏེ་ ཕྱིར་མི་ལྡོག་པའི་དད་པ་དང་། ཚེ་ད་རེས་མགོ་གཏད་སའི་གོངམ་དང་ལུས་སྐྱེད་བསྲིངས་པའི་ཕ་མ་ ཡོན་ཏན་སྟོན་པའི་བླ་སློབ་ བརྩེ་གདུང་ཅན་གྱི་སྤུན་མཆེད་ སྐྱིད་རོགས་དང་སྡུག་རོགས་འབད་བའི་གཉེན་གྲོགས་དང་ ལྟ་ལྟོ་ཚང་ཚུ་ གཅིག་ཁར་འཛོམས་མི་འདི་ཡང་ ཚེ་སྔོན་གྱི་སྨོན་ལམ་རྒྱ་ཆེ་བའི་སྟབས་ཀྱིས་འཛོམས་ཨིནམ་ལས།

བྱང་སེམས་མིའི་གཟུགས་སུ་བྱོན་པའི་ གོང་མ་བཀའ་དྲིན་ཅན་ལུ་གུས་བཀུར་དང་བཅས་པའི་སྒོ་ལས་ ཅི་གསུངས་བཀའ་བཞིན་སྒྲུབ་ནི་དང་། དྲིན་ཅན་གྱི་ཕ་མ་ལུ་ཞབས་ཏོག་ བཀའ་དྲིན་ཅན་གྱི་བླ་སློབ་ལུ་ མི་འགྱུར་བའི་དད་པ་ སྤུན་མཆེད་དང་གཉེན་གྲོགས་ ལྟ་ལྟོ་ཚང་ཚུ་ལུ་ ལས་རྒྱུ་འབྲས་དང་ ཐ་དམ་ཚིག་བསྟེན་ཏེ་ དུས་ནམ་ར་འབད་རུང་ སེམས་ཀྱིས་སྐྱིད་སྡུག་འདྲ་མཉམ་གྱི་ཀུན་སློང་བཟང་པོ་བསྐྱེད་དགོཔ་ཨིན།

(ཁ) ༡) དོམ་ལྟོགསཔ་ ཤ་དང་འཕྱད་ཕྱདཔ་བཟུམ་ ཟེར་བའི་བཞེས་སྒོ་ཟ་ཐངས་ཀྱི་འབད་བཞག་འདི་ ག་ཅི་བཟུམ་ཅིག་ལུ་གོཝ་སྨོ? དཔེ་དང་སྦྲགས་ཏེ་བྲིས། (སྐུགས་ 4)', 'བཞེས་སྒོ་ཟ་བའི་སྐབས་ ལྟོགས་པའི་དོམ་ཅིག་ ཤ་དང་འཕྱད་པ་ཅིན་ ཧན་དྲགས་ཏེ་ ཟ་དོ་བཟུམ་ འདོད་ཆགས་ཆེ་བའི་ཐོག་ལས་ མགྱོགས་དྲགས་ ཁ་ལས་སྒྲ་ཕྱུང་སྟེ་ མི་གཞན་ལུ་ བརྩི་མཐོང་མེད་པར་ཟ་མི་ལུ་གོཝ་ཨིན། དཔེར་ན་ སྟོན་མོའི་སྐབས་ མགྲོན་པོ་ཚུ་ཚང་མ་ མ་ལྷོད་པའི་ཧེ་མ་ར་ རང་གིས་ ཁ་ཟས་ལེ་ཤ་ བླངས་ཏེ་ ཧན་དྲགས་ཟ་མི་འདི་ སྒྲིག་ལམ་དང་མ་མཐུན་པའི་ ཟ་ཐངས་ཨིན།', null, '[{"point": "དོན་དག། བཞེས་སྒོ་ ཧན་དྲགས་ཏེ་ འདོད་ཆགས་ཆེ་སྟེ་ མགྱོགས་དྲགས་ཟ་ནི། ཟ་ཐངས་ཀྱི་སྤྱོད་ལམ་ ཡང་ན་ ཕར་ལོགས་ཀྱི་མི་ལུ་ བརྩི་མཐོང་མེདཔ།", "marks": 2}, {"point": "དཔེ་ ཁ་གསལ།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2023-cp', 1, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.0, 2 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཁ) ༢) བྱཱར་གསུམ་ཆུའི་ཉེན། དགུན་གསུམ་མེའི་ཉེན། ཟེར་མི་གི་ གོ་དོན་འགྲེལ་བཤད་བྲིས། (སྐུགས་ 4)', 'བྱཱར་ཁ་ཟླཝ་གསུམ་ ཆརཔ་ཆེཝ་ལས་ ཆུ་ལོག་དང་ ས་རུད་ཀྱི་ཉེན་ཁ་ཡོདཔ་དང་ དགུན་ཁ་ཟླཝ་གསུམ་ ས་གནས་སྐམ་སྟེ་ རླུང་ཆེཝ་ལས་ མེ་སྐྱོན་གྱི་ཉེན་ཁ་ཡོདཔ་ཨིན། ཨིན་རུང་ ཁ་ལས་ཐོན་པའི་བློ་གི་ཉེན་ཁ་འདི་ དུས་ཨ་རྟག་ར་ཡོདཔ་ལས་ ངག་གི་སྒྲིག་ལམ་ལུ་ དྲན་པ་དང་ཤེས་བཞིན་བཞག་དགོཔ་སྟོནམ་ཨིན།', null, '[{"point": "བྱཱར་ཁ་ ཆརཔ་ཆེ་སྟེ་ ཆུ་ལོག་ དང་ ས་རུད་ཀྱི་ཉེན་ཁ།", "marks": 1.5}, {"point": "དགུན་ཁ་ ཁ་ཐ་ སྐམ་སྟེ་ མེ་སྐྱོན་གྱི་ཉེན་ཁ།", "marks": 1.5}, {"point": "གཏན་ཀྱང་ཁ་ཡི་ཉེན་ - ངག་གི་སྒྲིག་ལམ་གྱི་གལ་གནད།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2023-cp', 2, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.0, 2 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཁ) ༣) སེམས་ནི་ཀུན་ལ་དབང་བྱེད་རྒྱལ་པོ་འདྲ།། ལུས་ངག་དགེ་སྡིག་ཀུན་གྱི་གཡོག་པོ་ཡིན།། ཟེརཝ་ད་ སེམས་འདི་རྒྱལཔོ་དང་ འདྲ་བའི་ཁར་ ལུས་དང་ངག་གཉིས་གཡོག་པོ་ག་དེ་སྦེ་ཨིནམ་སྨོ? ཁྱོད་རའི་སེམས་ཀྱིས་དཔྱད་དེ་བྲིས། (སྐུགས་ 4)', 'རྒྱལཔོ་གིས་ བཀའ་གནང་བ་ཅིན་ གཡོག་པོ་ཚུ་གིས་ བཀའ་བཞིན་སྒྲུབ་དོ་བཟུམ་ སེམས་ཀྱིས་ ག་ཅི་མནོ་ཡི་ག་ ལུས་ཀྱིས་ བྱ་བ་དང་ ངག་གིས་ གཏམ་ཚུ་ དེ་དང་འཁྲིལ་ཏེ་ འབདཝ་ཨིན། དཔེར་ན་ སེམས་ནང་ བརྩེ་བ་བསྐྱེད་པ་ཅིན་ ལུས་ཀྱིས་ མི་ལུ་ རོགས་རམ་འབདཝ་དང་ ངག་གིས་ གཏམ་འཇམ་ཏོང་ཏོ་ སླབཔ་ཨིན། སེམས་ནང་ ཁྲོ་བ་བསྐྱེད་པ་ཅིན་ ལུས་ངག་གིས་ ཐབ་འཁྲུག་དང་ ཚིག་རྩུབ་ཚུ་བྱུངམ་ཨིན། དེ་འབདཝ་ལས་ དགེ་སྡིག་ག་ར་ སེམས་ལུ་ རག་ལསཔ་ཨིན།', null, '[{"point": "སེམས་ཀྱིས་ བཀའ་བཀོད་/ ཀུན་སློང་བཟོཝ་ཨིན། ལུས་ངག་གིས་ དེ་དང་འཁྲིལ་ཏེ་ ལཱ་འབདཝ་ཨིན།", "marks": 2}, {"point": "དཔེ་ (ཀུན་སློང་བཟང་པོ་ - བྱ་བ་ལེགས་ཤོམ། ངན་པ་ - སྡིག་པ)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2023-cp', 3, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.0, 2 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཁ) ༤) ཐ་དམ་ཚིག་དང་ སྤྱི་སེམས་ཟེར་མི་གཉིས་ལུ་ཁྱད་པར་ཡོད་ག? ག་དེ་སྦེ? (སྐུགས་ 4)', 'ཁྱད་པར་ཡོད། ཐ་དམ་ཚིག་ཟེར་མི་འདི་ བླ་མ་ ཕ་མ་ གོངམ་ སློབ་དཔོན་ གཉེན་གྲོགས་ཚུ་དང་ ཞལ་འཆམ་དང་ ཡིད་ཆེས་ ཁས་བླངས་ཚུ་ ཉམས་མེད་སྦེ་ བདག་འཛིན་འཐབ་ནི་ལུ་གོཝ་ཨིན། སྤྱི་སེམས་ཟེར་མི་འདི་ རང་གི་ཁེ་ཕན་ལས་ མི་སྡེ་དང་ རྒྱལ་ཁབ་ཀྱི་ ཁེ་ཕན་ གཙོ་བོར་བཟུང་སྟེ་ ཞབས་ཏོག་ཞུ་བའི་སེམས་ཨིན། ཐ་དམ་ཚིག་འདི་ མི་ངོ་དང་མི་ངོའི་བར་ན་ འབྲེལ་བ་ ཨིནམ་དང་ སྤྱི་སེམས་འདི་ སྤྱི་ཚོགས་ག་ར་ལུ་ ཕན་པའི་ སེམས་ཨིན།', null, '[{"point": "ཐ་དམ་ཚིག - བླ་མ་ ཕ་མ་ གོངམ་ གཉེན་གྲོགས་ཚུ་དང་ ཞལ་འཆམ་/ ཡིད་ཆེས་ ཁས་བླངས་བརྟན་པོ་ བདག་འཛིན་འཐབ་ནི།", "marks": 2}, {"point": "སྤྱི་སེམས - རང་དོན་ལས་ སྤྱི་དོན་ (མི་སྡེ་ རྒྱལ་ཁབ་) གཙོ་བོར་བཟུང་བའི་སེམས། ཁྱད་པར་ ཁ་གསལ།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2023-cp', 4, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.0, 2 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཁ) ༥) དཔལ་ལྡན་འབྲུག་པའི་ སྒྲིག་ལམ་རྣམ་གཞག་ གོམས་སྦྱང་ཡོད་མི་དང་མེད་མི་གི་བར་ན་ ཁྱད་པར་བཞི་བྲིས། (སྐུགས་ 4)', '༡. གོམས་སྦྱང་ཡོད་མི་གིས་ བཞེས་སྒོ་ཟ་བའི་སྐབས་ གཟབ་ཏོག་ཏོ་སྦེ་ཟཝ་ཨིན། མེད་མི་གིས་ ཧན་དྲགས་ཏེ་ཟཝ་ཨིན། ༢. ཡོད་མི་གིས་ ལོ་དང་ གོ་གནས་ཀྱི་ རིམ་པ་དང་འཁྲིལ་ཏེ་ སྡོད་ནི་དང་ ལམ་འགྱོ་ཤེསཔ་ཨིན། མེད་མི་གིས་ ཤེས་ནི་མེད། ༣. ཡོད་མི་གིས་ ཁ་སླབ་པའི་སྐབས་ ཞེ་ས་དང་ གཏམ་འཇམ་ཏོང་ཏོ་སླབཔ་ཨིན། མེད་མི་གིས་ ཚིག་རྩུབ་ སླབཔ་ཨིན། ༤. ཡོད་མི་གིས་ ཕ་མ་ བླ་སློབ་ གོངམ་ཚུ་ལུ་ གུས་ཞབས་ཡོདཔ་དང་ ཀུན་སློང་བཟང་པོ་ཡོདཔ་ཨིན། མེད་མི་ལུ་ གུས་ཞབས་ཉུངམ་ཨིན།', null, '[{"point": "ཁྱད་པར་ ༤ (ཁ་ཟས་ཟ་ཐངས། སྡོད་ཐངས་/ འགྲོ་ཐངས། ཁ་སླབ་ཐངས། གུས་ཞབས་/ བསམ་སྤྱོད།) རེ་ལུ་ ༡", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2023-cp', 5, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.0, 2 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཀ) འོག་གི་དྲི་བ་རེ་ལུ་ ལན་བཞི་རེ་ཡོད་ས་ལས་ ལན་ངོ་མ་འདི་ གདམ་ཁ་རྐྱབ་སྟེ་བྲིས། (སྐུགས་ ༥x༡=༥)
༡) བཟའ་བཅའ་འགྲོ་གསུམ་ཟེར་མི་འདི། ཀ ནང་གི་སྒྲིག་ལམ་ཨིན། ཁ ལུས་ཀྱི་སྒྲིག་ལམ་ཨིན། ག ངག་གི་སྒྲིག་ལམ་ཨིན། ང ཡིད་ཀྱི་སྒྲིག་ལམ་ཨིན།
༢) ཁ་ཟས་སྨན་དང་འདྲ་བར་རིག་པ་ཡིས།། འདོད་ཆགས་ཞེ་སྡང་མེད་པར་བསྟེན་བགྱི་སྟེ།། ཟེར་མི་འདི། ཀ བཞེས་སྒོ་འདི་ ག་ཐོབ་སྦེ་ཟ་ནི་མེན་པར་ རང་གི་དྭངས་ཁ་དང་འཁྲིལ་ཏེ་ཟ་དགོ་ཟེརཝ་མས། ཁ བཞེས་སྒོ་འདི་ གཙང་བཙོག་གི་དབྱེ་བ་ཕྱེ་སྟེ་མེན་པར་ རང་གི་གདོང་ཁར་ག་ཅི་ཡོདཔ་ཅིག་ཟ་དགོ་ཟེརཝ་མས། ག བཞེས་སྒོ་འདི་ འདོད་པ་ཆེ་བའི་སྒོ་ལས་ཟ་ནི་མེན་པར་ གཟུགས་ལུ་ཕན་པའི་སྨན་ཅིག་བཟུམ་སྦེ་ཟ་དགོ་ཟེརཝ་མས། ང བཞེས་སྒོ་འདི་ འདོད་པ་ཆེ་བའི་སྒོ་ལས་ཕངས་སེམས་མེད་པར་ཁ་ཟས་ལག་ཟས་ཚུ་རྒྱུན་མ་ཆད་པར་ཟ་དགོ་ཟེརཝ་མས།
༣) (New question) ཡིག་རྒྱུགས་དང་འཁྲིལ་བ་ཅིན་ སྒྲིག་ལམ་རྣམ་གཞག་ནང་ གཙོ་ཆེ་ཤོས་ཅིག་ ག་འདི་སྨོ? ཀ ལུས་ཀྱི་སྒྲིག་ལམ། ཁ ངག་གི་སྒྲིག་ལམ། ག སེམས་ཀྱི་སྒྲིག་ལམ། ང ཟས་ཀྱི་སྒྲིག་ལམ།
༤) ཕྱིར་མི་ལྡོག་པའི་དད་པ་ ཟེར་བ་ཅིན། ཀ འགྱུར་བ་མེད་པའི་ཡིད་ཆེས་ལུ་གོཝ་ཨིན། ཁ ཕྱི་ཁར་མ་འཐོན་པའི་མོས་གུས་ལུ་གོཝ་ཨིན། ག ལོག་ཅི་ལོག་ཅི་བསྐྱེད་པའི་དད་པ་ལུ་གོཝ་ཨིན། ང དོགས་པ་དང་བཅས་པའི་དད་པ་ཡིད་ཆེས་ལུ་གོཝ་ཨིན།
༥) གཏན་ཀྱང་ཁ་ཡི་ཉེན། ཟེར་མི་འདིའི་དོན་དག་འབད་བ་ཅིན་ དུས་ཨ་རྟག་ར། ཀ ཁ་མ་ཤེས་པ་ལས་བརྟེན་པའི་ཉེན་ཁ་ཡོད་ཟེརཝ་མས། ཁ ཁ་ལས་འཐོན་པའི་བློ་ལས་བརྟེན་པའི་ཉེན་ཁ་ཡོད་ཟེརཝ་མས། ག ཁ་སླབ་མ་ཤེས་པའི་རྣམ་འགྱུར་ལས་བརྟེན་པའི་ཉེན་ཁ་ཡོད་ཟེརཝ་མས། ང ཁ་ཅུང་སོར་གསུམ་འདི་མ་སྤར་བ་ལས་བརྟེན་པའི་ཉེན་ཁ་ཡོད་ཟེརཝ་མས། (སྐུགས་ 5)', '༡) ཁ  ༢) ག  ༣) ག  ༤) ཀ  ༥) ཁ', null, '[{"point": "༡) ཁ", "marks": 1}, {"point": "༢) ག", "marks": 1}, {"point": "༣) ག (new)", "marks": 1}, {"point": "༤) ཀ", "marks": 1}, {"point": "༥) ཁ", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2023-cp', 6, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 1.0, 3 from me_q where key = 'C6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ག) འོག་གི་མིང་ཚིག་གི་རྣམ་གྲངས་ གོང་གི་ཡིག་རྒྱུགས་ནང་ལས་འཚོལ་ཏེ་བྲིས། (སྐུགས་ ༥x༡=༥)
༡) ཨ་རྟག། ༢) (New) ཁ་ཟས། ༣) བསྙེན་བཀུར། ༤) ཙིགཔ་ཟ་ནི། ༥) གོ་གནས། (སྐུགས་ 5)', '༡) དུས་རྟག་བུ། ༢) བཞེས་སྒོ། ༣) གུས་བཀུར། ༤) ཞེ་སྡང་། ༥) ཏོག་གོ་ས། (Claude''s answers: check)', null, '[{"point": "༡) དུས་རྟག་བུ་ (ཡང་ན་ དུས་ནམ་ར)", "marks": 1}, {"point": "༢) བཞེས་སྒོ། (new)", "marks": 1}, {"point": "༣) གུས་བཀུར།", "marks": 1}, {"point": "༤) ཞེ་སྡང་།", "marks": 1}, {"point": "༥) ཏོག་གོ་ས།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2023-cp', 7, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 1.0, 3 from me_q where key = 'C7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ང) འོག་གི་མིང་ཚིག་ ༥ གི་རྗོད་ཚིག་བཟོ། (ཡིག་རྒྱུགས་ནང་ལས་ འདྲ་བཤུས་ཕབ་མི་ཆོག) (སྐུགས་ ༥x༡=༥)
༡) དམ་ཚིག། ༢) འདྲ་མཉམ། ༣) ཀུན་སློང་། ༤) དད་པ། ༥) སྐྱབས་གནས། (སྐུགས་ 5)', '༡) སློབ་ཕྲུག་གིས་ སློབ་དཔོན་དང་གཅིག་ཁར་ དམ་ཚིག་གཙང་དགོ། ༢) སློབ་དཔོན་གྱིས་ སློབ་ཕྲུག་ག་ར་ལུ་ འདྲ་མཉམ་སྦེ་ བལྟ་དགོ། ༣) ལཱ་ག་ཅི་འབད་རུང་ ཀུན་སློང་བཟང་པོ་ཡོད་དགོ། ༤) ཨ་ཞང་ ཆོས་ལུ་ དད་པ་ཆེཝ་ཨིན། ༥) སངས་རྒྱས་ཆོས་ཚོགས་འདི་ ང་བཅས་ཀྱི་ སྐྱབས་གནས་ཨིན།', null, '[{"point": "༡) དམ་ཚིག། རྗོད་ཚིག་ཁ་གསལ།", "marks": 1}, {"point": "༢) འདྲ་མཉམ།", "marks": 1}, {"point": "༣) ཀུན་སློང་།", "marks": 1}, {"point": "༤) དད་པ།", "marks": 1}, {"point": "༥) སྐྱབས་གནས།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2023-cp', 8, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 1.0, 3 from me_q where key = 'C8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'translation', 'འོག་ལུ་ཨིང་སྐད་ནང་བཀོད་ཡོད་མི་འདི་ རྫོང་ཁའི་ཐོག་ལུ་སྐད་སྒྱུར་འབད། (སྐུགས་ ༡༥)

Following the civil servants'' pay rise, private schools are once again facing the challenges of losing experienced teachers. According to the school authorities, teachers are considering joining as contract teachers in government schools or going abroad. This they say, could directly impact the quality of education in the private school. Karma Academy in Paro was quick to adjust the salary packages for approximately 50 of its staff who received a salary raise base on their previous salary. The Principal of Karma Academy, explained that academy granted a raise of Nu, 17,500 to newly recruited and young teachers whose previous salary was below Nu, 30,000. Private school rely solely on student enrolment and associated fees. Schools are not permitted to raise the fee as per their convenience. As private schools are compelled to review their employee salaries despite the financial limitation, experts say that this would place a direct burden on parents, particularly those working in the private sector. The financial health of private schools has been weakened by the decline in student enrollment over the years due to the removal of the cut-off point by the current government.', 'ལན་གྱི་དཔེ།
གཞུང་གི་ཞི་གཡོག་པ་ཚུ་གི་ གླ་ཆ་ཡར་སེང་འབད་ཞིནམ་ལས་ སྒེར་གྱི་སློབ་གྲྭ་ཚུ་ལུ་ ཉམས་མྱོང་ཅན་གྱི་སློབ་དཔོན་ཚུ་ ཤོར་བའི་གདོང་ལེན་ ལོག་སྟེ་འཐོན་ཏེ་ཡོདཔ་ཨིན། སློབ་གྲྭའི་འགོ་དཔོན་ཚུ་གི་ཐོག་ལས་ སློབ་དཔོན་ཚུ་གིས་ གཞུང་གི་སློབ་གྲྭ་ཚུ་ནང་ གན་རྒྱ་སློབ་དཔོན་སྦེ་ འཛུལ་ནི་ ཡང་ན་ ཕྱི་རྒྱལ་ལུ་འགྱོ་ནིའི་ འཆར་གཞི་བརྩམས་དོ་ཡོདཔ་ཨིན། འདི་གིས་ སྒེར་གྱི་སློབ་གྲྭ་ཚུ་ནང་ ཤེས་རིག་གི་ སྤུས་ཚད་ལུ་ ཐད་ཀར་ ཤུགས་རྐྱེན་ཐེབས་འོང་ཟེར་ ཁོང་གིས་སླབ་ཨིན། སྤ་རོ་ ཀརྨ་ཨེ་ཀ་ཌེ་མི་གིས་ ཧེ་མའི་གླ་ཆ་ལུ་གཞི་བཞག་སྟེ་ ལས་བྱེད་ ༥༠ དེ་ཅིག་གི་ གླ་ཆ་ མགྱོགས་པ་ར་ བསྒྱུར་བཅོས་འབད་ཡི། ཀརྨ་ཨེ་ཀ་ཌེ་མི་གི་ སློབ་དཔོན་འགོ་དཔོན་གྱིས་ ཧེ་མའི་གླ་ཆ་ དངུལ་ཀྲམ་ ༣༠,༠༠༠ གི་འོག་ལུ་ཡོད་མི་ ལས་གསར་དང་ ན་གཞོན་སློབ་དཔོན་ཚུ་ལུ་ དངུལ་ཀྲམ་ ༡༧,༥༠༠ ཡར་སེང་འབད་ཡི་ཟེར་ གསལ་བཤད་འབད་ཡི།
སྒེར་གྱི་སློབ་གྲྭ་ཚུ་ སློབ་ཕྲུག་གི་ཐོ་བཀོད་དང་ དེ་དང་འབྲེལ་བའི་ སློབ་ཡོན་ལུ་རྐྱངམ་ཅིག་ བརྟེན་དོ་ཡོདཔ་ཨིན། སློབ་གྲྭ་ཚུ་གིས་ སློབ་ཡོན་ རང་སོའི་བདེ་བ་དང་འཁྲིལ་ཏེ་ ཡར་སེང་འབད་མི་ཆོག། དངུལ་འབྲེལ་གྱི་དམ་འཛིན་ཡོད་རུང་ སྒེར་གྱི་སློབ་གྲྭ་ཚུ་གིས་ ལས་བྱེད་ཚུ་གི་ གླ་ཆ་ བསྐྱར་ཞིབ་འབད་དགོཔ་ཐོན་མི་འདི་གིས་ ཕ་མ་ ཁྱད་པར་དུ་ སྒེར་གྱི་ལས་སྡེ་ནང་ ལཱ་འབད་མི་ཚུ་ལུ་ ཐད་ཀར་ འགན་ཁུར་བཀལ་འོང་ཟེར་ མཁས་མཆོག་ཚུ་གིས་སླབ་ཨིན། ད་ལྟོའི་གཞུང་གིས་ སྐུགས་ཚད་ (cut-off point) བཏོན་བཏང་མི་ལས་བརྟེན་ ལོ་ཤུལ་མར་ སློབ་ཕྲུག་གི་ཐོ་བཀོད་ ཉུང་སུ་སོང་སྟེ་ སྒེར་གྱི་སློབ་གྲྭ་ཚུ་གི་ དངུལ་འབྲེལ་གནས་སྟངས་ ཉམས་ཏེ་ཡོདཔ་ཨིན།', null, '[{"point": "དོན་ཚན་དང་པ་ - གཞུང་གི་ཞི་གཡོག་པའི་ གླ་ཆ་ཡར་སེང་གི་ཤུལ་ལས་ སྒེར་གྱི་སློབ་གྲྭ་ཚུ་ནང་ ཉམས་མྱོང་ཅན་གྱི་སློབ་དཔོན་ཤོར་བའི་ གདོང་ལེན། གཞུང་གི་སློབ་གྲྭ་ནང་ གན་རྒྱ་སློབ་དཔོན་ ཡང་ན་ ཕྱི་རྒྱལ།", "marks": 4}, {"point": "ཀརྨ་ཨེ་ཀ་ཌེ་མི་ (སྤ་རོ) གིས་ ལས་བྱེད་ ༥༠ དེ་ཅིག་གི་ གླ་ཆ་ བསྒྱུར་བཅོས། གླ་ཆ་ དངུལ་ཀྲམ་ ༣༠,༠༠༠ གི་འོག་ལུ་ཡོད་མི་ སློབ་དཔོན་གསརཔ་ཚུ་ལུ་ དངུལ་ཀྲམ་ ༡༧,༥༠༠ ཡར་སེང་།", "marks": 4}, {"point": "སྒེར་གྱི་སློབ་གྲྭ་ཚུ་ སློབ་ཕྲུག་གི་ཐོ་བཀོད་དང་ སློབ་ཡོན་ལུ་རྐྱངམ་ཅིག་ བརྟེནམ། སློབ་ཡོན་ རང་མོས་སྦེ་ ཡར་སེང་འབད་མི་ཆོག། ཕ་མ་ལུ་ འགན་ཁུར། སྐུགས་ཚད་ (cut-off) བཏོན་བཏང་ནི་ལས་ སློབ་ཕྲུག་ཉུང་སུ།", "marks": 5}, {"point": "ཚིག་སྦྱོར་དང་ ཡིག་སྦྱོར་ ངེས་བདེན།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'translation'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'T1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'T1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 8.5, 1 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 4.5, 2 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 2.0, 3 from me_q where key = 'T1';
commit;

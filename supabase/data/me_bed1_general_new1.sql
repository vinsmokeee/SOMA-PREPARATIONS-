-- ME B.Ed. Paper I (General Graduates, Dzongkha): new questions, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'dzongkha'), 'essay', 'Essay' on conflict (subject_id, slug) do nothing;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'འོག་ལུ་བཀོད་ཡོད་པའི་ འབྲི་རྩོམ་ དོན་ཚན་གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ཚིག་འབྲུ་ ༦༠༠ གི་ནང་བསྡུ་ཞིནམ་ལས་བྲིས། (བརྗོད་དོན་ལུ་སྐུགས་ ༡༧། ཚིག་སྦྱོར་ལུ་སྐུགས་ ༨། འབྲི་བཀོད་ལུ་སྐུགས་ ༥།)

ང་བཅས་ཀྱི་སློབ་གྲྭ་དང་ ཁྱིམ་གྱི་མཐའ་སྐོར་ནང་ ཁོར་ཡུག་སྲུང་སྐྱོབ་འབད་ནི་འདི་ ག་ཅི་སྦེ་གལ་ཅན་ཨིན་ན་དང་ སློབ་ཕྲུག་ཚུ་གིས་ ག་དེ་སྦེ་ལས་རིམ་འཐབ་ཚུགསཔ་ཨིན་ན་ བཀོད་དེ་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)
མགོ་བཙུགས། ཁོར་ཡུག་ཟེར་མི་འདི་ ང་བཅས་ཀྱི་མཐའ་སྐོར་གྱི་ས་ཆ་ ཆུ་ རླུང་ ཤིང་ནགས་ དྲེལ་སྲོག་ཚུ་ག་ར་ཨིན། ཁོར་ཡུག་ལེགས་ཤོམ་མེད་པ་ཅིན་ མི་སྟོབས་ཀྱིས་འཚོ་བ་མི་ཚུགས།
གལ་གནད། ཁོར་ཡུག་གིས་ ང་བཅས་ལུ་ ཟས་དང་ ཆུ་གཙང་མ་ རླུང་སྤྲོ་བ་ཚུ་བྱིན་དོ་ཡོད། ཁོར་ཡུག་ཚར་པ་ཅིན་ ནད་ཡམས་དང་ གནམ་གཤིས་གྱུར་བ་ཚུ་འབྱུང་འོང་། མ་འོངས་པའི་མི་རབས་ཀྱི་དོན་ལུ་ ང་བཅས་ཀྱིས་ བདག་འཛིན་འཐབ་དགོ།
སློབ་ཕྲུག་གི་ལས་རིམ། སློབ་གྲྭའི་ནང་ ཤིང་འདབ་བཙུགས་ནི་དང་ སྙིགས་མ་ ཁ་བཀར་སྦེ་བཞག་ནི། སྤྱོད་ཚར་པའི་ཡིག་ཆ་དང་པླསྟིཀ་ བསྐྱར་སྤྱོད་འབད་ནི། ཆུ་དང་གློག་མེ་ མ་དགོ་པར་མ་བཏང་བར་ཉེས་སྤྲོད་གཏང་ནི། ཁྱིམ་ནང་ཡང་ འདི་བཟུམ་ཅིག་ གྲོགས་པོ་ཚུ་དང་ མི་ཁྱིམ་ལུ་སྟོན་ནི།
འགན་ཁུར། མི་རེ་རེ་གིས་ རང་གི་ཁུར་ཚད་ཁྱད་པར་མེད་པའི་ ལཱ་ཅིག་འབད་བ་ཅིན་ ཚོགས་པ་ཧྲིལ་པོ་གི་ཁྱད་པར་བཟང་པོ་ཐོན་འོང་།
མཇུག་བསྡུ། ཁོར་ཡུག་སྲུང་སྐྱོབ་ཟེར་མི་འདི་ ཚེས་གྲངས་ཅིག་ནང་རྐྱངམ་ཅིག་མེན་པར་ ཉིན་རེ་བཞིན་གྱི་སྤྱོད་ལམ་ཨིན། ང་བཅས་ག་ར་གིས་ ད་རིས་ནས་འགོ་བཙུགས་དགོ།', null, '[{"point": "མགོ་བཙུགས། ཁོར་ཡུག་ཟེར་མི་གི་དོན་དང་ གལ་གནད་ངོ་སྤྲོད།", "marks": 4}, {"point": "ཁོར་ཡུག་སྲུང་སྐྱོབ་ཀྱི་གལ་གནད། (འཚོ་བའི་རྟེན། ཆུ་དང་རླུང་། ནད་གཞི་ཉུང་བ། མ་འོངས་པའི་མི་རབས་ལུ་བཞག་ནི།) དཔེ་དང་བཅས།", "marks": 10}, {"point": "སློབ་ཕྲུག་གིས་འཐབ་ཚུགས་པའི་ལས་རིམ། (ཤིང་འདབ་བཙུགས་ནི། སྙིགས་མ་ལེགས་ཤོམ་སྦེ་བཀོ་ནི། ཆུ་དང་གློག་གཅོག་ནི། བསྐྱར་སྤྱོད།) ལག་ལེན་གྱི་དཔེ་ཚུ།", "marks": 10}, {"point": "རང་གི་སྒེར་གྱི་འགན་ཁུར་དང་ ཚོགས་པའི་མཉམ་འབྲེལ།", "marks": 3}, {"point": "མཇུག་བསྡུ།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 30,
    3240, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["New question written by Claude. Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'NE1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 16.5, 1 from me_q where key = 'NE1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 9.0, 2 from me_q where key = 'NE1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 4.5, 3 from me_q where key = 'NE1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'འོག་ལུ་བཀོད་ཡོད་པའི་ འབྲི་རྩོམ་ དོན་ཚན་གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ཚིག་འབྲུ་ ༦༠༠ གི་ནང་བསྡུ་ཞིནམ་ལས་བྲིས། (བརྗོད་དོན་ལུ་སྐུགས་ ༡༧། ཚིག་སྦྱོར་ལུ་སྐུགས་ ༨། འབྲི་བཀོད་ལུ་སྐུགས་ ༥།)

དེབ་ལྷག་སྲོལ་ འཕེལ་རྒྱས་གཏང་ནི་འདི་ ག་ཅི་སྦེ་གལ་ཅན་ཨིན་ན་དང་ སློབ་ཕྲུག་ཚུ་གི་ནང་ དེབ་ལྷག་སྲོལ་འཕེལ་རྒྱས་གཏང་ནི་ལུ་ སློབ་དཔོན་དང་ སྤུན་ཆ་ ཕ་མིའི་འགན་ཁུར་ག་ཅི་ཨིན་ན་ བཀོད་དེ་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)
མགོ་བཙུགས། དེབ་ཟེར་མི་འདི་ ཤེས་ཡོན་གྱི་ཚོང་མཛོད་ཅིག་ཨིན། ད་རིས་ ཁ་པར་དང་ ཨིན་ཊར་ནེཊ་གིས་ དུས་ཚོད་ལེ་ཤ་བཟུང་སྟེ་ སློབ་ཕྲུག་ལེ་ཤ་གིས་ དེབ་ཀློག་མི་ཉུང་དོ་ཡོད།
ཕན་ཡོན། དེབ་ལྷག་པ་ཅིན་ ཚིག་མཛོད་ཡར་རྒྱས་འགྱོཝ་ཨིནམ་ལས་ བརྗོད་པ་དང་ འབྲི་བཀོད་ལེགས་འགྱོ། བསམ་བློ་རྒྱ་ཆེ་ཞིནམ་ལས་ གནས་ཚུལ་མང་རབས་ཤེསཔ་འགྱོ། སེམས་ཚ་བའི་སྐབས་ ཞི་བདེ་འཐོབ།
རོགས་རམ། སློབ་དཔོན་གྱིས་ སློབ་ཁང་ནང་ དེབ་ཀློག་པའི་ཚེས་རེ་བསྐྱེད་ནི་དང་ སློབ་གྲྭའི་དེབ་ཁང་ལུ་ སློབ་ཕྲུག་བསྐྱལ་ནི། རང་ཉིད་ཀྱིས་ དེབ་ལྷག་ཐོག་ དཔེ་སྟོན་འབད་ནི། ཕ་མིས་ ཁྱིམ་ནང་ དེབ་ལྷག་ནིའི་དུས་ཚོད་བཞག་ནི་དང་ དེབ་ཉོ་བཏུབ་པ་ཅིན་ ཉོ་ཚུགསཔ། སྤུན་ཆ་ གྲོགས་པོ་ཚུ་གིས་ དེབ་ཚུ་ ཚབ་བརྗེ་འབད་ནི།
དཀའ་ངལ། ཁ་པར་གྱི་དུས་ཚོད་ཚད་འཛིན་འབད་ནི་དང་ དེབ་ཀྱི་ཁུངས་ཉུང་བ་ཅིན་ ཡིག་འཕྲིན་དེབ་ཁང་དང་ ཡིག་ཆ་གློག་རིགས་ཀྱི་དེབ་ཚུ་ཡང་ལག་ལེན་འཐབ་ཚུགས།
མཇུག་བསྡུ། དེབ་ལྷག་སྲོལ་འདི་ ཆུང་ཆུང་ལས་འགོ་བཙུགས་པ་ཅིན་ མི་ཚེ་ཧྲིལ་པོའི་ཕན་ཐོགས་ཅིག་འབྱུང་འོང་། འདི་གི་དོན་ལུ་ ག་ར་གིས་ མཉམ་འབྲེལ་འབད་དགོ།', null, '[{"point": "མགོ་བཙུགས། དེབ་ལྷག་ནིའི་དོན་དང་ ད་ལྟོའི་གནས་སྟངས།", "marks": 4}, {"point": "དེབ་ལྷག་ནིའི་ཕན་ཡོན། (ཤེས་ཡོན་ཡར་དྲག། བརྗོད་པའི་ནུས་པ། བསམ་བློ་རྒྱ་ཆེ། སྤྲོ་བ་དང་ཞི་བདེ།) དཔེ་དང་བཅས།", "marks": 8}, {"point": "སློབ་ཕྲུག་ཚུ་ལུ་ སློབ་དཔོན་ ཕ་མི་ ཁྱིམ་མཚེས་ཀྱིས་ ག་དེ་སྦེ་རོགས་རམ་འབད་ཚུགསཔ། (དེབ་ཁང་། དེབ་ཀློག་པའི་ཚེས་རེ་། དཔེ་སྟོན། དེབ་བསྐུར་ནི།) ལག་ལེན་གྱི་དཔེ་ཚུ།", "marks": 10}, {"point": "དཀའ་ངལ་ (ཁ་པར་དང་ ཨིན་ཊར་ནེཊ་གིས་དུས་ཚོད་བཟུང་ནི། དེབ་ཉུང་བ།) དང་ གཅོད་ཐབས།", "marks": 5}, {"point": "མཇུག་བསྡུ།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 30,
    3240, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["New question written by Claude. Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): new questions, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'NE2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 16.5, 1 from me_q where key = 'NE2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 9.0, 2 from me_q where key = 'NE2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 4.5, 3 from me_q where key = 'NE2';
commit;

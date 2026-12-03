-- ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2019, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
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

རྒྱལ་ཁབ་ཀྱི་སྲུང་སྐྱོང་དང་ རང་དབང་གི་དོན་ལུ་ རང་ལུགས་འབྲུག་པའི་ངོ་རྟགས་ རང་གི་སྐད་ཡིག་དང་ ལམ་སྲོལ་ཚུ་ ཁག་ཆེཝ་ལས་ འདི་ཚུ་ཉམས་མ་བཅུག་པར་ རྒྱུན་སྐྱོང་འབད་ནིའི་དོན་ལུ་ ཐབས་ཤེས་ག་ཅི་བཟུམ་ཅིག་སྟོན་པ་ཅིན་ དྲག་ནི་བཟུམ་སྦེ་ཚོརཝ་མས་? ཁྱོད་རའི་བསམ་འཆར་ཚུ་ཁུངས་སྐྱེལ་ཏེ་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)
མགོ་བཙུགས། རྒྱལ་ཁབ་ཆུང་ཀུ་ཅིག་ ཨིན་པའི་ འབྲུག་གི་ རང་དབང་དང་ སྲུང་སྐྱོང་འདི་ རང་ལུགས་འབྲུག་པའི་ ངོ་རྟགས་ - རྫོང་ཁ་ སྐད་ཡིག་དང་ ལམ་སྲོལ་ - ལུ་ གཞི་བཞགཔ་ཨིན། འཛམ་གླིང་ ཆ་མཉམ་ ཕན་ཚུན་ འབྲེལ་བ་ ཡར་སེང་འགྱོ་བའི་ དུས་ཚོད་ནང་ དེ་ཚུ་ ཉམས་འགྱོ་ནིའི་ ཉེན་ཁ་ཡོད།
ཐབས་ཤེས། ༡. ཁྱིམ་ནང་ ཕ་མ་ཚུ་གིས་ ཨ་ལོ་ཚུ་དང་ རྫོང་ཁ་ ཡང་ན་ རང་གི་ ཁ་སྐད་ སླབ་ནི། ༢. སློབ་གྲྭ་ནང་ རྫོང་ཁ་ སློབ་སྟོན་ ཉམས་དགའ་ཏོག་ཏོ་སྦེ་ འབད་དེ་ རྩོམ་རིག་ ཤེས་བྱ་ རྩེད་རིགས་ཚུ་ གཙོ་བོར་བཏོན་ནི། ༣. གཞུང་དང་ སྒེར་གྱི་ ལས་སྡེ་ཚུ་ནང་ ཡིག་ཆ་དང་ ཚོགས་འདུ་ རྫོང་ཁའི་ཐོག་ འབད་ནི། ༤. བརྡ་དོན་འཕྲུལ་རིག་ (ལྷན་འཁོར། ཡོངས་འབྲེལ) ནང་ རྫོང་ཁ་ ལག་ལེན་ ཡར་སེང་འབད་ནི། ༥. སྒྲིག་ལམ་རྣམ་གཞག་ གོ་ལ་ ཚེས་བཅུ་ ལ་སོགས་པའི་ ལམ་སྲོལ་ཚུ་ ན་གཞོན་ཚུ་ལུ་ དོན་དག་དང་བཅས་ སྟོན་ནི།
ཉེན་ཁ། ཕྱི་རྒྱལ་གྱི་ བརྙན་འཕྲིན་ ཡོངས་འབྲེལ་ བཟོ་ལྟ་ཚུ་ མང་དྲགས་ཏེ་ ན་གཞོན་ཚུ་གིས་ རང་གི་ སྐད་ཡིག་ ཉུང་སུ་ ལག་ལེན་འཐབ་ནི།
མཇུག་བསྡུ། སྐད་ཡིག་དང་ ལམ་སྲོལ་ ཉམས་མ་བཅུག་པར་ རྒྱུན་སྐྱོང་འབད་ནི་འདི་ འབྲུག་མི་ རེ་རེ་གི་ འགན་ཁུར་ཨིནམ་ལས་ ང་བཅས་ ག་ར་གིས་ ད་ལས་ར་ ལག་ལེན་འཐབ་དགོ།', null, '[{"point": "མགོ་བཙུགས། སྐད་ཡིག་དང་ ལམ་སྲོལ་འདི་ རང་ལུགས་འབྲུག་པའི་ ངོ་རྟགས་དང་ རང་དབང་གི་ གཞི་རྩ་ཨིནམ།", "marks": 4}, {"point": "ཐབས་ཤེས་ ༤-༥ (ཁྱིམ་དང་ སློབ་གྲྭ་ནང་ རྫོང་ཁ་ སླབ་ནི། གཞུང་གི་ ཡིག་ཆ་ རྫོང་ཁའི་ཐོག། བརྡ་དོན་འཕྲུལ་རིག་ནང་ རྫོང་ཁ། སྒྲིག་ལམ་རྣམ་གཞག་དང་ གོ་ལ་ཟེར་ཡོད་པའི་ ལམ་སྲོལ། ཚེས་བཅུ་ ལ་སོགས་པ) ཁུངས་དང་བཅས།", "marks": 15}, {"point": "ཉེན་ཁ་ (ཕྱི་རྒྱལ་གྱི་ ལམ་སྲོལ་ མང་དྲགས་པ། ན་གཞོན་ཚུ་ རྫོང་ཁ་ ཉུང་སུ་ སླབ་པ) དང་ འགན་ཁུར།", "marks": 6}, {"point": "མཇུག་བསྡུ།", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically and against the page images: compare it with the RCSC PDF.", "Close in theme to the 2020 essay 2 (our own songs and sovereignty): the editor may treat it as a repeat."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'E1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'E1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 16.5, 1 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 9.0, 2 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 4.5, 3 from me_q where key = 'E1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'འོག་ལུ་བཀོད་ཡོད་པའི་ འབྲི་རྩོམ་ དོན་ཚན་གཉིས་ལས་ གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ཚིག་འབྲུ་ ༦༠༠ གི་ནང་འཁོད་བྲིས། (སྐུགས་ ༣༠)
(བརྗོད་དོན་ལུ་སྐུགས་ ༡༧། ཚིག་སྦྱོར་ལུ་སྐུགས་ ༨། འབྲི་བཀོད་ལུ་སྐུགས་ ༥།)

ད་རེས་ནངས་པར་ འཛམ་གླིང་ནང་ ཚ་གྱང་ཆེ་ཤོས་གཅིག་ ཚ་དྲོད་ཡར་འཕར་འགྱོ་མི་འདི་ཨིནམ་ལས་ ཁྱོད་ཀྱིས་འབད་བ་ཅིན་ འཛམ་གླིང་ཚ་དྲོད་མར་ཕབ་འབད་ནིའི་དོན་ལུ་ ཐབས་ལམ་ ག་ཅི་བཟུམ་ཅིག་སྟོན་པ་དྲག་ནི་མས་? ཐབས་ལམ་ཚུ་ ཁ་གསལ་སྦེ་བཙུགས་ཏེ་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)
མགོ་བཙུགས། འཛམ་གླིང་ཚ་དྲོད་ ཡར་འཕར་ ཟེར་མི་འདི་ ཀར་བོན་ ཌའི་ཨོཀ་སཱའིཌ་ ལ་སོགས་པའི་ རླུང་རིགས་ ཡར་སེང་འགྱོ་སྟེ་ ས་གཞིའི་ ཚ་དྲོད་ ཡར་འཕར་འགྱོ་མི་འདི་ཨིན། དེ་ལས་བརྟེན་ གངས་ ཞུ་སྟེ་ གངས་མཚོ་ བཀྱེས་ཏེ་ ཆུ་ལོག་ (GLOF) ཉེན་ཁ་དང་ གནམ་གཤིས་ འགྱུར་བ་ ཆར་ཆུ་ མ་ལང་བ་ ལ་སོགས་པ་ འབྱུང་དོ་ཡོད།
ཐབས་ལམ། ༡. ཤིང་ མང་སུ་ འཛུགས་ཏེ་ ནགས་ཚལ་ ཉམས་སྲུང་འབད་ནི། ༢. ཤིང་ཆ་དང་ སྣུམ་ ཉུང་སུ་ ལག་ལེན་འཐབ་སྟེ་ ཆུ་ཤུགས་གློག་མེ་དང་ ཉི་ཤུགས་ ལ་སོགས་པའི་ ནུས་ཤུགས་ གཙང་མ་ ལག་ལེན་འཐབ་ནི། ༣. གློག་མེའི་ འགྲུལ་འཁོར་དང་ མི་མང་ འགྲུལ་འཁོར་ ལག་ལེན་འཐབ་ནི། ༤. ཕྱགས་སྙིགས་ ཉུང་སུ་ བཟོ་ནི། ལོག་ལག་ལེན་ (recycle) འཐབ་ནི། ཕྱི་ཆས་ (plastic) མ་བསྲེག་ནི། ༥. སློབ་གྲྭ་དང་ མི་སྡེ་ནང་ མཐའ་འཁོར་ ཉམས་སྲུང་གི་ ཤེས་ཡོན་ བྱིན་ནི།
འབྲུག་གི་དཔེ། འབྲུག་གི་ རྩ་ཁྲིམས་ནང་ ནགས་ཚལ་ བརྒྱ་ཆ་ ༦༠ ལས་ མ་ཉུང་བར་ བཞག་དགོཔ་ བཀོད་དེ་ཡོདཔ་དང་ འབྲུག་འདི་ ཀར་བོན་ བཏོན་མི་ལས་ ཧུབ་མི་ (carbon negative) རྒྱལ་ཁབ་ཨིན།
མཇུག་བསྡུ། འཛམ་གླིང་ཚ་དྲོད་ མར་ཕབ་འབད་ནི་འདི་ མི་རེ་རེ་ལས་ འགོ་བཙུགས་དགོཔ་ལས་ ང་བཅས་ ག་ར་གིས་ ཉིན་བསར་གྱི་ འཚོ་བ་ནང་ ལག་ལེན་འཐབ་དགོ།', null, '[{"point": "མགོ་བཙུགས། འཛམ་གླིང་ཚ་དྲོད་ ཡར་འཕར་ (global warming) ཟེར་མི་འདི་ ག་ཅི་ཨིན་ན་ དང་ ཉེན་ཁ་ (གངས་ཞུ། ཆུ་ལོག། གནམ་གཤིས་ འགྱུར་བ)", "marks": 5}, {"point": "ཐབས་ལམ་ ༤-༥ (ཤིང་ འཛུགས་ནི། གློག་མེ་དང་ སྣུམ་ ཉུང་སུ། མཐའ་འཁོར་ལུ་ ཕན་པའི་ འགྲུལ་འཁོར། ཕྱགས་སྙིགས་ འཛིན་སྐྱོང་། ཤེས་ཡོན་དང་ གསལ་བསྒྲགས) ཁ་གསལ་སྦེ།", "marks": 15}, {"point": "འབྲུག་གི་ དཔེ་ (ནགས་ཚལ་ བརྒྱ་ཆ་ ༦༠ ལས་ མ་ཉུང་བ། ཀར་བོན་ མེད་པའི་ རྒྱལ་ཁབ) ཡང་ན་ ཁྱོད་ཀྱི་ ལཱ་ ཁུངས་དང་བཅས།", "marks": 5}, {"point": "མཇུག་བསྡུ།", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically and against the page images: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'E2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'E2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 16.5, 1 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 9.0, 2 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 4.5, 3 from me_q where key = 'E2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་གི་དྲི་བ་༥ བཀོད་ཡོད་མི་ག་རའི་ལན་བྲིས། (སྐུགས་ ༥x༢=༡༠)

a) མཚུངས་པ་གསལ་བྱེད་ཀྱི་སྒྲ་ཟེར་མི་འདི་ ག་ཅི་བཟུམ་ཅིག་ལུ་སླབ་སྨོ? (2 marks)', 'a) མཚུངས་པ་གསལ་བྱེད་ཀྱི་སྒྲ་ ཟེརཝ་ད་ དངོས་པོ་ ཡང་ན་ མི་ གཅིག་ གཞན་ཅིག་དང་ འདྲཝ་ (ཆ་འདྲཝ) ཨིནམ་ སྟོན་པའི་ སྒྲ་ལུ་ སླབ་ཨིན། དཔེ། བཟུམ། འདྲ། ལྟར། (ཁོ་ སེངྒེ་བཟུམ་ དཔའ་བོ་ཨིན།)', null, '[{"point": "དངོས་པོ་ གཅིག་ གཞན་དང་ འདྲཝ་ (ཆ་འདྲཝ) ཨིནམ་ སྟོན་པའི་ སྒྲ། (༡) དཔེ་ - བཟུམ་ འདྲ་ ལྟར་ (༡)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically and against the page images: compare it with the RCSC PDF.", "Grammar answers are Claude''s best attempt; check carefully.", "Part d) is new: the real d) (ལྷག་བཅས after the finals ག and ན) repeats the live 2023 paper."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2019-l1', 1, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'L1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'L1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 1.0, 1 from me_q where key = 'L1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་གི་དྲི་བ་༥ བཀོད་ཡོད་མི་ག་རའི་ལན་བྲིས། (སྐུགས་ ༥x༢=༡༠)

b) སྦྱོར་བྱ་ ཡི་གུའི་རྣམ་གཞག་དང་ སྦྱོར་ཚུལ་ ཚིག་ཕྲད་ཀྱི་འཇུག་པ་གཉིས་ལུ་ ཁྱད་པར་ག་ཅི་ར་འདུག? (2 marks)', 'b) སྦྱོར་བྱ་ ཡི་གུའི་ རྣམ་གཞག་ཟེར་མི་འདི་ གསལ་བྱེད་ དབྱངས་ སྔོན་འཇུག་ རྗེས་འཇུག་ མགོ་ཅན་ འདོགས་ཅན་ཚུ་ ག་དེ་སྦེ་ སྦྱོར་ཏེ་ མིང་ཚིག་ བཟོཝ་ཨིན་ན་ (ཡིག་སྡེབ) གི་ སྐོར་ཨིན། སྦྱོར་ཚུལ་ ཚིག་ཕྲད་ཀྱི་ འཇུག་པ་འདི་ ཚིག་ཕྲད་ཚུ་ མིང་གི་ མཐའ་ (རྗེས་འཇུག) དང་འཁྲིལ་ཏེ་ ག་དེ་སྦེ་ སྦྱོར་ནི་ཨིན་ན་ (བརྡ་སྤྲོད) གི་ སྐོར་ཨིན། (Claude: check)', null, '[{"point": "སྦྱོར་བྱ་ - ཡི་གུ་ (གསལ་བྱེད་ དབྱངས་ སྔོན་འཇུག་ རྗེས་འཇུག་ མགོ་ཅན་ འདོགས་ཅན) ཚུ་ ག་དེ་སྦེ་ སྦྱོར་ཏེ་ མིང་ བཟོཝ་ཨིན་ན། (༡) སྦྱོར་ཚུལ་ - ཚིག་ཕྲད་ཚུ་ མིང་གི་ མཐའ་ (རྗེས་འཇུག) དང་འཁྲིལ་ཏེ་ ག་དེ་སྦེ་ སྦྱོར་ནི་ཨིན་ན། (༡)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically and against the page images: compare it with the RCSC PDF.", "Grammar answers are Claude''s best attempt; check carefully.", "Part d) is new: the real d) (ལྷག་བཅས after the finals ག and ན) repeats the live 2023 paper."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2019-l1', 2, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'L1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'L1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 1.0, 1 from me_q where key = 'L1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་གི་དྲི་བ་༥ བཀོད་ཡོད་མི་ག་རའི་ལན་བྲིས། (སྐུགས་ ༥x༢=༡༠)

c) དོན་གྲུབ་ཀྱིས་རྩྭ་བརྔ།། ཟེར་མི་དཔེར་བརྗོད་ལུ་ བརྟག་དཔྱད་འབད་དེ་ བྱ་བྱེད་ གཉིས་ངོས་འཛིན་འབད། (2 marks)', 'c) བྱེད་པ་པོ་ - དོན་གྲུབ། (ཀྱིས་ - བྱེད་སྒྲ) བྱ་བ་ - རྩྭ་བརྔ། (རྩྭ་ - ལས)', null, '[{"point": "བྱེད་པ་པོ་ - དོན་གྲུབ། བྱ་བ་ - རྩྭ་བརྔ། (རྩྭ་ - ལས)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically and against the page images: compare it with the RCSC PDF.", "Grammar answers are Claude''s best attempt; check carefully.", "Part d) is new: the real d) (ལྷག་བཅས after the finals ག and ན) repeats the live 2023 paper."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2019-l1', 3, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'L1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'L1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 1.0, 1 from me_q where key = 'L1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་གི་དྲི་བ་༥ བཀོད་ཡོད་མི་ག་རའི་ལན་བྲིས། (སྐུགས་ ༥x༢=༡༠)

d) (New question) ཨིན་ དང་ ཨིན་པས་ གཉིས་ཀྱི་ ཁྱད་པར་ བྲིས་ཏེ་ དཔེར་བརྗོད་རེ་རེ་བཀོད། (2 marks)', 'd) ཨིན་འདི་ སླབ་མི་གིས་ ཧེ་མ་ལས་ར་ ཤེས་ཏེ་ ཡིད་ཆེས་ཡོད་མི་ ཤེས་ཚད་ལུ་ ལག་ལེན་འཐབ་ཨིན། དཔེ། ང་ སློབ་དཔོན་ཨིན། ཨིན་པས་འདི་ ད་རེས་ གསརཔ་ ཤེས་ཡོད་མི་ ཤེས་ཚད་ལུ་ ལག་ལེན་འཐབ་ཨིན། དཔེ། ཁོ་ ང་གི་ ཨ་ཞང་གི་ བུ་ ཨིན་པས། (Grammar of Dzongkha p.107)', null, '[{"point": "ཨིན་ - སླབ་མི་གིས་ ཧེ་མ་ལས་ར་ ཤེས་ཏེ་ ཡིད་ཆེས་ཡོད་མི། ཨིན་པས་ - ད་རེས་ གསརཔ་ ཤེས་མི་ (༡) དཔེ་ རེ་རེ་ (༡)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically and against the page images: compare it with the RCSC PDF.", "Grammar answers are Claude''s best attempt; check carefully.", "Part d) is new: the real d) (ལྷག་བཅས after the finals ག and ན) repeats the live 2023 paper."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2019-l1', 4, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'L1d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'L1d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 1.0, 1 from me_q where key = 'L1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་གི་དྲི་བ་༥ བཀོད་ཡོད་མི་ག་རའི་ལན་བྲིས། (སྐུགས་ ༥x༢=༡༠)

e) ཕྲད་དང་རྣམ་དབྱེ་གི་སྐོར་ལས་ དཔེར་བརྗོད་རྐྱབ་སྟེ་ལྷབ་ནི་དང་ བློ་ལུ་གཟུང་སྟེ་ལྷབ་མི་གཉིས་ལས་ ག་འདི་ སྟབས་བདེཝ་སྨོ? ག་ཅི་འབད? (2 marks)', 'e) དཔེར་བརྗོད་ རྐྱབ་སྟེ་ ལྷབ་ནི་འདི་ སྟབས་བདེཝ་ཨིན། ག་ཅི་སྦེ་ཟེར་བ་ཅིན་ དཔེར་བརྗོད་ཀྱི་ཐོག་ལས་ ཕྲད་དང་ རྣམ་དབྱེ་ ལག་ལེན་ ག་དེ་སྦེ་ འཐབ་ནི་ཨིན་ན་ མཐོང་ཚུགསཔ་ལས་ ཧ་གོ་ མགྱོགས་དྲགས་ཡོདཔ་དང་ ཡུན་རིང་ དྲན་ཚུགས། བློ་ལུ་ གཟུང་མི་ཁོ་ར་ ཚིག་ཚུ་ དྲན་རུང་ ལག་ལེན་ འཐབ་མ་ཚུགས།', null, '[{"point": "གདམ་ཁ་ (དཔེར་བརྗོད་) དང་ ཁུངས་ ༢ - ཧ་གོ་ མགྱོགས་ ཡུན་རིང་ དྲན། ལག་ལེན་ འཐབ་ཚུགས།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically and against the page images: compare it with the RCSC PDF.", "Grammar answers are Claude''s best attempt; check carefully.", "Part d) is new: the real d) (ལྷག་བཅས after the finals ག and ན) repeats the live 2023 paper."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2019-l1', 5, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'L1e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'L1e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 1.0, 1 from me_q where key = 'L1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བརྡ་གཞུང་འདི་ གཞི་བཞག་ས།', null, 'བརྡ་སྤྲོད་ཀྱི་ གཞུང་ཚུ་ ཐོན་མི་སམྦྷོ་ཊའི་ སུམ་ཅུ་པ་དང་ རྟགས་ཀྱི་འཇུག་པ་ (སུམ་རྟགས) ལུ་ གཞི་བཞགཔ་ཨིན། ངག་སྒྲོན་ - སྙན་ངག། བཤེས་སྤྲིངས་དང་ རྒྱལ་སྲས་ལག་ལེན་ - ཆོས་ཀྱི་ གཞུང་།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically and against the page images: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'K1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'K1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སུམ་རྟགས་ཨིན།', true, 1), ('B', 'ངག་སྒྲོན་ཨིན།', false, 2), ('C', 'བཤེས་སྤྲིངས་ཨིན།', false, 3), ('D', 'རྒྱལ་སྲས་ལག་ལེན་ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'དཔོན་ནམ་འབྱོན་འོང་ག་སྨོ? ཟེར་མི་འདི།', null, 'ནམ་ (when) འདི་ དུས་ དྲི་བའི་ སྤྱི་སྒྲ་ཨིན། ག་དེམ་ཅིག་ - གྲངས། ག་ཅི་ - དངོས་པོ། ག་ - གང་ཟག། (Claude: check)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically and against the page images: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'K2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'K2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གང་ཟག་གི་སྤྱི་སྒྲ་ཨིན།', false, 1), ('B', 'གྲངས་ཀྱི་སྤྱི་སྒྲ་ཨིན།', false, 2), ('C', 'དུས་ཀྱི་སྤྱི་སྒྲ་ཨིན།', true, 3), ('D', 'དངོས་པོའི་སྤྱི་སྒྲ་ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་བཀོད་ཡོད་མི་ དྲི་བ་ཚུ་གི་ལན་བྲིས། (སྐུགས་ ༥x༡=༥)

a) (New question) མང་ཚིག་གི་ཕྲད་ ཚུ་ ལག་ལེན་འཐབ་སྟེ་ དཔེར་བརྗོད་ ༢ བྲིས། (1 mark)', 'a) སློབ་ཕྲུག་ཚུ་ སློབ་ཁང་ནང་ ཡོད། ཤིང་ཚུ་ རིངམོ་ཨིན། (Grammar of Dzongkha p.99: plural ཚུ)', null, '[{"point": "སློབ་ཕྲུག་ཚུ་ སློབ་ཁང་ནང་ ཡོད། ཤིང་ཚུ་ རིངམོ་ཨིན། (ཡང་ན་ འདྲ་མཚུངས)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'verb-tenses'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically and against the page images: compare it with the RCSC PDF.", "Parts a) and d) are new: the real a) (doubt particles སོང / སྨོ) could not be confirmed and the real d) (ཀྱི and གྱིས examples) repeats the live 2021 paper."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2019-v1', 1, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'V1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'V1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 0.5, 1 from me_q where key = 'V1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'V1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་བཀོད་ཡོད་མི་ དྲི་བ་ཚུ་གི་ལན་བྲིས། (སྐུགས་ ༥x༡=༥)

b) མཚུངས་པ་གསལ་བྱེད་ཀྱི་སྒྲ་ ཅོག་འཐདཔ། འདྲན་འདྲ། ཟེར་མི་དེ་གཉིས་བཙུགས་ཏེ་ དཔེར་བརྗོད་རེ་རེ་རྐྱབ། (1 mark)', 'b) ཁོ་ ཨ་པ་དང་ ཅོག་འཐདཔ་ཨིན། བུམོ་འདི་ ཨམ་དང་ འདྲན་འདྲ་ཨིན། (Claude: check)', null, '[{"point": "ཁོ་ ཨ་པ་དང་ ཅོག་འཐདཔ་ཨིན། བུམོ་འདི་ ཨམ་དང་ འདྲན་འདྲ་ཨིན།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'verb-tenses'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically and against the page images: compare it with the RCSC PDF.", "Parts a) and d) are new: the real a) (doubt particles སོང / སྨོ) could not be confirmed and the real d) (ཀྱི and གྱིས examples) repeats the live 2021 paper."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2019-v1', 2, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'V1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'V1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 0.5, 1 from me_q where key = 'V1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'V1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་བཀོད་ཡོད་མི་ དྲི་བ་ཚུ་གི་ལན་བྲིས། (སྐུགས་ ༥x༡=༥)

c) ན་སྒྲ་ རྒྱུ་འབྲས་འདྲེན་པའི་ དཔེར་བརྗོད་ ༢ བཀོད། (1 mark)', 'c) ལཱ་ འབད་ན་ ལྟོ་ ཐོབ། ཡོན་ཏན་ སྦྱང་ན་ མཁས་པ་ འགྱུར།', null, '[{"point": "ལཱ་ འབད་ན་ ལྟོ་ ཐོབ། ཡོན་ཏན་ སྦྱང་ན་ མཁས་པ་ འགྱུར། (ཡང་ན་ འདྲ་མཚུངས)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'verb-tenses'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically and against the page images: compare it with the RCSC PDF.", "Parts a) and d) are new: the real a) (doubt particles སོང / སྨོ) could not be confirmed and the real d) (ཀྱི and གྱིས examples) repeats the live 2021 paper."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2019-v1', 3, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'V1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'V1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 0.5, 1 from me_q where key = 'V1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'V1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་བཀོད་ཡོད་མི་ དྲི་བ་ཚུ་གི་ལན་བྲིས། (སྐུགས་ ༥x༡=༥)

d) (New question) ཞེ་ས་བྲིས། ཁ། རྐངམ། (1 mark)', 'd) ཁ་ - ཞལ། རྐངམ་ - ཞབས། (DDC p.55, p.22)', null, '[{"point": "ཁ་ - ཞལ། རྐངམ་ - ཞབས།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'verb-tenses'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically and against the page images: compare it with the RCSC PDF.", "Parts a) and d) are new: the real a) (doubt particles སོང / སྨོ) could not be confirmed and the real d) (ཀྱི and གྱིས examples) repeats the live 2021 paper."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2019-v1', 4, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'V1d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'V1d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 0.5, 1 from me_q where key = 'V1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'V1d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་བཀོད་ཡོད་མི་ དྲི་བ་ཚུ་གི་ལན་བྲིས། (སྐུགས་ ༥x༡=༥)

e) བརྗོད་པ་རྐྱང་པའི་དཔེར་བརྗོད་ ༢ བྲིས། (1 mark)', 'e) ང་ སློབ་གྲྭ་ལུ་ འགྱོཝ་ཨིན། ཁོ་ དེབ་ ལྷགཔ་ཨིན།', null, '[{"point": "ང་ སློབ་གྲྭ་ལུ་ འགྱོཝ་ཨིན། ཁོ་ དེབ་ ལྷགཔ་ཨིན། (ཡང་ན་ འདྲ་མཚུངས)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'verb-tenses'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically and against the page images: compare it with the RCSC PDF.", "Parts a) and d) are new: the real a) (doubt particles སོང / སྨོ) could not be confirmed and the real d) (ཀྱི and གྱིས examples) repeats the live 2021 paper."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2019-v1', 5, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'V1e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'V1e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 0.5, 1 from me_q where key = 'V1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'V1e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'འོག་གི་ཡིག་རྒྱུགས་འདི་ ལེགས་ཤོམ་འབད་ ལྷག་ཞིནམ་ལས་ དྲི་བ་ ཀ་ ཁ་ ག་ ང་ གི་ལན་བྲི་དགོཔ་ཨིན།

༉ ལས་ལ་གང་བསྐོས་མ་གཏོགས།། སྣང་བ་གང་ཤར་མིན་འདུག། ཟེར་གསུངས་དོ་བཟུམ་འབད་ ང་བཅས་ར་ག་རང་ཨིན་རུང་ རང་ལུ་སྐྱིད་སྡུག་ལེགས་ཉེས་ ག་ཅི་བཟུམ་འབྱུང་རུང་ དེ་ཚུ་ ཚེ་ཧེ་མའི་ལས་དང་འཁྲིལ་ནི་མ་གཏོགས་ མནོ་ཚད་དོན་ལུ་མི་འགྱུར། བསམ་ཚད་ལག་ལུ་མི་འཁོར།། ཟེར་བའི་དཔེ་བཟུམ་ རང་གིས་མནོ་དོ་བཟུམ་འབད་ ར་ལས་འགྱོ་མི་བཏུབ་ཟེར་ཞུ་ནི་ཨིན། དེ་འབདཝ་ལས་ ཚེ་སྔ་མ་དང་ཕྱི་མ་ ལས་རྒྱུ་འབྲས་ཟེར་མི་ཚུ་ ཡོདཔ་ངེས་བདེན་ཨིན། དེ་ཡང་ སྔ་མ་གང་བྱས་ད་ལྟའི་ལུས་ལ་ལྟ།། ཕྱི་མ་གང་བྱེད་ད་ལྟའི་སེམས་ལ་རག ཟེར་གསུངས་མི་ཚུ་ཡང་ ཚེ་སྔ་ཕྱི་ཡོདཔ་ལས་བརྟེན་ཏེ་ཨིན་ཟེར་ ཞུ་ནི་ཨིན།

མི་ལ་ལུ་ ཚེ་སྟོད་ལུ་ སྐྱོ་སི་སི་སྦེ་ སླབ་པའི་ཁ་ཤུགས་མེད་ བཅད་པའི་སོ་མེད་པར་ ཐབས་ཆག་སྟེ་ལུས་རུང་ ཧེ་མའི་ལས་འཕྲོ་ལུ་བརྟེན་ཏེ་ ཚེ་མཇུག་ལུ་ བཟང་ལམ་ལམ་སྦེ་ ཟ་བའི་ལྟོ་ གྱོན་པའི་གོ་ལ་ ལ་སོགས་པའི་རྒྱུ་ནོར་ཚུ་ ངམ་ངམ་ཤུགས་ཀྱིས་འབྱུང་དོ་ཡོདཔ་ལས་ ད་ལྟོ་ ཁོ་བ་ང་དྲག་ ང་མཁས་ཟེར་བའི་ མནོ་བསམ་ར་ལས་གཏང་ནི་མི་འོང་། ངན་སེམས་ཚུ་སྤང་པ་ཅིན་ དེའི་འབྲས་བུ་ལུ་བརྟེན་ཏེ་ སྐྱེ་བ་ཕྱི་མར་རྐྱངམ་ཅིག་མེན་པར་ ད་ལྟོའི་ལུས་རྟེན་འདི་ལུ་རང་ འབྲས་བུ་འབྱུངམ་ཐད་རི་བ་རི་ཨིན། ལས་རྒྱུ་འབྲས་ཟེར་མི་འདི་ ལཱ་ལེགས་ཤོམ་འབད་བ་ཅིན་ འབྲས་བུ་བདེ་བ་འབྱུང་ནི་དང་ ལཱ་ཟོགཔོ་འབད་བ་ཅིན་ འབྲས་བུ་སྡུག་བསྔལ་འབྱུང་ནི་འདི་ཨིནམ་ལས་ དེ་ཚུ་ལུ་ ལེགས་ཤོམ་དང་ཟོགཔོ་ ལ་སོགས་པའི་ཉེ་རིང་ཕྱེ་ནི་དང་ མགུ་བསྐོར་རྐྱབ་ནི་ ངན་ལྷད་ཟེར་མི་ཚུ་མ་པ་ལས་མེདཔ་ཨིན། དཔེ་འབད་བ་ཅིན་ རང་གི་གཟུགས་ཁར་ གོ་ལ་དཀརཔོ་ཅིག་གྱོན་ཏེ་ཡོད་པ་ཅིན་ གཞན་གྱིས་ལྟཝ་ད་ དཀརཔོ་འབད་མཐོང་ནི་མ་གཏོགས་ སེརཔོ་འབད་ ར་ལས་མཐོང་ཐབས་མེདཔ་བཟུམ་ཅིག་ཨིན་ཟེར་ ཞུ་ནི་ཨིན།

ད་རེས་ནངས་པར་ མི་མང་ཤོས་ཀྱིས་ གདོང་ཁར་ཁེ་ཅིག་ཡོདན་ རྒྱབ་ཀྱི་རྒུད་འདི་ར་ལས་མ་ལྟ་བར་ ལཱ་འབདཝ་ལས་ ཤུལ་ལས་ རང་གི་མི་ཚེ་ནང་ དཀའཝ་སྦོམ་སྤྱད་དགོཔ་འབྱུང་མི་ཡང་ ལས་རྒྱུ་འབྲས་བསླུ་བ་མེདཔ་ལས་བརྟེན་ཏེ་ཨིན་ཟེར་ ཞུ་ནི་ཨིན། ལཱ་ག་ཅི་རང་འབད་རུང་ གཟབ་གཟབ་སྦེ་ འབད་དགོ་པའི་གུ་ ལཱ་མ་འབད་བའི་ཧེ་མར་ མནོ་བསམ་ལེགས་ཤོམ་སྦེ་གཏང་དགོཔ་གལ་ཆེ། དེ་ཡང་ མ་འོངས་སྔོན་གཟིགས་ཅན་གྱི་མཁས་པ་ཚུ་གིས་ བསམ་བློ་སྔོན་དུ་བཏང་ན་མཁས་པ་ཡིན།། འགྱོད་པ་ཕྱིས་ལ་བསྐྱེད་ན་བླུན་པོའི་རྟགས།། ཟེར་གསུངས་མི་འདི་ ཐད་རི་བ་རི་བདེན་པས་ཟེར་ ཞུ་ནི་ཨིན།

རྒྱལ་བ་གོང་མ་ཚུ་གིས་ དྲང་ན་ལྷ་ཡང་མགུ་ནས་འདུ།། དྲང་པོ་ལྷའི་གནས་སུ་འགྲོ། ཟེར་གསུངས་མི་དེ་ཡང་ རང་གིས་ ལཱ་ག་ཅི་ར་འབད་རུང་ གཡོ་སྒྱུ་དང་ ངན་ལྷད་ཀྱི་སེམས་སྤང་ཐོག་ ཕྲང་སྟེ་འབད་བ་ཅིན་ ཤིཝ་ད་ལྷའི་གཡུས་ཁར་སྐྱེ་ནི་དང་ ད་ལྟོ་མི་ཡུལ་ལུ་སྡོད་པའི་སྐབས་སུ་ ག་གིས་ཡང་ ཆ་བཞག་སྟེ་ མི་ཚེ་དོན་ལྡན་ཅིག་ལུ་ འགྱུར་འོང་ཟེར་གསུངས་ནུག།

དེ་འབདཝ་ལས་ ང་བཅས་ར་ག་ར་གིས་ ལས་རྒྱུ་འབྲས་ལུ་ཡིད་ཆེས་བསྐྱེད་དེ་ ལཱ་ག་ཅི་ར་འབད་རུང་ དམ་ཚིག་དཔང་ལུ་བཙུག་སྟེ་འབད་བ་ཅིན་ རང་གིས་འབད་མི་ལཱ་ལུ་ བློ་འགྱོད་མེད་པའི་གུ་ མི་གཞན་གྱིས་ཡང་ རང་ལུ་ བློ་གཏད་དང་ཡིད་ཆེས་ བསྐྱེད་འོང་ཟེར་ ཞུ་ནི་ཨིན།

(ཀ) ༡) ལཱ་ག་ཅི་རང་འབད་རུང་ རང་གིས་མནོ་དོ་བཟུམ་འབད་ འགྱོ་མ་བཏུབ་མི་འདི་ ག་ཅི་ལས་བརྟེན་ཏེ་ཨིན་ན? (སྐུགས་ 4)', 'ཡིག་རྒྱུགས་དང་འཁྲིལ་བ་ཅིན་ ང་བཅས་ལུ་ སྐྱིད་སྡུག་ ལེགས་ཉེས་ ག་ཅི་ འབྱུང་རུང་ ཚེ་ཧེ་མའི་ ལས་དང་འཁྲིལ་ཏེ་ འབྱུངམ་ཨིནམ་ལས་ རང་གིས་ མནོ་དོ་བཟུམ་ འགྱོ་མ་བཏུབ། ལས་ལ་གང་བསྐོས་མ་གཏོགས།། ཟེར་ གསུངས་དོ་བཟུམ་ མནོ་ཚད་ དོན་ལུ་ མི་འགྱུར། བསམ་ཚད་ ལག་ལུ་ མི་འཁོར། ཚེ་སྔ་མ་དང་ ཕྱི་མ་ དེ་ལས་ ལས་རྒྱུ་འབྲས་ ཡོདཔ་ལས་ བརྟེན་ཏེ་ཨིན།', null, '[{"point": "ཚེ་ཧེ་མའི་ ལས་ (ལས་ལ་གང་བསྐོས) དང་འཁྲིལ་ཏེ་ འབྱུངམ་ལས།", "marks": 2}, {"point": "ཁུངས་ - མནོ་ཚད་ དོན་ལུ་ མི་འགྱུར། བསམ་ཚད་ ལག་ལུ་ མི་འཁོར། ལས་རྒྱུ་འབྲས་ / ཚེ་སྔ་ཕྱི་ ཡོདཔ།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically and against the page images: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2019-cp', 1, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.0, 2 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཀ) ༢) བཟང་ངན་གཉིས་ཆ་ར་ལུ་ ལས་རྒྱུ་འབྲས་ ག་དེ་སྦེ་འཁོར་ནི་ཨིན་ན་ ཁ་གསལ་སྦེ་བྲིས། (སྐུགས་ 4)', 'ཡིག་རྒྱུགས་དང་འཁྲིལ་བ་ཅིན་ ལས་རྒྱུ་འབྲས་ཟེར་མི་འདི་ ལཱ་ ལེགས་ཤོམ་ འབད་བ་ཅིན་ འབྲས་བུ་ བདེ་བ་ འབྱུང་ནི་དང་ ལཱ་ ཟོགཔོ་ འབད་བ་ཅིན་ འབྲས་བུ་ སྡུག་བསྔལ་ འབྱུང་ནི་འདི་ཨིན། འབྲས་བུ་འདི་ སྐྱེ་བ་ཕྱི་མར་ཁོ་ར་ མེན་པར་ ད་ལྟོའི་ ལུས་རྟེན་ལུ་ཡང་ འབྱུངམ་ཨིན། ལས་རྒྱུ་འབྲས་ལུ་ ཉེ་རིང་ མགུ་བསྐོར་ ངན་ལྷད་ ཚུ་ མེད། དཔེར་ན་ གོ་ལ་ དཀརཔོ་ གྱོན་པ་ཅིན་ གཞན་གྱིས་ དཀརཔོ་ར་ མཐོངམ་བཟུམ་ཨིན།', null, '[{"point": "ལཱ་ ལེགས་ཤོམ་ (དགེ་བ) འབད་ན་ འབྲས་བུ་ བདེ་བ། ལཱ་ ཟོགཔོ་ (སྡིག་པ) འབད་ན་ འབྲས་བུ་ སྡུག་བསྔལ།", "marks": 2}, {"point": "ཚེ་ཕྱི་མ་ཁོ་ར་ མེན་པར་ ད་ལྟོའི་ ལུས་རྟེན་ལུ་ཡང་ འབྱུང་། ཉེ་རིང་ མེད། དཔེ་ (གོ་ལ་ དཀརཔོ)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically and against the page images: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2019-cp', 2, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.0, 2 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཀ) ༣) བསམ་བློ་སྔོན་དུ་མཐོང་ན་མཁས་པ་རེད།། འགྱོད་པ་ཕྱིས་ལ་བསྐྱེད་ན་བླུན་པོའི་རྟགས།། ཟེར་བའི་འགྲེལ་བཤད་བྲིས། (སྐུགས་ 4)', 'ལཱ་ཅིག་ མ་འབད་བའི་ ཧེ་མར་ ཁེ་རྒུད་ ག་ར་ལུ་ མནོ་བསམ་ ལེགས་ཤོམ་སྦེ་ བཏང་སྟེ་ འབད་མི་འདི་ མཁས་པ་ཨིན། མ་མནོ་བར་ ལཱ་ འབད་དེ་ ཤུལ་ལས་ དཀའ་ངལ་ འབྱུངམ་ད་ འགྱོད་པ་ བསྐྱེད་མི་འདི་ བླུན་པོའི་ རྟགས་ཨིན། དཔེར་ན་ ཚོང་ཅིག་ འགོ་མ་བཙུགས་པའི་ ཧེ་མ་ ཉེན་ཁ་ ཞིབ་དཔྱད་ འབད་མི་ཅིག་ མཁས་པ་ཨིན།', null, '[{"point": "ལཱ་ མ་འབད་བའི་ ཧེ་མར་ མནོ་བསམ་ ལེགས་ཤོམ་ གཏང་མི་ - མཁས་པ།", "marks": 2}, {"point": "མ་མནོ་བར་ འབད་དེ་ ཤུལ་ལས་ འགྱོད་པ་ བསྐྱེད་མི་ - བླུན་པོའི་ རྟགས། དཔེ་ ཡང་ན་ ཁ་གསལ།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically and against the page images: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2019-cp', 3, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.0, 2 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཀ) ༤) རྒུད་ལུ་མ་ལྟ་བར་ ཁེ་ལུ་ལྟ་སྟེ་ ལཱ་འབདཝ་ད་ སྟབས་མ་བདེཝ་ག་ཅི་ར་འདུག་ག་ ཁུངས་སྐྱེལ། (སྐུགས་ 4)', 'ཡིག་རྒྱུགས་དང་འཁྲིལ་བ་ཅིན་ གདོང་ཁར་ ཁེ་ ཡོད་མི་ཁོ་ར་ བལྟ་སྟེ་ རྒྱབ་ཀྱི་ རྒུད་ལུ་ མ་ལྟ་བར་ ལཱ་ འབད་བ་ཅིན་ ཤུལ་ལས་ རང་གི་ མི་ཚེ་ནང་ དཀའཝ་ སྦོམ་ སྤྱད་དགོཔ་ འབྱུངམ་ཨིན། ག་ཅི་སྦེ་ཟེར་བ་ཅིན་ ལས་རྒྱུ་འབྲས་ བསླུ་བ་ མེདཔ་ལས་ཨིན། དཔེར་ན་ ཁེ་ ཐོབ་ནིའི་དོན་ལུ་ ཁྲིམས་འགལ་ ཚོང་ འབད་བ་ཅིན་ ཤུལ་ལས་ ཆད་པ་ ཐོབ་སྟེ་ འགྱོད་པ་ བསྐྱེད་དགོཔ་ འབྱུང་།', null, '[{"point": "ཤུལ་ལས་ མི་ཚེ་ནང་ དཀའཝ་ སྦོམ་ སྤྱད་དགོཔ་ འབྱུང་། (ཡིག་རྒྱུགས་ལས)", "marks": 2}, {"point": "ཁུངས་ - ལས་རྒྱུ་འབྲས་ བསླུ་བ་ མེད། ཉེན་ཁ་ / གྱོང་རྒུད། འགྱོད་པ། དཔེ།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically and against the page images: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2019-cp', 4, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.0, 2 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཀ) ༥) གོང་གི་ཡིག་རྒྱུགས་དེ་ལས་ ཁྱོད་ལུ་ཡོན་ཏན་ ག་ཅི་ཐོབ་ཅི? བསམ་འཆར་ གྱལ་ཐིག་བཞི་ནང་བཅུད་བསྡུ་སྟེ་བྲིས། (སྐུགས་ 4)', '༡. ལས་རྒྱུ་འབྲས་ བསླུ་བ་མེདཔ་ཨིནམ་ ཧ་གོ་སྟེ་ ཡིད་ཆེས་ བསྐྱེད་ཡི། ༢. ལཱ་ མ་འབད་བའི་ ཧེ་མར་ མནོ་བསམ་ ལེགས་ཤོམ་ གཏང་དགོཔ་ ཤེས་ཡི། ༣. གཡོ་སྒྱུ་དང་ ངན་ལྷད་ སྤང་སྟེ་ དྲང་པོ་ སྦེ་ ལཱ་ འབད་དགོ། ༤. ལཱ་ ག་ཅི་ འབད་རུང་ དམ་ཚིག་ དཔང་ལུ་བཙུགས་པ་ཅིན་ བློ་འགྱོད་ མེད་པར་ མི་གཞན་གྱིས་ཡང་ བློ་གཏད་ འོང་།', null, '[{"point": "བསམ་འཆར་ ༤ (རེ་ལུ་ ༡) - ལས་རྒྱུ་འབྲས་ལུ་ ཡིད་ཆེས། ལཱ་ ཧེ་མ་ མནོ་བསམ། གཡོ་སྒྱུ་དང་ ངན་ལྷད་ སྤང་། དྲང་པོ་དང་ དམ་ཚིག། (ཡང་ན་ འདྲ་མཚུངས) གྱལ་ཐིག་ ༤ ནང་", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically and against the page images: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2019-cp', 5, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.0, 2 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཁ) འོག་གི་དྲི་བ་རེ་ལུ་ ལན་ ཀ་ ཁ་ ག་ ང་ སྦེ་བཞི་རེ་ཡོད་ས་ལས་ ལན་ངོ་མ་ག་ཨིན་མི་འདི་ གདམ་ཁ་རྐྱབ་སྟེ་ལན་ཤོག་ནང་ལུ་བྲིས། (སྐུགས་ ༥x༡=༥)
༡) ཚེ་སྟོད་སྡུག་རུང་ ཚེ་མཇུག་དགའ་མི་འདི། ཀ ཡོན་ཏན་ལུ་བརྟེན་ཏེ་ཨིན། ཁ སྔོན་གྱི་ལས་འཕྲོ་ལུ་བརྟེན་ཏེ་ཨིན། ག དཔེ་ཆ་ར་འགེངས་ཏེ་ལྷབ་ལས་ཨིན། ང ཚོང་ལཱ་ལུ་བརྩོནམ་ལས་བརྟེན་ཏེ་ཨིན།
༢) ལས་རྒྱུ་འབྲས་ལུ། ཀ བསླུ་བ་མེད། ཁ ཡིད་ཆེས་མེད། ག བརྩི་མཐོང་མེད། ང གུས་ཞབས་མེད།
༣) ཐལ་ཚར་བའི་ཤུལ་ལུ་ བློ་འགྱོད་བསྐྱེད་མི་འདི། ཀ བླུན་པོའི་རྟགས་ཨིན། ཁ མཁས་པའི་རྟགས་ཨིན། ག བློ་རིག་ཅན་གྱི་རྟགས་ཨིན། ང འཇོན་ཐངས་ཡོད་པའི་རྟགས་ཨིན།
༤) ངན་ལྷད་ཟེར་མི་འདི། ཀ ཡོན་ཏན་ངན་པ་ལེ་ཤ་སྦྱང་མི་ལུ་སླབ་ཨིན། ཁ གཞུང་གི་ཡིག་ཚང་གཅིག་གི་མིང་ལུ་སླབ་ཨིན། ག རྒྱུ་དངོས་ཚུ་ཁྲིམས་དང་འཁྲིལ་ཏེ་སྤྱོད་མི་ལུ་སླབ་ཨིན། ང རྒྱུ་ནོར་དང་དབང་ཚད་ལོག་སྤྱོད་འབད་མི་ལུ་སླབ་ཨིན།
༥) བསམ་ཚད་ལག་ལུ་མི་འཁོར།། ཟེར་མི་འདི། ཀ མ་མནོ་རུང་འགྱོ་བཏུབ་ཟེར་བའི་དོན་ཨིན། ཁ མ་མནོ་མི་ཚུ་ལག་ལུ་མི་འཁོར་ཟེར་བའི་དོན་ཨིན། ག མནོ་དོ་བཟུམ་འབད་ར་འགྱོ་བཏུབ་ཟེར་བའི་དོན་ཨིན། ང སེམས་ཁར་མནོ་ཚེ་འགྲུབ་མི་ཚུགས་ཟེར་བའི་དོན་ཨིན། (སྐུགས་ 5)', '༡) ཁ  ༢) ཀ  ༣) ཀ  ༤) ང  ༥) ང  (༥ - the paper prints བསམ་ཚེ; the passage has བསམ་ཚད)', null, '[{"point": "༡) ཁ", "marks": 1}, {"point": "༢) ཀ", "marks": 1}, {"point": "༣) ཀ", "marks": 1}, {"point": "༤) ང", "marks": 1}, {"point": "༥) ང", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically and against the page images: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2019-cp', 6, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 1.0, 3 from me_q where key = 'C6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ག) འོག་གི་མིང་ཚིག་ཚུ་གི་ དོན་དག་ཆ་འདྲཝ་ གོང་གི་ཡིག་རྒྱུགས་ནང་ལས་ འཚོལ་ཏེ་བྲིས། (སྐུགས་ ༥x༡=༥)
༡) སྐྱོ་སྐྱོཝ། ༢) ལཱ་ངན། ༣) (New) བསམ་བློ། ༤) སངས་རྒྱས། ༥) (New) བློ་གཏད། (སྐུགས་ 5)', '༡) སྐྱོ་སི་སི། (DDC p.45-46) ༢) ལཱ་ཟོགཔོ། (p.843) ༣) མནོ་བསམ། (p.512, p.1056) ༤) རྒྱལ་བ། ༥) ཡིད་ཆེས། (p.621, p.880) (Claude''s answers: check)', null, '[{"point": "༡) སྐྱོ་སི་སི།", "marks": 1}, {"point": "༢) (ལཱ་) ཟོགཔོ།", "marks": 1}, {"point": "༣) མནོ་བསམ། (new)", "marks": 1}, {"point": "༤) རྒྱལ་བ། (རྒྱལ་བ་གོང་མ)", "marks": 1}, {"point": "༥) ཡིད་ཆེས། (new)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically and against the page images: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2019-cp', 7, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 1.0, 3 from me_q where key = 'C7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ང) འོག་གི་ མིང་ཚིག་ཚུ་གི་ གོ་དོན་བྲིས། (སྐུགས་ ༥x༡=༥)
༡) སྔ་མ། ༢) ངན་སེམས། ༣) འབྲས་བུ། ༤) གཡོ་སྒྱུ། ༥) བློ་འགྱོད། (སྐུགས་ 5)', '༡) སྔ་མ་ - ཧེ་མའི། (ཚེ་སྔ་མ - ཚེ་ ཧེ་མ) ༢) ངན་སེམས་ - གཞན་ལུ་ གནོད་པ་ སྐྱེལ་ནིའི་ སེམས་ ངན་པ། ༣) འབྲས་བུ་ - ལཱ་ཅིག་ལས་ ཐོན་པའི་ གྲུབ་འབྲས། ༤) གཡོ་སྒྱུ་ - མི་གཞན་ མགུ་སྐོར་ བསླུ་ནིའི་ ཐབས། ༥) བློ་འགྱོད་ - འབད་ཚར་བའི་ ཤུལ་ལས་ སེམས་ཁར་ འགྱོད་པ།', null, '[{"point": "༡) སྔ་མ་ - ཧེ་མ་ / ཧེ་མའི། (ཚེ་སྔ་མ - ཚེ་ ཧེ་མ)", "marks": 1}, {"point": "༢) ངན་སེམས་ - གཞན་ལུ་ གནོད་པ་ སྐྱེལ་ནིའི་ སེམས་ ངན་པ།", "marks": 1}, {"point": "༣) འབྲས་བུ་ - ལཱ་ཅིག་ལས་ ཐོན་པའི་ གྲུབ་འབྲས། (ཤིང་གི་ འབྲས་བུ)", "marks": 1}, {"point": "༤) གཡོ་སྒྱུ་ - མགུ་སྐོར་ / མི་གཞན་ བསླུ་ནིའི་ ཐབས།", "marks": 1}, {"point": "༥) བློ་འགྱོད་ - འབད་ཚར་བའི་ ཤུལ་ལས་ སེམས་ཁར་ ཡིད་མ་ཚིམ་ནི། (regret)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically and against the page images: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2019-cp', 8, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 1.0, 3 from me_q where key = 'C8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'translation', 'འོག་གི་དབྱིན་སྐད་ནང་ཡོད་མི་དོན་ཚན་འདི་ རྫོང་ཁའི་ནང་ སྐད་སྒྱུར་འབད་དགོཔ་ཨིན། (གནད་དོན་ཕོག་མ་ཕོག་དང་ གོ་རིམ་ སྡེབ་སྦྱོར་ལུ་བལྟ་སྟེ་སྐུགས་བྱིན་ནི་ཨིན།) (སྐུགས་ ༡༥)

The National Assembly

The National Assembly shall have a maximum of fifty-five members, elected from each Dzongkhag in proportion to its population, provided that no Dzongkhags shall have less than two members or more than seven members, for which purpose Parliament shall, by law, provide for each Dzongkhag to be divided into constituencies through appropriate delimitation, and for the voters in each constituency directly electing one member to the National Assembly.

The number of elected members from each Dzongkhag shall be reapportioned to reflect the changing registered voter population after every ten years, subject to the limitation of a minimum of two and a maximum of seven members from each Dzongkhag.

At the first sitting after any general election, or when necessary to fill a vacancy, the National Assembly shall elect a Speaker and a Deputy Speaker from among its member.

The Druk Gyalpo shall, by warrant under His hand seal, confer Dakyen to the speaker.

The National Assembly shall assemble at least twice a year.

(Source: The Constitution of the Kingdom of Bhutan)', 'ལན་གྱི་དཔེ།
རྒྱལ་ཡོངས་ཚོགས་འདུ།
རྒྱལ་ཡོངས་ཚོགས་འདུ་ནང་ འཐུས་མི་ མང་མཐའ་ ལྔ་བཅུ་ང་ལྔ་ ཡོདཔ་ཨིནམ་དང་ དེ་ཚུ་ རྫོང་ཁག་རེ་རེ་ལས་ དེ་གི་ མི་རློབས་དང་ འཁྲིལ་ཏེ་ འཐུཝ་ཨིན། ཨིན་རུང་ རྫོང་ཁག་ག་ཅི་ལས་ཡང་ འཐུས་མི་ གཉིས་ལས་ མ་ཉུང་བ་དང་ བདུན་ལས་ མ་མང་བར་ འབད་དགོ། དེ་གི་དོན་ལུ་ སྤྱི་ཚོགས་ཀྱིས་ ཁྲིམས་ཀྱི་ཐོག་ལས་ རྫོང་ཁག་རེ་རེ་ འོས་ཁོངས་ཚུ་ནང་ ས་མཚམས་ འོས་འབབ་ཅན་ཐོག་ལས་ བགོ་ནི་དང་ འོས་ཁོངས་རེ་རེ་ནང་གི་ འོས་འདེམས་པ་ཚུ་གིས་ རྒྱལ་ཡོངས་ཚོགས་འདུ་ལུ་ འཐུས་མི་ གཅིག་ ཐད་ཀར་ འཐུ་ནིའི་ བཀོད་ཁྱབ་ འབད་དགོ།
རྫོང་ཁག་རེ་རེ་ལས་ འཐུ་ཡོད་པའི་ འཐུས་མི་གི་ གྱངས་ཁ་འདི་ ལོ་ བཅུ་རེ་རེའི་ ཤུལ་ལས་ ཐོ་བཀོད་ཡོད་པའི་ འོས་འདེམས་པའི་ མི་རློབས་ཀྱི་ འགྱུར་བ་ སྟོན་ཐབས་ལུ་ ལོག་སྟེ་ བགོ་བཀྲམ་འབད་དགོཔ་དང་ དེ་ཡང་ རྫོང་ཁག་རེ་རེ་ལས་ ཉུང་མཐའ་ གཉིས་དང་ མང་མཐའ་ བདུན་གྱི་ ཚད་ནང་ འོང་དགོ།
སྤྱིར་བཏང་ འོས་འདེམས་ཀྱི་ ཤུལ་ལས་ ཚོགས་འདུ་ དང་པ་ནང་ ཡང་ན་ ས་སྟོང་ཅིག་ བཀང་དགོཔ་ ཡོད་པའི་སྐབས་ རྒྱལ་ཡོངས་ཚོགས་འདུ་གིས་ རང་གི་ འཐུས་མི་ཚུ་གི་ ནང་ལས་ ཚོགས་དཔོན་ གཅིག་དང་ ཚོགས་དཔོན་འོག་མ་ གཅིག་ འཐུ་དགོ།
འབྲུག་རྒྱལ་པོ་གིས་ ཕྱག་དམ་ཅན་གྱི་ བཀའ་རྒྱ་ཐོག་ལས་ ཚོགས་དཔོན་ལུ་ དར་ཡིག་ གནང་ནི་ཨིན།
རྒྱལ་ཡོངས་ཚོགས་འདུ་འདི་ ལོ་རེ་ལུ་ ཉུང་མཐའ་ ཚར་ གཉིས་ ཚོགས་དགོ།
(འབྱུང་ཁུངས། འབྲུག་གི་ རྩ་ཁྲིམས་ཆེན་མོ)', null, '[{"point": "དོན་ཚན་དང་པ་ - འཐུས་མི་ མང་མཐའ་ ༥༥ རྫོང་ཁག་རེ་རེ་ལས་ མི་རློབས་དང་འཁྲིལ་ཏེ་ འཐུ་ཡོད་མི། ཉུང་མཐའ་ ༢ མང་མཐའ་ ༧ མཐུན་ཚོགས་ ཀྱིས་ ཁྲིམས་ཐོག་ལས་ འོས་ཁོངས་ སོ་སོར་ བགོ་སྟེ་ འོས་ཁོངས་རེ་ལས་ འཐུས་མི་ གཅིག་ ཐད་ཀར་ འཐུ་ནི།", "marks": 6}, {"point": "དོན་ཚན་གཉིས་པ་ - ལོ་ ༡༠ རེ་རེའི་ཤུལ་ལས་ ཐོ་བཀོད་ འོས་འདེམས་པའི་ མི་རློབས་དང་འཁྲིལ་ཏེ་ ལོག་བགོ་བཀྲམ།", "marks": 3}, {"point": "དོན་ཚན་གསུམ་པ་ལས་ ལྔ་པ་ཚུན་ - ཚོགས་དཔོན་དང་ ཚོགས་དཔོན་འོག་མ་ འཐུ་ནི། འབྲུག་རྒྱལ་པོས་ ཕྱག་དམ་ཐོག་ལས་ དར་ཡིག་ གནང་ནི། ལོ་རེ་ལུ་ ཉུང་མཐའ་ ཚར་ ༢ ཚོགས་ནི།", "marks": 4}, {"point": "ཚིག་སྦྱོར་དང་ ཡིག་སྡེབ་ ངེས་བདེན།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'translation'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically and against the page images: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'T1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'T1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 8.5, 1 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 4.5, 2 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 2.0, 3 from me_q where key = 'T1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '(New) སེམས་ ཟེར་མི་ མིང་ཚིག་གི་ ཞེ་ས་འདི།', null, 'སེམས་ - ཐུགས། (DDC p.1011) སྙན་ - རྣམ་ཅོ། ཞབས་ - རྐངམ། སྤྱན་ - མིག', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'K3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྙན་ཨིན།', false, 1), ('B', 'ཞབས་ཨིན།', false, 2), ('C', 'སྤྱན་ཨིན།', false, 3), ('D', 'ཐུགས་ཨིན།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'K3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '(New) ཆེ་ཤོས། ཟེར་བའི་ནང་གི་ ཤོས་ འདི།', null, 'ཤོས་ - ཆ་མཉམ་གྱི་ནང་ ཁྱད་པར་ཆེ་ཤོས་ (superlative) སྟོནམ་ཨིན། བས་ / ལས་ - ག་བསྡུར། ཚུ་ - མང་ཚིག། མ་ / མི་ - དགག་ཚིག (Grammar of Dzongkha p.125)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'K5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'དྲི་བ་ སྟོན་མི་ཨིན།', false, 1), ('B', 'ཁྱད་པར་ཆེ་ཤོས་ (མཐར་ཐུག) སྟོན་མི་ཨིན།', true, 2), ('C', 'མང་ཚིག་ སྟོན་མི་ཨིན།', false, 3), ('D', 'དགག་ཚིག་ སྟོན་མི་ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K5';
commit;

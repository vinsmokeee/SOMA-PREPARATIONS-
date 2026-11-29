-- ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2023, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'dzongkha'), 'comprehension', 'Comprehension' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'dzongkha'), 'essay', 'Essay' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'dzongkha'), 'grammar', 'Grammar' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'dzongkha'), 'grammar-mcq', 'Grammar MCQ' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'dzongkha'), 'grammar-in-use', 'Grammar in use' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'dzongkha'), 'translation', 'Translation' on conflict (subject_id, slug) do nothing;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'འོག་ལུ་བཀོད་མི་ འབྲི་རྩོམ་གྱི་དོན་ཚན་གཉིས་ལས་ ག་འབད་རུང་གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ཚིག་འབྲུ་ ༦༠༠ གི་ནང་འཁོད་བྲིས། (སྐུགས་ ༣༠)
(བརྗོད་དོན་ལུ་སྐུགས་ ༡༥། ཚིག་སྦྱོར་ལུ་སྐུགས་ ༡༠། འབྲི་བཀོད་ལུ་སྐུགས་ ༥།)

ང་བཅས་རའི་རྒྱལ་ཁབ་ནང་ལུ་ གཞི་སྒྱུར་ལམ་ལུགས་འདི་གིས་ རྒྱལ་ཁབ་གོང་འཕེལ་དང་ཡུན་བརྟན་ ཕྲལ་དང་ཕུག་ལུ་ ཁེ་ཕན་ག་དེ་སྦེ་ར་འབྱུང་ནི་ཨིན་པས། རྒྱབ་ཁུངས་ཚུ་བཙུགས་ཏེ་ རྩོད་གླེང་འབྲི་རྩོམ་འབད་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)
མགོ་བཙུགས། མི་དབང་མངའ་བདག་རིན་པོ་ཆེའི་ཐུགས་དགོངས་དང་འཁྲིལ་ཏེ་ ཞི་གཡོག་ ཤེས་རིག་ དཔལ་འབྱོར་ཚུ་ནང་ གཞི་སྒྱུར་གྱི་ བཅོས་བསྒྱུར་ཚུ་ འབད་དོ་ཡོད། ང་གི་ལྟ་བ་ལུ་ གཞི་སྒྱུར་འདི་གིས་ རྒྱལ་ཁབ་ལུ་ ཕྲལ་ཕུག་གཉིས་ཆ་ར་ ཁེ་ཕན་ཆེ་ཏོག་ཏོ་འབྱུང་འོང་།
ཕྲལ་གྱི་ཁེ་ཕན། ལས་ཁུངས་ཚུ་ མཉམ་བསྡོམས་འབད་དེ་ ལཱ་ཚུ་ མགྱོགས་དྲག་དང་ ཞབས་ཏོག་ཡར་དྲག་འགྱོཝ་ཨིན། ལཱ་གི་སྤུས་ཚད་ ཚད་འཛིན་འབད་ཞིནམ་ལས་ ལས་བྱེད་ཚུ་ ཚ་གྱང་བསྐྱེདཔ་ཨིན།
ཕུག་གི་ཁེ་ཕན། ཤེས་རིག་ནང་ ལག་ལེན་དང་ འཕྲུལ་རིག་གི་ཤེས་ཡོན་ ཡར་དྲག་སོང་ཞིནམ་ལས་ ན་གཞོན་ཚུ་ ལཱ་གཡོག་ལུ་ འཚམ་འོང་། དགེ་ལེགས་ཕུ་ (GMC) བཟུམ་མའི་ ལས་འགུལ་གྱིས་ ཚོང་འབྲེལ་དང་ ལཱ་གཡོག་ ལེ་ཤ་ཐོན་ཏེ་ རང་མགོ་རང་འདྲོངས་ཀྱི་ དཔལ་འབྱོར་ལུ་ ཉེ་འོང་། ན་གཞོན་ཚུ་ ཕྱི་རྒྱལ་ལུ་ འགྱོ་མི་ཡང་ ཉུང་སུ་འགྱོ་འོང་།
གདོང་ལེན། བཅོས་བསྒྱུར་གྱི་སྐབས་ ལས་བྱེད་ལ་ལུ་ཅིག་ སེམས་ཁར་མ་བབས་པ་ དངུལ་འབྲེལ་གྱི་ དཀའ་ངལ་ཚུ་ཡོདཔ་ལས་ ཁ་གསལ་གྱི་ བརྡ་སྤྲོད་དང་ མི་སེར་ག་ར་གི་ མཉམ་འབྲེལ་དགོ།
མཇུག་བསྡུ། གཞི་སྒྱུར་འདི་ ཕྲལ་ལུ་ དཀའ་ངལ་ལ་ལུ་ཡོད་རུང་ ཕུག་ལུ་ རྒྱལ་ཁབ་ ཡུན་བརྟན་དང་ དཔལ་འབྱོར་ཅན་ཅིག་བཟོ་ནིའི་ ལམ་ཨིན།', null, '[{"point": "མགོ་བཙུགས། གཞི་སྒྱུར་ (ཞི་གཡོག་ ཤེས་རིག་ དཔལ་འབྱོར་ བཅོས་བསྒྱུར་) གྱི་ངོ་སྤྲོད་དང་ རང་གི་ལྟ་བ།", "marks": 4}, {"point": "ཕྲལ་གྱི་ཁེ་ཕན་ (ལས་རིམ་ཚུ་ མགྱོགས་དྲག་ ལཱ་གི་སྤུས་ཚད་ ཞབས་ཏོག་ཡར་དྲག་ སྤྱི་ཚོགས་ཀྱི་ཡིད་ཆེས)", "marks": 8}, {"point": "ཕུག་གི་ཁེ་ཕན་ (རང་མགོ་རང་འདྲོངས་ དཔལ་འབྱོར་ ན་གཞོན་ལུ་ལཱ་གཡོག་ འཕྲུལ་རིག་ ཡུན་བརྟན་གོང་འཕེལ་ ཕུ་སེམས་གསལ་སྟོང་) རྒྱབ་ཁུངས་དང་ དཔེ།", "marks": 10}, {"point": "གདོང་ལེན་དང་ ཐབས་ལམ་ (ཉེན་ཁ་ཆུང་བ། མི་སེར་ག་ར་གི་ མཉམ་འབྲེལ།)", "marks": 5}, {"point": "མཇུག་བསྡུ།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'E1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'E1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 15.0, 1 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 10.5, 2 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 4.5, 3 from me_q where key = 'E1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'འོག་ལུ་བཀོད་མི་ འབྲི་རྩོམ་གྱི་དོན་ཚན་གཉིས་ལས་ ག་འབད་རུང་གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ཚིག་འབྲུ་ ༦༠༠ གི་ནང་འཁོད་བྲིས། (སྐུགས་ ༣༠)
(བརྗོད་དོན་ལུ་སྐུགས་ ༡༥། ཚིག་སྦྱོར་ལུ་སྐུགས་ ༡༠། འབྲི་བཀོད་ལུ་སྐུགས་ ༥།)

རང་གི་བཟའ་ཚང་དང་མི་སྡེ་ ཁྱིམ་ཚང་ རྒྱལ་ཁབ་ཚུ་དང་ མཐུན་ལམ་ག་ཅི་འབད་ཁག་ཆེ། རྒྱུད་སྐུལ་འབྲི་རྩོམ་ཅིག་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)
མགོ་བཙུགས། འཆམ་མཐུན་ཅན་གྱི་ མི་སྡེ་ཅིག་ནང་ བདེ་སྐྱིད་དང་ གོང་འཕེལ་ཡོདཔ་ཨིན། "གཅིག་སྒྲིལ་ན་ཤུགས་ཆེ" ཟེར་དོ་བཟུམ་ མཐུན་ལམ་འདི་ ང་བཅས་ར་ལུ་ ཁག་ཆེ།
བཟའ་ཚང་། ཕ་མ་དང་ བུ་ཨ་ལོ་ བར་ན་ མཐུན་ལམ་ཡོད་པ་ཅིན་ ཁྱིམ་ནང་ བདེ་སྐྱིད་ཡོདཔ་དང་ ཨ་ལོ་ཚུ་ གསོ་སྐྱོང་ལེགས་ཤོམ་ཐོབ་སྟེ་ མི་ལེགས་ཤོམ་འབད་ ཡར་འཕེལ་འགྱོཝ་ཨིན།
མི་སྡེ་དང་ ཁྱིམ་ཚང་། ཕན་ཚུན་རོགས་རམ་ (ཞིང་ལཱ་ ཁྱིམ་བརྩིག་ སྐྱིད་སྡུག་) འབད་ཞིནམ་ལས་ ཞི་བདེ་དང་ སྤྱི་ལཱ་ཚུ་ འཇམ་ཏོང་ཏོ་སྦེ་གྲུབ་ཨིན།
རྒྱལ་ཁབ། མི་སེར་ག་ར་ གཅིག་སྒྲིལ་ཡོད་པ་ཅིན་ རྒྱལ་ཁབ་ཀྱི་ ཉེན་སྲུང་དང་ རང་དབང་ བརྟན་པོ་སྦེ་སྡོདཔ་ཨིན། རྩ་བ་གསུམ་ལུ་ ཐ་དམ་ཚིག་དང་ ཡིད་ཆེས་ཡོད་པ་ཅིན་ རྒྱལ་ཡོངས་དགའ་སྐྱིད་ཀྱི་ དམིགས་ཡུལ་ ལྷོད་ཚུགས།
རྒྱུད་སྐུལ། ཁྱོད་ག་ར་གིས་ ཁྱིམ་ནང་ལས་ར་ འཆམ་མཐུན་གྱི་ དཔེ་སྟོན་འབད། མི་སྡེའི་ སྤྱི་ལཱ་ནང་ ཞུགས། ཕྱོགས་རིས་དང་ དབྱེ་འབྱེད་སྤངས། ལམ་སྲོལ་དང་ གཞུང་སྐད་ བདག་འཛིན་འཐབ།
མཇུག་བསྡུ། བཟའ་ཚང་ལས་ རྒྱལ་ཁབ་ཚུན་ མཐུན་ལམ་འདི་ བདེ་སྐྱིད་ཀྱི་ རྩ་བ་ཨིན། ང་བཅས་ག་ར་ མཉམ་སྦེ་ འཆམ་མཐུན་ བདག་འཛིན་འཐབ་གེ།', null, '[{"point": "མགོ་བཙུགས། མཐུན་ལམ་/ འཆམ་མཐུན་གྱི་དོན་དག་དང་ གལ་གནད།", "marks": 4}, {"point": "བཟའ་ཚང་ནང་ མཐུན་ལམ་གྱི་ཁེ་ཕན་ (བདེ་སྐྱིད། ཨ་ལོའི་གསོ་སྐྱོང་།)", "marks": 6}, {"point": "མི་སྡེ་དང་ ཁྱིམ་ཚང་ (ཕན་ཚུན་རོགས་རམ། ཞི་བདེ། སྤྱི་ལཱ།)", "marks": 6}, {"point": "རྒྱལ་ཁབ་ཀྱི་ མཐུན་སྒྲིལ་ (ཉེན་སྲུང་ རང་དབང་ གོང་འཕེལ་ རྒྱལ་ཡོངས་དགའ་སྐྱིད།) དཔེ་/ དཔེ་གཏམ།", "marks": 6}, {"point": "ཀློག་མི་ལུ་ རྒྱུད་སྐུལ་ (ཐབས་ལམ་) དང་ མཇུག་བསྡུ།", "marks": 8}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'E2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'E2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 15.0, 1 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 10.5, 2 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 4.5, 3 from me_q where key = 'E2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་ར་གི་ལན་བྲིས། (སྐུགས་ ༥x༢=༡༠)

a) སྟོད་ན་ཞྭ་ལྟར་མཛེས་པའི་ཡི་གུ་ག་དེམ་ཅིག་ཡོད་བྲིས། (2 marks)', 'a) སྟོད་ན་ཞྭ་ལྟར་མཛེས་པའི་ཡི་གུ་ (མགོ་ཅན) ར་ ལ་ ས་ གསུམ་ཡོད། (ར་མགོ་ ༡༢ ལ་མགོ་ ༡༠ ས་མགོ་ ༡༡ - བསྡོམས་ ༣༣)', null, '[{"point": "མགོ་ཅན་གྱི་ཡི་གུ་ ར་ ལ་ ས་ གསུམ་ (ར་མགོ ༡༢ ལ་མགོ ༡༠ ས་མགོ ༡༡ = ༣༣ ཡང་ ཆ་བཞག)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF.", "Part d) is new (the real part on ཨི་ལྡན་གྱི་ཕྲད་ was left out). Grammar answers are Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2023-l1', 1, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'L1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 1.0, 1 from me_q where key = 'L1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་ར་གི་ལན་བྲིས། (སྐུགས་ ༥x༢=༡༠)

b) སུམ་རྟགས་ཟེར་བའི་དོན་དག་ག་ཅི་ཨིན་ན་ཁུངས་བཀལ། (2 marks)', 'b) སུམ་རྟགས་ཟེར་མི་འདི་ ཐོན་མི་སམ་བྷོ་ཊ་གིས་ མཛད་པའི་ བརྡ་སྤྲོད་ཀྱི་གཞུང་ སུམ་ཅུ་པ་ དང་ རྟགས་ཀྱི་འཇུག་པ་ གཉིས་ཀྱི་ མིང་བསྡུས་ཨིན།', null, '[{"point": "སུམ་ཅུ་པ་ དང་ རྟགས་ཀྱི་འཇུག་པ་ (ཐོན་མི་སམ་བྷོ་ཊའི་ བརྡ་སྤྲོད་ཀྱི་གཞུང་ གཉིས)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF.", "Part d) is new (the real part on ཨི་ལྡན་གྱི་ཕྲད་ was left out). Grammar answers are Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2023-l1', 2, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'L1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 1.0, 1 from me_q where key = 'L1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་ར་གི་ལན་བྲིས། (སྐུགས་ ༥x༢=༡༠)

c) སུམ་ཅུ་པའི་སྐབས། ལས་དང་དགོས་ཆེད་རྟེན་གནས་དང་།། དེ་ཉིད་ཚེ་སྐབས་ལ་སྒྲ་ཡིན།། ཟེར་མི་འདི་ ག་ཅི་སླབ་ཨིན་ན་བྲིས། (2 marks)', 'c) ལ་དོན་གྱི་ཕྲད་ (སུ་ ར་ རུ་ དུ་ ན་ ལ་ ཏུ་) འདི་ཚུ་ དོན་ལྔ་ལུ་འཇུགཔ་ཨིན། ལས་ (རྣམ་དབྱེ་གཉིས་པ) དགོས་ཆེད་ (བཞི་པ) རྟེན་གནས་ (བདུན་པ) དེ་ཉིད་ དེ་ལས་ ཚེ་སྐབས་ (དུས) ཚུ་ལུ་ ལ་སྒྲ་ཟེར་སླབ་ཨིན།', null, '[{"point": "ལ་དོན་གྱི་ཕྲད་ (སུ་ ར་ རུ་ དུ་ ན་ ལ་ ཏུ་) དོན་ལྔ་ལུ་འཇུགཔ་ - ལས་ (རྣམ་དབྱེ་ ༢) དགོས་ཆེད་ (༤) རྟེན་གནས་ (༧) དེ་ཉིད་ ཚེ་སྐབས།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF.", "Part d) is new (the real part on ཨི་ལྡན་གྱི་ཕྲད་ was left out). Grammar answers are Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2023-l1', 3, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'L1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 1.0, 1 from me_q where key = 'L1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་ར་གི་ལན་བྲིས། (སྐུགས་ ༥x༢=༡༠)

d) (New question) ལྷག་བཅས་ཀྱི་ཕྲད་ ཏེ་ སྟེ་ དེ་ གསུམ་ རྗེས་འཇུག་ ག་ཅི་གི་མཐའ་མར་ཐོབ་ཨིན་ན་བྲིས། (2 marks)', 'd) ཏེ་ - རྗེས་འཇུག་ ན་ ར་ ལ་ ས་ (ད་དྲག) གི་མཐའ་མར། སྟེ་ - ག་ ང་ བ་ མ་ འ་ དང་ མཐའ་མེད་ཀྱི་མཐའ་མར། དེ་ - ད་ གི་མཐའ་མར།', null, '[{"point": "ཏེ་ - ན་ ར་ ལ་ ས་ (དང་ ད་དྲག) སྟེ་ - ག་ ང་ བ་ མ་ འ་ དང་ མཐའ་མེད། དེ་ - ད་", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF.", "Part d) is new (the real part on ཨི་ལྡན་གྱི་ཕྲད་ was left out). Grammar answers are Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2023-l1', 4, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L1d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'L1d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 1.0, 1 from me_q where key = 'L1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་ར་གི་ལན་བྲིས། (སྐུགས་ ༥x༢=༡༠)

e) རྒྱན་སྡུད་ཀྱི་ཕྲད་ ཀྱང་ འང་ ཡང་ གསུམ་ལས་ ཕྲད་ ཀྱང་ འདི་ རྗེས་འཇུག་ ག་དང་ག་གི་མཐའ་མ་ལུ་ཐོབ་སྨོ? (2 marks)', 'e) ཀྱང་ - རྗེས་འཇུག་ ག་ ད་ བ་ ས་ གི་མཐའ་མར་ཐོབ། (ང་ ན་ མ་ ར་ ལ་ ལུ་ ཡང་། འ་ དང་ མཐའ་མེད་ལུ་ འང་ ཡང་)', null, '[{"point": "ཀྱང་ - ག་ ད་ བ་ ས་ (དང་ ད་དྲག) གི་མཐའ་མར།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF.", "Part d) is new (the real part on ཨི་ལྡན་གྱི་ཕྲད་ was left out). Grammar answers are Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2023-l1', 5, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L1e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'L1e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 1.0, 1 from me_q where key = 'L1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'གསལ་བྱེད་སུམ་ཅུ་ལས་ ཤིན་ཏུ་མོའི་ཡི་གུ་གཉིས་པ་འདི།', null, 'ཤིན་ཏུ་མོ་ - ང་ ཉ་ ན་ མ། གཉིས་པ་ ཉ་ འདི་ སྡེ་པ་གཉིས་པའི་བཞི་པ་ཨིན།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'K1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'K1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྡེ་པ་གསུམ་པའི་བཞི་པ་ཨིན།', false, 1), ('B', 'སྡེ་པ་གཉིས་པའི་བཞི་པ་ཨིན།', true, 2), ('C', 'སྡེ་པ་ལྔ་པའི་བཞི་པ་ཨིན།', false, 3), ('D', 'སྡེ་པ་དང་པའི་བཞི་པ་ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'དགར་བའི་འབྱུང་ཁུངས་ཟེར་མི་འདི།', null, 'རྟ་ཚུ་ནང་ལས་ ཅང་ཤེས་ ལོགས་སུ་ཕྱེ་སྟེ་ (དགར་ཏེ་) མཆོག་ཨིན་ཟེར་མི་ - དགར་བའི་འབྱུང་ཁུངས། (Claude: check)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'K4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'K4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གཡང་ནས་ལྷུང་།', false, 1), ('B', 'རྒྱུ་ལས་འབྲས་བུ།', false, 2), ('C', 'རྟའི་ནང་ནས་ཅང་ཤེས་མཆོག་གོ།', true, 3), ('D', 'དུ་བ་འཐུལ་བ་ལས་མེ་ཡོད་པར་ཤེས།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྣམ་དབྱེ་དྲུག་པ་འབྲེལ་སྒྲའི་སྐབས་ ངོ་བོ་བདག་གཅིག་འདི།', null, 'ཟངས་དང་ མཆོད་ཀོང་ ངོ་བོ་གཅིག་ (ཟངས་ལས་བཟོ་ཡོད་པའི་ མཆོད་ཀོང) - ངོ་བོ་བདག་གཅིག།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'K5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'K5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སག་དང་གཟིག་གི་པགས་པ།', false, 1), ('B', 'གངས་ཅན་བོད་ཀྱི་ཁྲུང་ཁྲུང་།', false, 2), ('C', 'ལྷ་ཤིང་ཙན་དན་གྱི་དྲི་བསུང་།', false, 3), ('D', 'རིན་ཆེན་ཟངས་ཀྱི་མཆོད་ཀོང་།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'K5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་ར་གི་ལན་བྲིས། (སྐུགས་ ༥x༡=༥)

a) གཞུང་སྐད་ལུ་ རྫོང་ཁ་ཟེར་སླབ་དགོ་པའི་ཁུངས་དང་ རྒྱལ་ཡོངས་ཀྱི་ཁ་སྐད་འབད་ ག་གིས་སྲོལ་གཏོད་གནང་ནུག? (1 mark)', 'a) ཧེ་མ་ རྫོང་ཚུ་ནང་ གཞུང་གི་ལཱ་འབད་ཐངས་ནང་ ལག་ལེན་འཐབ་པའི་ཁ་སྐད་ཨིནམ་ལས་ རྫོང་ཁ་ཟེར་སླབ་ཨིན། འབྲུག་རྒྱལ་གསུམ་པ་ མི་དབང་འཇིགས་མེད་རྡོ་རྗེ་དབང་ཕྱུག་མཆོག་གིས་ (སྤྱི་ལོ་ ༡༩༧༡ དེ་ཅིག་ལུ) རྒྱལ་ཡོངས་ཀྱི་སྐད་སྦེ་ སྲོལ་གཏོད་གནང་ཡི། (Claude: check the year)', null, '[{"point": "རྫོང་ནང་ (གཞུང་གི་ས་ཁོངས) ལག་ལེན་འཐབ་པའི་ཁ་སྐད་ཨིནམ་ལས། རྒྱལ་ཡོངས་ཀྱི་སྐད་ - འབྲུག་རྒྱལ་གསུམ་པ་ མི་དབང་འཇིགས་མེད་རྡོ་རྗེ་དབང་ཕྱུག་མཆོག་ (སྤྱི་ལོ་ ༡༩༧༡ དེ་ཅིག)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-in-use'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF.", "Part e) is new (the real part on the meanings of བསྐྱལ། འཁྱུགས། སྐང་། འཚད། was left out)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2023-l2', 1, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'L2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 0.5, 1 from me_q where key = 'L2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་ར་གི་ལན་བྲིས། (སྐུགས་ ༥x༡=༥)

b) སྐད་ཡིག་ག་ཅི་ལུ་འབད་རུང་ ཁྱད་རྣམ་རེ་འོང་དོ་བཟུམ་ རྫོང་ཁའི་སྐད་ཡིག་ལུ་ཡང་ ཁྱད་རྣམ་ཡོད། འདི་ཅི་ར་ཨིན་ན? (1 mark)', 'b) ཞེ་ས་དང་ ཐ་མལ་གྱི་ཚིག་ ལོགས་སུ་ཡོདཔ། ཆོས་སྐད་ (བོད་ཡིག) ལས་ ཡིག་སྡེབ་ལེན་ཏེ་ ཁ་སླབ་ཐངས་ མ་འདྲཝ་ཡོདཔ།', null, '[{"point": "ཁྱད་རྣམ་ ༢ (དཔེ། ཞེ་ས་དང་ ཐ་མལ་ཕྱེ་ཡོདཔ། ཆོས་སྐད་ལས་འབྱུངམ། སྒྲ་དང་ ཡིག་སྡེབ་མ་འདྲཝ།)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-in-use'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF.", "Part e) is new (the real part on the meanings of བསྐྱལ། འཁྱུགས། སྐང་། འཚད། was left out)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2023-l2', 2, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'L2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 0.5, 1 from me_q where key = 'L2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་ར་གི་ལན་བྲིས། (སྐུགས་ ༥x༡=༥)

c) རྫོང་ཁའི་གསལ་བྱེད་ཀྱི་ཡི་གུའི་སྒྲ་གདངས་ཚུ་ ག་དེ་སྦེ་འཐོནམ་ཨིན་ན? (1 mark)', 'c) གསལ་བྱེད་ཀྱི་སྒྲ་ཚུ་ མགྲིན་པ་ རྐན་ སོ་ མཆུ་ ལྕེ་ ཚུ་གི་ སྐྱེ་གནས་ དང་ བྱེད་པ་ (ལྕེ་དང་ མཆུ་གི་ བཀོལ་ཐངས) ལས་འཐོནམ་ཨིན།', null, '[{"point": "སྐྱེ་གནས་ (མགྲིན་པ། རྐན། སོ། མཆུ། ལྕེ།) དང་ བྱེད་པ་ ལས་ འཐོནམ།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-in-use'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF.", "Part e) is new (the real part on the meanings of བསྐྱལ། འཁྱུགས། སྐང་། འཚད། was left out)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2023-l2', 3, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L2c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'L2c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 0.5, 1 from me_q where key = 'L2c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L2c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་ར་གི་ལན་བྲིས། (སྐུགས་ ༥x༡=༥)

d) རྫོང་ཁ་གོང་འཕེལ་གཏང་ནི་གི་ཐབས་ལམ་དྲག་ཤོས་གཉིས་ ཁུངས་བཀལ་ཏེ་བྲིས། (1 mark)', 'd) ༡. ཁྱིམ་དང་ ལཱ་གཡོག་ ཞབས་ཏོག་ནང་ རྫོང་ཁ་ ལག་ལེན་འཐབ་ནི་ - ལག་ལེན་མ་འཐབ་པ་ཅིན་ སྐད་ཡིག་ཉམས་འགྱོ། ༢. འཕྲུལ་རིག་དང་ བརྙན་འཕྲིན་ ཡོངས་འབྲེལ་ཐོག་ རྫོང་ཁའི་ ཅ་ཆས་ ཡར་དྲག་གཏང་ནི་ - ན་གཞོན་ཚུ་ལུ་ ཉམས་དགའ་འབྱུང་ནི་གི་དོན་ལུ།', null, '[{"point": "ཐབས་ལམ་ ༢ ཁུངས་དང་བཅས་ (ཁྱིམ་དང་ ལཱ་གཡོག་ནང་ ལག་ལེན། འཕྲུལ་རིག་ བརྙན་འཕྲིན་ཐོག་ ཡར་དྲག། སློབ་སྟོན་ཐབས་ལམ།)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-in-use'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF.", "Part e) is new (the real part on the meanings of བསྐྱལ། འཁྱུགས། སྐང་། འཚད། was left out)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2023-l2', 4, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L2d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'L2d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 0.5, 1 from me_q where key = 'L2d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L2d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་ར་གི་ལན་བྲིས། (སྐུགས་ ༥x༡=༥)

e) (New question) ཞེ་ས་བྲིས། རྐངམ། ཁ་ཟས། ཁ་སླབ་ (བྱ་ཚིག)། (1 mark)', 'e) རྐངམ་ - ཞབས། ཁ་ཟས་ - བཞེས་སྒོ། ཁ་སླབ་ - གསུང་ (གསུངས)།', null, '[{"point": "ཞབས། བཞེས་སྒོ། གསུང་ (གསུངས)།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-in-use'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF.", "Part e) is new (the real part on the meanings of བསྐྱལ། འཁྱུགས། སྐང་། འཚད། was left out)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2023-l2', 5, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L2e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'L2e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 0.5, 1 from me_q where key = 'L2e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L2e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'འོག་གི་ཡིག་རྒྱུགས་འདི་ ལེགས་ཤོམ་སྦེ་ལྷག་ཞིནམ་ལས་ དྲི་བའི་ལན་བྲིས།

༄ འབྲུག་རྒྱལ་ཁབ་འདི་ནང་ མིའི་འགྲོ་བ་གནས་ཏེ་ལོ་ངོ་སོང་ཕྲག་ལེ་ཤ་སོང་ཡོད་ལུགས་ཆོས་འབྱུང་ཚུ་ནང་གསུངས་དོ་བཟུམ་དང་ དེ་ཡང་དམ་པའི་ཆོས་ཀྱི་སྣང་བ་མེད་པར་ རྒྱལ་ཁབ་ལུ་མོན་དང་ མི་ལུ་མོན་པ་ཟེར་སླབ་སྟེ་སྡོད་པའི་ཤུལ་ལས་ བོད་ལུ་ སངས་རྒྱས་ཀྱི་བསྟན་པ་དར་ཁྱབ་བྱུང་ཞིནམ་ལས་ བོད་ཀྱི་ལྷོ་ཁ་ཐུག་གནས་ནི་དེ་གིས་ལྷོ་མོན་ཟེར་སླབ་སྲོལ་དར་ཏེ་སྡོད་ནུག།

འབྲུག་རྒྱལ་ཁབ་ཀྱི་ས་གནས་འདི་ཁར་འཚོ་བའི་མཐུན་རྐྱེན་ཚང་བའི་ཁར་ རང་བཞིན་གྱིས་བསིལ་དྲོད་སྙོམས་པའི་ ཡུལ་ལྗོངས་ འདི་ནི་ཕུ་ན་གངས་རི་ཆགས། མདའ་རུ་གཙང་པོ་འབབ། བར་ན་ཞིང་ས་བཟང་བ་ཟེར་བཤད་སྲོལ་ཅན་གྱི་ས་གནས་ ཆུ་ཤིང་ལོ་ཏོག་ཕུན་སུམ་ཚོགས་པ། སའི་མཐིལ་ལུ་རྒྱ་ཟས་ཀྱི་འབྲུ་སྣ་བཅུ་གསུམ། བར་ན་མོན་ཟས་ཀྱི་འབྲུ་སྣ་བཅུ་གསུམ། རྩེ་ལུ་བོད་ཟས་ ཀྱི་འབྲུ་སྣ་བཅུ་གསུམ་ཚང་སྟེ་ཡོདཔ་ལས་ རྒྱ་བོད་རྒྱལ་ཁབ་ཚུ་ལས་ མི་སྣ་ལེ་ཤ་ཅིག་ འབྲུག་ལུ་ལྷོད་པའི་གྲལ་ཁར་རྒྱ་གར་གྱི་ རྒྱལཔོ་སིན་དྷུ་རཱ་ཛ་བྲོས་ཟུར་གྱི་ཐོག་ལས་ བུམ་ཐང་ལུ་བྱོན་ཏེ་བཞུགས་ཞིནམ་ལས་ཚུར་ རྒྱལ་པོ་དང་འབངས་ཀྱི་རིམ་པ་དར་ཁྱབ་སོང་ཡོདཔ་སྦེ་བརྩིས་སྲོལ་ཅིག་ཡང་ཚུད་ནུག།

དེ་ལས་རྒྱལ་པོ་སིན་དྷུ་རཱ་ཛ་གིས་ བལ་ཡུལ་ལས་ཚུར་སངས་རྒྱས་གཉིས་པ་ཨོ་རྒྱན་གུ་རུ་རིན་པོ་ཆེ་འབྲུག་ལུ་འགོ་དང་པ་ གདན་འདྲེན་ཞུཝ་བཞིན་དུ་ བོད་བསམ་ཡས་མི་འགྱུར་ལྷུན་གྱིས་གྲུབ་པའི་གཙུག་ལག་ཁང་མ་བཞེངས་པའི་ མི་ལོ་ ༡༢ ཀྱི་གོང་ལུ་ ང་བཅས་རའི་རྒྱལ་ཁབ་ནང་ཨོ་རྒྱན་གུ་རུ་རིན་པོ་ཆེ་གིས་ ཞབས་བཅགས་གནང་པའི་ཤུལ་ལས་ སྐུ་དངོས་དང་རྫུ་འཕྲུལ་གྱིས་ ལན་ཐེངས་ལེ་ཤ་ཅིག་ ཞབས་བཅགས་གནང་པ་མ་ཚད་ ཆོས་ནོར་ དམ་རས་ཀྱི་གཏེར་ཁས་རི་ལུང་བཀང་གནང་པའི་ཁར་ བདུད་དང་དམ་སྲི་དེ་ཚུ་བཏུལ་བའི་མཛད་པ་ལ་སོགས་པ་མཛད་དེ་འབྲུག་ལུ་དམ་པའི་ཆོས་ཀྱི་བསྟན་པ་དར་ཁྱབ་གནང་ནུག།

དེ་གི་ཤུལ་ལས་འབྲུག་ཤར་ཕྱོགས་ཁ་ཐུག་ལུ་ལྷོད་མི་ བོད་རྒྱལ་གྲི་གུམ་བཙན་པོའི་གདུང་བརྒྱུད་དང་ ལྷ་སྲས་གཙང་མ་ལས་ ཉ་མཁར་རྒྱལ་པོ་ཟེར་མི་དང་ རྒྱལ་པོ་མཐོང་ལེགས་བཙན། ཁྲི་བརྟན་དཔལ། གནམ་བསྐོས་སྡེ། ཁུང་རི་རྒྱལ། ལྷ་བཟང་དར་ ལ་སོགས་པ་མང་རབས་ཅིག་བྱོན་ཏེ་ ཤར་ཕྱོགས་ཁ་ཐུག་གི་ཡུལ་ལུང་ཚུ་མངའ་དབང་བསྒྱུར་མི་དང་། ས་གནས་ལ་ལུ་ཅིག་ནང་ ལུང་པར་རྒྱལ་པོ་མེདཔ་ལས་ གཅིག་གིས་གཅིག་འཐབ་རྩོད་མངམ་ཐོན་ཏེ་བདེ་སྐྱིད་མ་ཐོབ་པར་གནམ་གྱི་ལྷ་ལུ་གསོལ་བ་བཏབ་སྟེ་ ལྷ་གི་དངོས་གྲུབ་སྦེ་གནང་མི་བུམ་ཐང་ཁ་ཐུག་ གདུང་ལྷ་དབང་ལ་སོགས་པ་ལྷས་ལུང་བསྟན་ཏེ་ འཁྲུངས་མི་དེ་ཚུ་གི་སྐབས་ལས་ ཚུར་ རྒྱལ་པོ་དང་འབངས་ཀྱི་ལམ་སྲོལ་དར་ཡོད་ལུགས་ཅིག་ཡང་བཤད་སྲོལ་འདུག།

དེ་ལས་དུས་རབས་༡༢་པ་ལས་ཚུར་བླམ་ལྷ་པ་དང་གནས་རྙིང་པ། ལྕགས་ཟམ་པ། ཀ་ཐོག་པ་ཚུ་གིས་ཆོས་རྒྱུན་དར་བ་མ་ཚད་ རྒྱལ་བ་ལོ་རས་པ་དང་ཕ་ཇོ་འབྲུག་སྒོམ་ཞིག་པོ། འཇམ་དབྱངས་ཀུན་དགའ་སེང་གེ་དང་རྒྱལ་དབང་རྗེ། ངག་དབང་ཆོས་རྒྱལ་དང་ འབྲུག་པ་ཀུན་ལེགས་སྲས་བརྒྱུད་ཚུ་གིས་ སྒྲུབ་བརྒྱུད་དཔལ་ལྡན་འབྲུག་པའི་བསྟན་པ་རིན་པོ་ཆེ་དང་ ཀུན་མཁྱེན་ཆོས་ཀྱི་རྒྱལ་པོ་ རྒྱལ་བ་ཀློང་ཆེན་རབ་འབྱམས་མཆོག་གིས་བུམ་ཐང་ ཐར་པ་གླིང་ལ་སོགས་པའི་གདན་ས་གླིང་བརྒྱད་ཚུ་བཅགས་གནང་ནི་དེ་གིས་ འབྲུག་ལུ་སངས་རྒྱས་ཀྱི་བསྟན་པ་རྒྱ་ཆེ་ཏོག་ཏོ་སྦེ་སྤེལ་གནངམ་མ་ཚད་ བསྟན་བཅོས་མང་རབས་ཅིག་ཡང་འབྲུག་ལུ་ བརྩམས་ཏེ་ སླར་ཡང་སྐུའི་སྐྱེ་བ་གཏེར་སྟོན་པད་མ་གླིང་པ་སྦེ་འབྲུག་ལུ་འབྱོན་ནི་གི་ཐུགས་སྨོན་ཡང་གནང་ནུག།

སྔོན་གྱི་ཐུགས་བསྐྱེད་སྨོན་ལམ་དང་འཁྲིལ་ཏེ་ སྤྱི་ལོ་ ༡༤༥༠ ལོར་འབྲུག་བུམ་ཐང་ལུ་ཀུན་མཁྱེན་ཀློང་ཆེན་རབ་འབྱམས་མཆོག་གི་ སྐུའི་སྐྱེ་བ་སྦེ་ གཏེར་ཆེན་ཆོས་ཀྱི་རྒྱལ་པོ་རིག་འཛིན་པད་མ་གླིང་པ་མཆོག་སྐུ་འཁྲུངས་ཡོདཔ་ཨིན། གཏེར་ཆེན་པད་མ་གླིང་པ་ མཆོག་གིས་འབྲུག་རྒྱལ་ཁབ་ལས་ཟབ་ཆོས་མང་རབས་ཅིག་གཏེར་ལས་བཞེས་ཏེ་ འབྲུག་རྒྱལ་ཁབ་ཀྱི་ས་གནས་ མཐའ་དབུས་ མེད་པའི་ནང་གསང་ཆེན་སྔ་འགྱུར་རིང་ལུགས་ཀྱི་བསྟན་པ་རིན་པོ་ཆེ་ བོད་ཆོས་ལྡན་གྱི་ཞིང་ལས་ལྷགཔ་སྦེ་སྤེལ་གནང་ནི་དེ་གིས་ སེམས་ལུ་བདེ་སྐྱིད་རྒྱུན་མ་ཆད་པར་འབྱུང་པའི་ རྒྱུ་མཚན་དེ་ཨིན་པས་ཟེར་ཞུ་ནི། ཨིན་རུང་རྒྱལ་ཁབ་ཀྱི་ལུང་ཕྱོགས་རེ་ནང་ ཆོས་ལུགས་རེ་དར་ཏེ་སྡོད་པ་མ་གཏོགས་ འབྲུག་རྒྱལ་ཁབ་སྲིད་གཞུང་གཅིག་གིས་ ཡུག་གཅིག་ཏུ་ དབང་བའི་དུས་སྐབས་ མ་བྱུང་པར་ལུང་ཕྱོགས་རེ་ནང་བླ་དཔོན་རེ་གིས་དབང་བསྒྱུར་ཏེ་ ལོ་ལེ་ཤ་སོང་པའི་ཤུལ་ལུ་སྤྱི་ལོ་ ༡༦༡༦ ལུ་མཐུ་ཆེན་ཆོས་ཀྱི་རྒྱལ་པོ་ཆིབས་ཁ་ལྷོ་ལུ་སྒོར་ཞིནམ་ལས་ཚུར་བདེ་སྐྱིད་ཀྱི་ཉི་མ་གསརཔ་ཤར་ཡོདཔ་ཨིན་པས།

(ཁ) ༡) ཡུལ་ལུང་ལ་ལུ་ཅིག་ནང་ རྒྱལཔོ་མེད་པར་ གནམ་གྱི་ལྷ་ལུ་གསོལ་བ་བཏབ་སྟེ་ བུམ་ཐང་ཁ་ཐུག་ གདུང་ལྷ་དབང་ ལ་སོགས་པ་ ལྷས་ལུང་བསྟན་ཏེ་འཁྲུངས་ཡོད་པའི་ལོ་རྒྱུས་འདུག། ཁྱོད་ཀྱིས་ངོས་ལེན་ག་དེ་སྦེ་ཡོད? བསམ་འཆར་ དོན་མཚམས་ ༢ ནང་བྲིས། (སྐུགས་ 4)', 'དོན་མཚམས་དང་པ། ཡིག་རྒྱུགས་དང་འཁྲིལ་བ་ཅིན་ ས་གནས་ལ་ལུ་ཅིག་ནང་ རྒྱལཔོ་མེདཔ་ལས་ མི་ཚུ་ གཅིག་གིས་གཅིག་ འཐབ་རྩོད་འབད་དེ་ བདེ་སྐྱིད་མ་ཐོབ་པར་ གནམ་གྱི་ལྷ་ལུ་ གསོལ་བ་བཏབ་ཞིནམ་ལས་ བུམ་ཐང་ཁ་ཐུག་ གདུང་ལྷ་དབང་ ལ་སོགས་པ་ ལྷས་ལུང་བསྟན་ཏེ་ འཁྲུངས་ཏེ་ རྒྱལཔོ་དང་ འབངས་ཀྱི་ ལམ་སྲོལ་ དར་ཡོད་ཟེར་ཨིན།
དོན་མཚམས་གཉིས་པ། ང་གི་ངོས་ལེན་ལུ་ ལོ་རྒྱུས་འདི་ ཁ་རྒྱུན་གྱི་ བཤད་སྲོལ་ཨིནམ་ལས་ ཡིག་ཆའི་ ཁུངས་ཁ་གསལ་མེད་རུང་ དེ་གིས་ ཧེ་མའི་མི་ཚུ་ རྒྱལཔོ་ཅིག་གིས་ འགོ་འདྲེན་དང་ ཞི་བདེ་ལུ་ ག་དེམ་ཅིག་ ཁག་ཆེཝ་སྦེ་ བལྟཝ་ཨིན་ན་སྟོནམ་ཨིན། ཡང་ ལྷ་དང་ རྒྱལཔོ་ལུ་ དད་པ་ཡོད་མི་ ང་བཅས་ཀྱི་ ལམ་སྲོལ་ཡང་ ཤེས་ཚུགས། (ངོས་ལེན་ ཡོད་ མེད་ ག་ཅི་ཨིན་རུང་ རྒྱུ་མཚན་ ཁ་གསལ་དགོ)', null, '[{"point": "ཡིག་རྒྱུགས་ནང་གི་ ལོ་རྒྱུས་ (རྒྱལཔོ་མེདཔ་ལས་ འཐབ་རྩོད་ ལྷ་ལུ་གསོལ་བ་ གདུང་ལྷ་དབང་) ཧ་གོ་ཡོདཔ།", "marks": 2}, {"point": "རང་གི་ངོས་ལེན་ རྒྱུ་མཚན་དང་བཅས་ དོན་མཚམས་ ༢", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2023-cp', 1, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཁ) ༢) (New question) ཀུན་མཁྱེན་ཀློང་ཆེན་རབ་འབྱམས་མཆོག་གིས་ འབྲུག་ལུ་ སངས་རྒྱས་ཀྱི་བསྟན་པ་ ག་དེ་སྦེ་སྤེལ་གནང་ཡི་ག? ཡིག་རྒྱུགས་དང་འཁྲིལ་ཏེ་བྲིས། (སྐུགས་ 4)', 'ཀུན་མཁྱེན་ཀློང་ཆེན་རབ་འབྱམས་མཆོག་གིས་ བུམ་ཐང་ ཐར་པ་གླིང་ ལ་སོགས་པའི་ གདན་ས་གླིང་བརྒྱད་ བཅགས་གནང་སྟེ་ འབྲུག་ལུ་ སངས་རྒྱས་ཀྱི་བསྟན་པ་ རྒྱ་ཆེ་ཏོག་ཏོ་སྦེ་ སྤེལ་གནང་ཡི། དེ་མ་ཚད་ བསྟན་བཅོས་ མང་རབས་ཅིག་ འབྲུག་ལུ་ བརྩམས་གནང་ཡི། སླར་ཡང་ སྐུའི་སྐྱེ་བ་ གཏེར་སྟོན་པད་མ་གླིང་པ་སྦེ་ འབྲུག་ལུ་ འབྱོན་ནིའི་ ཐུགས་སྨོན་གནང་ཡི།', null, '[{"point": "བུམ་ཐང་ ཐར་པ་གླིང་ ལ་སོགས་པའི་ གདན་ས་གླིང་བརྒྱད་ བཅགས་གནང་ཡི།", "marks": 1.5}, {"point": "བསྟན་བཅོས་ མང་རབས་ཅིག་ འབྲུག་ལུ་ བརྩམས་གནང་ཡི།", "marks": 1.5}, {"point": "སྐུའི་སྐྱེ་བ་ གཏེར་སྟོན་པད་མ་གླིང་པ་སྦེ་ འབྱོན་ནིའི་ ཐུགས་སྨོན་གནང་ཡི།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2023-cp', 2, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཁ) ༣) ཕུ་ན་གངས་རི་ཆགས། མདའ་རུ་གཙང་པོ་འབབ། བར་ན་ཞིང་ས་བཟང་ ཟེར་བའི་ཚིག་གི་གོ་བ་ལེན་ཏེ་ རྩོམ་ཚིགས་བཅད་གཅིག་བྲིས། (སྐུགས་ 4)', 'ཡར་ཕུ་ཁ་ལུ་ དཀར་པོའི་གངས་རི་ མཛེས་པར་ཆགས།།
མར་མདའ་ཁ་ལུ་ གཙང་པོའི་ཆུ་བོ་ ཞི་བར་འབབ།།
བར་ན་ཞིང་ས་ ལོ་ཏོག་འབྲུ་སྣ་ ཕུན་སུམ་ཚོགས།།
འབྲུག་ཡུལ་ལྗོངས་འདི་ བདེ་སྐྱིད་གནས་ཀྱི་ ཞིང་ཁམས་ཨིན།།', null, '[{"point": "ཚིག་གི་དོན་ (ཡར་ཕུ་ལུ་ གངས་རི། མར་མདའ་ལུ་ ཆུ་ཚན། བར་ན་ ཞིང་ས་ - ཡུལ་ལྗོངས་ཕུན་སུམ་ཚོགས་པ) ཧ་གོ་ཡོདཔ།", "marks": 2}, {"point": "ཚིགས་བཅད་ (རྐང་པ་ ༤ ཚིག་འབྲུ་མཉམ་པ) ཁ་གསལ།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2023-cp', 3, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཁ) ༤) འབྲུག་རྒྱལ་ཁབ་ཀྱི་ཤར་ནུབ་གཉིས་ལུ་ བྱོན་པའི་བླ་མ་རེ་རེ་གི་མཛད་རྣམ་ཐུང་ཀུ་རེ་བྲིས། (སྐུགས་ 4)', 'ཤར་ཕྱོགས། གཏེར་ཆེན་པད་མ་གླིང་པ་མཆོག་ སྤྱི་ལོ་ ༡༤༥༠ ལུ་ བུམ་ཐང་ལུ་ སྐུ་འཁྲུངས་ཏེ་ ཟབ་ཆོས་ མང་རབས་ཅིག་ གཏེར་ལས་བཞེས་ཏེ་ གསང་ཆེན་སྔ་འགྱུར་རིང་ལུགས་ཀྱི་ བསྟན་པ་ སྤེལ་གནང་ཡི། ནུབ་ཕྱོགས། ཕ་ཇོ་འབྲུག་སྒོམ་ཞིག་པོ་གིས་ དུས་རབས་ ༡༣ པ་ལུ་ འབྲུག་ལུ་བྱོན་ཏེ་ འབྲུག་པ་བཀའ་བརྒྱུད་ཀྱི་ བསྟན་པ་ ཐིམ་ཕུ་དང་ སྤ་རོ་ཕྱོགས་ལུ་ སྤེལ་གནང་ཡི། (ཡང་ན་ ཞབས་དྲུང་ངག་དབང་རྣམ་རྒྱལ་མཆོག་ སྤྱི་ལོ་ ༡༦༡༦ ལུ་བྱོན་ཏེ་ རྒྱལ་ཁབ་ གཅིག་ཏུ་བསྡམས་གནང་ཡི།)', null, '[{"point": "ཤར་ཕྱོགས་ལུ་བྱོན་པའི་བླ་མ་ (དཔེ། པད་མ་གླིང་པ་ (བུམ་ཐང) ཡང་ན་ ཀློང་ཆེན་པ) གི་ མཛད་པ།", "marks": 2}, {"point": "ནུབ་ཕྱོགས་ལུ་བྱོན་པའི་བླ་མ་ (དཔེ། ཕ་ཇོ་འབྲུག་སྒོམ་ཞིག་པོ་ ཡང་ན་ ཞབས་དྲུང་ངག་དབང་རྣམ་རྒྱལ) གི་ མཛད་པ།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2023-cp', 4, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཁ) ༥) དུས་རབས་ ༡༥ པའི་ཧེ་མ་ གསང་ཆེན་སྔ་འགྱུར་གྱི་བསྟན་པ་ སྦོམ་དར་རུང་ འབྲུག་རྒྱལ་ཁབ་འདི་ སྲིད་གཞུང་གཅིག་གིས་ ཡུག་གཅིག་ཏུ་ དབང་བའི་དུས་སྐབས་མ་བྱུང་མི་འདི་ ག་ཅི་སྦེ་ཨིན་ན? ཁུངས་བཀལ་ཏེ་ དོན་མཚམས་ ༢ ནང་བྲིས། (སྐུགས་ 4)', 'དོན་མཚམས་དང་པ། ཡིག་རྒྱུགས་དང་འཁྲིལ་བ་ཅིན་ བསྟན་པ་ དར་རུང་ རྒྱལ་ཁབ་ཀྱི་ ལུང་ཕྱོགས་རེ་ནང་ ཆོས་ལུགས་རེ་ དར་ཏེ་ བླ་དཔོན་རེ་གིས་ སོ་སོར་ དབང་བསྒྱུར་ཡི། རྒྱལ་ཁབ་ཆ་ཚང་ གཅིག་ཏུ་ བསྡམ་ནིའི་ སྲིད་གཞུང་དང་ འགོ་འདྲེན་པ་ མ་བྱུང་།
དོན་མཚམས་གཉིས་པ། ས་ཁོངས་ ཐག་རིངམ་ དང་ ལམ་འགྲུལ་ དཀའ་བ་ ཆོས་ལུགས་ མ་འདྲཝ་ཚུ་ལས་བརྟེན་ ལོ་ལེ་ཤ་ཅིག་ ཡུག་གཅིག་ཏུ་ མ་བསྡམས། སྤྱི་ལོ་ ༡༦༡༦ ལུ་ མཐུ་ཆེན་ཆོས་ཀྱི་རྒྱལ་པོ་ ཞབས་དྲུང་ངག་དབང་རྣམ་རྒྱལ་ ལྷོ་ལུ་བྱོན་ཞིནམ་ལས་ རྒྱལ་ཁབ་ གཅིག་ཏུ་བསྡམས་ཏེ་ བདེ་སྐྱིད་ཀྱི་ ཉི་མ་གསརཔ་ཤར་ཡི།', null, '[{"point": "ལུང་ཕྱོགས་རེ་ནང་ ཆོས་ལུགས་རེ་ དར་ཏེ་ བླ་དཔོན་རེ་གིས་ སོ་སོར་ དབང་བསྒྱུར་ཡོདཔ།", "marks": 2}, {"point": "སྤྱི་ཁྱབ་ཀྱི་ འགོ་འདྲེན་ མེདཔ། སྤྱི་ལོ་ ༡༦༡༦ ཞབས་དྲུང་བྱོན་ཏེ་ གཅིག་ཏུ་བསྡམས། དོན་མཚམས་ ༢", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2023-cp', 5, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཀ) འོག་གི་དྲི་བ་རེ་རེ་ལུ་ ལན་བཞི་རེ་ཡོད་ས་ལས་ ལན་ངོ་མ་འདི་གདམ་ཁ་རྐྱབ་སྟེ་བྲིས། (སྐུགས་ ༥x༡=༥)
༡) (New question) ཡིག་རྒྱུགས་དང་འཁྲིལ་བ་ཅིན་ ཨོ་རྒྱན་གུ་རུ་རིན་པོ་ཆེ་ འབྲུག་ལུ་ འགོ་དང་པ་ གདན་འདྲེན་ཞུ་མི་འདི། ཀ ཉ་མཁར་རྒྱལ་པོ་ཨིན། ཁ རྒྱལ་པོ་སིན་དྷུ་རཱ་ཛ་ཨིན། ག ཞབས་དྲུང་ངག་དབང་རྣམ་རྒྱལ་ཨིན། ང གཏེར་ཆེན་པད་མ་གླིང་པ་ཨིན།
༢) ལྷོ་མོན་ཟེར་མིང་བཏགས་དགོཔ་འདི། ཀ འབྲུག་རྒྱལ་ཁབ་འདི་ དམ་པའི་ཆོས་ཀྱི་སྣང་བ་མེད་ནི་དེ་གིས། ཁ འབྲུག་རྒྱལ་ཁབ་འདི་ བོད་ཀྱི་ལྷོ་ཁ་ཐུག་ལུ་གནས་ནི་དེ་གིས། ག འབྲུག་ལྷོ་མོན་ཁ་བཞི་ཟེར་སླབ་ནི་དེ་གིས། ང འབྲུག་རྒྱལ་ཁབ་འདི་ རི་དང་བྱག་ལུ་གནས་ནི་དེ་གིས།
༣) འབྲུག་ལུ་བསྟན་བཅོས་ལེ་ཤ་བརྩམས་གནང་མི་འདི། ཀ གཏེར་སྟོན་པད་མ་གླིང་པ་ཨིན། ཁ མཁས་དབང་དགེ་འདུན་རིན་ཨིན། ག ཕ་ཇོ་འབྲུག་སྒོམ་ཞིག་པོ་ཨིན། ང ཀུན་མཁྱེན་ཀློང་ཆེན་རབ་འབྱམས་ཨིན།
༤) ཨོ་རྒྱན་གུ་རུ་རིན་པོ་ཆེ་གིས་ འབྲུག་ལུ་ ཁག་ཆེ་ཤོས་འདི། ཀ ཞབས་ཀྱིས་བཅགས་གནང་ནུག། ཁ ཆོས་ནོར་དམ་རས་ཀྱི་གཏེར་བཀང་སྟེ་ འདྲེ་སྲིན་བཏུལ་གནང་ནུག། ག དམ་པའི་ཆོས་ཀྱི་བསྟན་པ་དར་ཁྱབ་གནང་ནུག། ང སྤ་རོ་སྟག་ཚང་ལུ་བྱོན་གནང་ནུག།
༥) འབྲུག་རྒྱལ་ཁབ་ནང་ལུ་ གོང་གི་བླ་མ་དང་དཔོན་ཚུ་ལས་ བཀའ་དྲིན་ཆེ་ཤོས། ཀ ཀུན་མཁྱེན་ཆོས་ཀྱི་རྒྱལ་པོ་ རྒྱལ་བ་ཀློང་ཆེན་པ་ཨིན་པས། ཁ མཐུ་ཆེན་ཆོས་ཀྱི་རྒྱལ་པོ་ ཞབས་དྲུང་ངག་དབང་རྣམ་རྒྱལ་ཨིན། ག ཨོ་རྒྱན་གུ་རུ་ཞུ་མི་ རྒྱལ་པོ་སིན་དྷུ་རཱ་ཛ་ཨིན། ང གཏེར་ཆེན་ཆོས་ཀྱི་རྒྱལ་པོ་ རིག་འཛིན་པད་མ་གླིང་པ་ཨིན། (སྐུགས་ 5)', '༡) ཁ  ༢) ཁ  ༣) ང  ༤) ག  ༥) ཁ', null, '[{"point": "༡) ཁ (new)", "marks": 1}, {"point": "༢) ཁ", "marks": 1}, {"point": "༣) ང", "marks": 1}, {"point": "༤) ག", "marks": 1}, {"point": "༥) ཁ (ཡིག་རྒྱུགས་ - ༡༦༡༦ ལས་ བདེ་སྐྱིད་ཀྱི་ཉི་མ་གསརཔ་ཤར)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2023-cp', 6, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 2.0, 2 from me_q where key = 'C6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 1.0, 3 from me_q where key = 'C6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ག) འོག་གི་མིང་ཚིག་ཚུ་གི་ རྣམ་གྲངས་ ལྟག་གི་ཡིག་རྒྱུགས་ནང་ལས་འཚོལ་ཏེ་བྲིས། (སྐུགས་ ༥x༡=༥)
༡) ངོ་གཟུགས། ༢) འབྲུག་པ། ༣) བཞེས་སྒོ། ༤) (New) འཐབ་འཁྲུག། ༥) (New) ཕྱོགས། (སྐུགས་ 5)', '༡) སྐུ་དངོས། ༢) མོན་པ། ༣) ཟས། ༤) འཐབ་རྩོད། ༥) ཁ་ཐུག། (Claude''s answers: check)', null, '[{"point": "༡) སྐུ་དངོས།", "marks": 1}, {"point": "༢) མོན་པ།", "marks": 1}, {"point": "༣) ཟས།", "marks": 1}, {"point": "༤) འཐབ་རྩོད། (new)", "marks": 1}, {"point": "༥) ཁ་ཐུག། (new)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2023-cp', 7, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 2.0, 2 from me_q where key = 'C7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 1.0, 3 from me_q where key = 'C7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ང) འོག་གི་མིང་ཚིག་ ༥ གི་རྗོད་ཚིག་བཟོ། གོང་གི་ཡིག་རྒྱུགས་ནང་ལས་འདྲ་བཤུས་རྐྱབ་མི་ཆོག། (སྐུགས་ ༥x༡=༥)
༡) སྲིད་གཞུང་། ༢) ཟབ་ཆོས། ༣) མི་སྣ། ༤) སླར་ཡང་། ༥) མཐུ་ཆེན། (སྐུགས་ 5)', '༡) སྲིད་གཞུང་གིས་ ན་གཞོན་ཚུ་གི་དོན་ལུ་ ལཱ་གཡོག་གི་ ལས་རིམ་གསརཔ་ བཙུགས་ཡི། ༢) བླམ་གྱིས་ སློབ་མ་ཚུ་ལུ་ ཟབ་ཆོས་ གནང་ཡི། ༣) ཚོགས་འདུ་ནང་ ས་གནས་ ག་ར་ལས་ མི་སྣ་ ཚུ་ ལྷོད་ཡི། ༤) ཡིག་རྒྱུགས་ནང་ མ་ཐོན་མི་ཚུ་གིས་ སླར་ཡང་ འབད་བཏུབ། ༥) ཨ་ཞང་གིས་ མཐུ་ཆེན་གྱི་ བླམ་ཅིག་ལས་ དབང་ཞུ་ཡི།', null, '[{"point": "༡) སྲིད་གཞུང་། རྗོད་ཚིག་ཁ་གསལ།", "marks": 1}, {"point": "༢) ཟབ་ཆོས།", "marks": 1}, {"point": "༣) མི་སྣ།", "marks": 1}, {"point": "༤) སླར་ཡང་།", "marks": 1}, {"point": "༥) མཐུ་ཆེན།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2023-cp', 8, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 2.0, 2 from me_q where key = 'C8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 1.0, 3 from me_q where key = 'C8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'translation', 'འོག་ལུ་ཨིང་སྐད་ནང་ལུ་བཀོད་དེ་ཡོད་མི་འདི་ རྫོང་ཁའི་ནང་ལུ་སྐད་སྒྱུར་འབད་དེ་བྲིས། (སྐུགས་ ༡༥)

Tackling Chorten and Lhakhang vandalism cases

The number of chortens and lhakhangs being vandalized in the country has reached an alarming level, with a total of 319 incidents recorded since 2018. As of July 31, 2023m there have been 32 chorten vandalism offences and four lhakhang vandalism offences recorded. Division IX of Police Wing, Tashigang dealt with the highest number of cases at 47.

In response to the escalating situation, the Department of Culture has been organizing caretaker workshops across the country to raise awareness on the management of cultural heritages. These workshops aim to remind caretakers of their shared responsibilities towards preserving Bhutan''s cultural heritages.

The department of also collaborating closely with the Royal Bhutan Police to enhance the security of chortens and lhakhangs through the use of Artificial Intelligence (AI).

Additionally, they are working closely with the Zhung Dratshang and local communities to protect lhakhangs. Recently, a workshop was jointly organized by the department of Culture, Dzongkhag Administration, and the Zhung Dratshang, which involved Tensum Lopens from across the country.

The Department said that despite these efforts, chortens located in remote areas are particularly vulnerable to vandalism. The department has been actively raising awareness among communities about the need to be vigilant.', 'ལན་གྱི་དཔེ།
མཆོད་རྟེན་དང་ ལྷ་ཁང་ གཏོར་བཤིག་གི་ གནད་དོན་ཚུ་ ཐག་གཅོད།
རྒྱལ་ཁབ་ནང་ མཆོད་རྟེན་དང་ ལྷ་ཁང་ གཏོར་བཤིག་འབད་མི་ཚུ་ ཉེན་ཁ་ཅན་གྱི་ གནས་ཚད་ལུ་ལྷོད་དེ་ སྤྱི་ལོ་ ༢༠༡༨ ལས་ཚུར་ བྱུང་ལས་ བསྡོམས་ ༣༡༩ ཐོ་བཀོད་འབད་ཡོདཔ་ཨིན། སྤྱི་ལོ་ ༢༠༢༣ ཟླ་ ༧ པའི་ཚེས་ ༣༡ ཚུན་ མཆོད་རྟེན་གཏོར་བཤིག་གི་ ཉེས་འགེལ་ ༣༢ དང་ ལྷ་ཁང་གཏོར་བཤིག་གི་ ཉེས་འགེལ་ ༤ ཐོ་བཀོད་འབད་ཡི། བཀྲ་ཤིས་སྒང་ ཉེན་སྲུང་ལས་སྡེའི་ སྡེ་ཚན་ ༩ པ་ གིས་ གནད་དོན་ ༤༧ སྦེ་ མང་ཤོས་ ཐག་གཅོད་འབད་ཡི།
གནས་སྟངས་ ཡར་སེང་འགྱོ་བའི་ ལན་སྦེ་ ལམ་སྲོལ་ལས་ཁུངས་ཀྱིས་ རྒྱལ་ཁབ་ཆ་མཉམ་ལུ་ ལམ་སྲོལ་ཤུལ་བཞག་ འཛིན་སྐྱོང་གི་ སྐོར་ལས་ ཤེས་ཚོར་བསྐྱེད་ནིའི་དོན་ལུ་ དཀོན་གཉེར་ཚུ་གི་ ལཱ་གི་གྲོས་ཚོགས་ ཚོགས་དོ་ཡོདཔ་ཨིན། ལཱ་གི་གྲོས་ཚོགས་འདི་ཚུ་གིས་ དཀོན་གཉེར་ཚུ་ལུ་ འབྲུག་གི་ ལམ་སྲོལ་ཤུལ་བཞག་ ཉེན་སྐྱོབ་འབད་ནིའི་ མཉམ་རུབ་ཀྱི་ འགན་ཁུར་ དྲན་གསོ་འབད་ནི་ ཨིན།
ལས་ཁུངས་དེ་གིས་ མཆོད་རྟེན་དང་ ལྷ་ཁང་ཚུ་གི་ ཉེན་སྲུང་ ཡར་དྲག་གཏང་ནིའི་དོན་ལུ་ མིས་བཟོས་རིག་ནུས་ (AI) ལག་ལེན་འཐབ་སྟེ་ འབྲུག་རྒྱལ་གཞུང་ཉེན་སྲུང་ལས་སྡེ་དང་ ཐག་ཉེ་སྦེ་ མཉམ་འབྲེལ་འབད་དོ་ཡོདཔ་ཨིན།
དེ་མ་ཚད་ ལྷ་ཁང་ཚུ་ ཉེན་སྐྱོབ་འབད་ནིའི་དོན་ལུ་ གཞུང་གྲྭ་ཚང་དང་ ས་གནས་ཀྱི་མི་སྡེ་ཚུ་དང་ཡང་ ཐག་ཉེ་སྦེ་ ལཱ་འབད་དོ་ཡོདཔ་ཨིན། ཉེ་ཆར་ ལམ་སྲོལ་ལས་ཁུངས་ རྫོང་ཁག་བདག་སྐྱོང་ དེ་ལས་ གཞུང་གྲྭ་ཚང་གིས་ མཉམ་རུབ་ཀྱིས་ ལཱ་གི་གྲོས་ཚོགས་ཅིག་ གོ་སྒྲིག་འབད་དེ་ རྒྱལ་ཁབ་ཆ་མཉམ་ལས་ བསྟན་གསུམ་སློབ་དཔོན་ཚུ་ ཞུགས་ཡི།
ལས་ཁུངས་ཀྱི་ཐོག་ལས་ ལཱ་དེ་ཚུ་འབད་རུང་ ས་ཁོངས་ཐག་རིང་སར་ཡོད་པའི་ མཆོད་རྟེན་ཚུ་ གཏོར་བཤིག་གི་ ཉེན་ཁ་ ཁྱད་པར་དུ་ཆེཝ་ཨིན་ཟེར་ སླབ་ཨིན། ལས་ཁུངས་ཀྱིས་ མི་སྡེ་ཚུ་ནང་ ཟོན་ཐག་བཅད་དགོ་པའི་ སྐོར་ལས་ ཤེས་ཚོར་ ཤུགས་ལྡན་སྦེ་ བསྐྱེད་དོ་ཡོདཔ་ཨིན།', null, '[{"point": "མགོ་མིང་དང་ དོན་ཚན་དང་པ་ - མཆོད་རྟེན་ལྷ་ཁང་ གཏོར་བཤིག་ ༣༡༩ (༢༠༡༨ ལས་) ༢༠༢༣/༧/༣༡ ཚུན་ མཆོད་རྟེན་ ༣༢ ལྷ་ཁང་ ༤ བཀྲ་ཤིས་སྒང་ ཉེན་སྲུང་སྡེ་ཚན་ ༩ པ་ ༤༧", "marks": 4}, {"point": "ལམ་སྲོལ་ལས་ཁུངས་ཀྱིས་ དཀོན་གཉེར་ཚུ་གི་དོན་ལུ་ ལཱ་གི་གྲོས་ཚོགས་ - ལམ་སྲོལ་ཤུལ་བཞག་ འཛིན་སྐྱོང་ འགན་ཁུར།", "marks": 4}, {"point": "འབྲུག་རྒྱལ་གཞུང་ཉེན་སྲུང་དང་ མིས་བཟོས་རིག་ནུས་ (AI)། གཞུང་གྲྭ་ཚང་དང་ མི་སྡེ། བསྟན་གསུམ་སློབ་དཔོན། ས་ཁོངས་ཐག་རིང་གི་ མཆོད་རྟེན་ ཉེན་ཁ་ཆེ་ - ཟོན་ཐག་བཅད་དགོ།", "marks": 5}, {"point": "ཚིག་སྦྱོར་དང་ ཡིག་སྦྱོར་ ངེས་བདེན།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'translation'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2023, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'T1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'T1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 8.0, 1 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 5.0, 2 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 2.0, 3 from me_q where key = 'T1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྔོན་འཇུག་ ག་ཅི་ར་ཨིན?', null, 'སྔོན་འཇུག་ལྔ་ - ག ད བ མ འ།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2023, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'K2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ག ད བ མ འ', true, 1), ('B', 'ཀ ཁ ག ང ཅ', false, 2), ('C', 'ག ང ད ན བ', false, 3), ('D', 'ར ལ ས ཝ ཡ', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བརྡ་སྤྲོད་ཀྱི་གཞུང་ནང་ རྣམ་དབྱེ་ བསྡོམས་ ག་དེམ་ཅིག་ཡོད?', null, 'རྣམ་དབྱེ་ བརྒྱད་ཡོད། (ངོ་བོ་ཙམ་ ལས་ བྱེད་པ་པོ་ དགོས་ཆེད་ འབྱུང་ཁུངས་ འབྲེལ་བ་ རྟེན་གནས་ བོད་པ)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2023, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'K3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༨', true, 1), ('B', '༦', false, 2), ('C', '༧', false, 3), ('D', '༩', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K3';
commit;

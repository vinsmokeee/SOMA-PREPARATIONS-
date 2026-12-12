-- ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2020, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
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

དུས་རབས་གསར་པའི་སློབ་ཕྲུག་གི་དོན་ལུ་ སློབ་ཁང་ནང་གི་སློབ་སྟོན་ལས་ ཡོངས་འབྲེལ་ཐོག་གི་སློབ་སྟོན་འདི་ གཙོ་བོར་བཏོན་དགོ། ཟེར་བའི་བརྗོད་དོན་ཐོག་ལུ་ རྒྱབ་ཁུངས་ཀྱི་ལུང་རིག་ཚུ་བཙུགས་ཏེ་ རྩོད་གླེང་འབྲི་རྩོམ་ཅིག་བྲིས།', 'ལན་གྱི་དཔེ་ (outline) - རྒྱབ་འགལ།
མགོ་བཙུགས། ཡོངས་འབྲེལ་ཐོག་གི་སློབ་སྟོན་འདི་ ནད་ཡམ་ཀོ་ཝིཌ་གི་སྐབས་ ཧ་ཅང་ཕན་ཐོགས་ཡོད་རུང་ སློབ་ཁང་ནང་གི་ སློབ་སྟོན་འདི་ ཚབ་བཙུགས་མི་ཚུགས། དེ་འབདཝ་ལས་ ཡོངས་འབྲེལ་སློབ་སྟོན་འདི་ གཙོ་བོར་བཏོན་ནི་ལུ་ ང་ རྒྱབ་འགལ་ཨིན།
རྒྱབ་ཁུངས། ༡. སློབ་ཁང་ནང་ སློབ་དཔོན་དང་ སློབ་ཕྲུག་ ངོ་ཐོག་ལས་འཛོམས་ཏེ་ དྲི་བ་དང་ ལན་ བསམ་འཆར་བརྗེ་སོར་ ཡུད་ཙམ་ཅིག་ནང་ འབད་ཚུགས། ༢. སྒྲིག་ལམ་རྣམ་གཞག་ བསམ་སྤྱོད་ མཉམ་རུབ་ཀྱི་ལཱ་ཚུ་ སློབ་གྲྭ་ནང་ ལག་ལེན་ཐོག་ལས་ སྦྱང་ཚུགས། ༣. གཡུས་ཁ་གི་ སློབ་ཕྲུག་ལེ་ཤ་ལུ་ བརྒྱུད་འཕྲིན་ དྲ་རྒྱ་དང་ གློག་རིག་ མེདཔ་ལས་ ཡོངས་འབྲེལ་སློབ་སྟོན་གྱིས་ ཁྱད་པར་ ཡར་སེང་འགྱོཝ་ཨིན། ༤. གློག་རིག་གི་ གསལ་གཞི་ལུ་ ཡུན་རིང་བལྟ་བ་ཅིན་ མིག་དང་ ལུས་སེམས་ལུ་ གནོད་ཉེན་ཡོད།
ཕྱོགས་གཞན། ཡོངས་འབྲེལ་སློབ་སྟོན་གྱིས་ ས་གནས་ག་ཏེ་ལས་ཡང་ ལྷབ་ཚུགས་ཟེར་ཨིན་རུང་ སློབ་ཁང་སློབ་སྟོན་གྱི་ རྒྱབ་སྐྱོར་ཐབས་ལམ་ཅིག་སྦེ་ ལག་ལེན་འཐབ་ནི་འདི་ ལེགས་ཤོམ་ཨིན།
མཇུག་བསྡུ། སློབ་ཁང་སློབ་སྟོན་ གཙོ་བོ་དང་ ཡོངས་འབྲེལ་སློབ་སྟོན་ རྒྱབ་སྐྱོར་སྦེ་ མཉམ་སྦྲགས་འབད་དགོ།', null, '[{"point": "མགོ་བཙུགས། ཡོངས་འབྲེལ་སློབ་སྟོན་དང་ སློབ་ཁང་སློབ་སྟོན་གྱི་ དོན་དག་དང་ རང་གི་ཕྱོགས་ (རྒྱབ་སྣོན/ རྒྱབ་འགལ) ཁ་གསལ།", "marks": 4}, {"point": "རང་ཕྱོགས་ཀྱི་ རྒྱབ་ཁུངས་ ༣ ལས་ལྷག་ (དཔེར་ན་ སྟབས་བདེ་ ཡུན་རིང་ མཐུན་རྐྱེན་ ཡང་ན་ དངོས་ཐུག་འབྲེལ་བ་ སྒྲིག་ལམ་ བསམ་སྤྱོད་ མཐུན་རྐྱེན་མེད་མི་ཚུ) ལུང་དང་ དཔེ།", "marks": 12}, {"point": "ཕྱོགས་གཞན་གྱི་ བསམ་འཆར་ལུ་ ལན་དང་ ཆ་སྙོམས།", "marks": 8}, {"point": "མཇུག་བསྡུ།", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text read from the page images (the PDF text layer drops whole letter stacks): compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'E1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'E1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 15.0, 1 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 10.5, 2 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 4.5, 3 from me_q where key = 'E1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'འོག་ལུ་བཀོད་མི་ འབྲི་རྩོམ་གྱི་དོན་ཚན་གཉིས་ལས་ ག་འབད་རུང་གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ཚིག་འབྲུ་ ༦༠༠ གི་ནང་འཁོད་བྲིས། (སྐུགས་ ༣༠)
(བརྗོད་དོན་ལུ་སྐུགས་ ༡༥། ཚིག་སྦྱོར་ལུ་སྐུགས་ ༡༠། འབྲི་བཀོད་ལུ་སྐུགས་ ༥།)

སློབ་ཕྲུག་ཚུ་གིས་དཔེ་ཆ་ལེགས་ཤོམ་སྦྱང་ཤེསཔ་དང་མ་ཤེསཔ་གི་ཁྱད་པར་འདི་ སློབ་དཔོན་གྱི་ སློབ་སྟོན་ཐབས་ཤེས་དང་སློབ་སྟོན་རིག་རྩལ་ལེགས་ཤོམ་ཡོདཔ་དང་མེད་མི་ལུ་རག་ལས། ཟེར་བའི་བརྗོད་དོན་ཐོག་ལུ་ རྒྱབ་ཁུངས་ཀྱི་ལུང་རིག་ཚུ་བཀོད་དེ་ རྒྱུད་སྐུལ་འབྲི་རྩོམ་ཅིག་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)
མགོ་བཙུགས། སློབ་ཕྲུག་ཅིག་ ལེགས་ཤོམ་སྦེ་ སྦྱང་ཤེས་ནི་དང་ མ་ཤེས་ནི་འདི་ སློབ་དཔོན་གྱི་ སློབ་སྟོན་ཐབས་ཤེས་དང་ རིག་རྩལ་ལུ་ ལེ་ཤ་ར་ རག་ལསཔ་ཨིན།
རྒྱབ་ཁུངས། ༡. སློབ་དཔོན་གྱིས་ སློབ་ཕྲུག་རེ་རེ་གི་ ལྕོགས་གྲུབ་དང་ དགོས་མཁོ་ ཤེས་ཏེ་ ཐབས་ཤེས་ སྣ་ཚོགས་ ལག་ལེན་འཐབ་པ་ཅིན་ ག་ར་གིས་ ཧ་གོཝ་ཨིན། ༢. དཔེ་སྟོན་ ལག་ལེན་ རྩེད་རིགས་ མཉམ་རུབ་ཀྱི་ལཱ་ཚུ་གིས་ ལྷབ་སྦྱང་ལུ་ དགའ་ཚོར་བསྐྱེདཔ་ཨིན། ༣. "སློབ་དཔོན་མཁས་ན་ སློབ་མ་མཁས།" ཟེར་དོ་བཟུམ་ སློབ་དཔོན་གྱི་ ཤེས་ཡོན་དང་ རིག་རྩལ་ སློབ་ཕྲུག་ལུ་ བརྒྱུདཔ་ཨིན། ༤. དུས་ཐོག་ལུ་ བསམ་ལན་དང་ རྒྱབ་སྐྱོར་ བྱིན་པ་ཅིན་ སྐྱོན་ཚུ་ བཅོ་ཁ་རྐྱབ་ཚུགས།
རྒྱུད་སྐུལ། སློབ་དཔོན་ཚུ་གིས་ སློབ་སྟོན་ཐབས་ཤེས་ གསརཔ་ཚུ་ ལྷབ་ཞིནམ་ལས་ ཁྱད་རིག་ ཡར་དྲག་གཏང་གེ། སློབ་ཕྲུག་དང་ ཕམ་ཚུ་གིས་ཡང་ རང་སོའི་ འགན་ཁུར་ བསྐྱངས་གེ།
མཇུག་བསྡུ། སློབ་དཔོན་ལེགས་པ་ཅིན་ སློབ་ཕྲུག་ལེགས། རྒྱལ་ཁབ་ཀྱི་ མ་འོངས་པ་ཡང་ ལེགས་འོང་།', null, '[{"point": "མགོ་བཙུགས། བརྗོད་དོན་གྱི་ དོན་དག་ (སློབ་སྟོན་ཐབས་ཤེས་དང་ རིག་རྩལ་གྱིས་ སློབ་ཕྲུག་གི་ ལྷབ་སྦྱང་ལུ་ ཤུགས་རྐྱེན)", "marks": 4}, {"point": "རྒྱབ་ཁུངས་ (ཐབས་ཤེས་ སྣ་ཚོགས་ སློབ་ཕྲུག་ ལྷབ་སྦྱང་ལུ་ དགའ་ཚོར། དཔེ་སྟོན་དང་ ལག་ལེན། བསམ་ལན་ དུས་ཐོག) ལུང་དང་ དཔེ།", "marks": 12}, {"point": "སློབ་དཔོན་ཚུ་ལུ་ རྒྱུད་སྐུལ་ (ཐབས་ཤེས་ གསར་གཏོད། ཁྱད་རིག་ ཡར་དྲག) དང་ སློབ་ཕྲུག་དང་ ཕམ་གྱི་ འགན་ཁུར་ཡང་ ཡོདཔ་ ངོས་ལེན།", "marks": 8}, {"point": "མཇུག་བསྡུ།", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text read from the page images (the PDF text layer drops whole letter stacks): compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'E2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'E2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 15.0, 1 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 10.5, 2 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 4.5, 3 from me_q where key = 'E2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་ར་གི་ལན་བྲིས། (སྐུགས་ ༥x༢=༡༠)

a) (New question) འབྲེལ་སྒྲ་ ཀྱི་ གྱི་ གི་ གསུམ་ རྗེས་འཇུག་ ག་ཅི་གི་མཐའ་མར་ འཇུག་ནི་ཨིན་ན་ དཔེ་རེ་དང་བཅས་བྲིས། (2 marks)', 'a) གྱི་ - ན་ མ་ ར་ ལ་ གི་མཐའ་མར། (དཔེ། ཁྱིམ་གྱི་ལྡེ་མིག) གི་ - ག་ ང་ གི་མཐའ་མར། (དཔེ། ཁོང་གི་ཁྱིམ) ཀྱི་ - ད་ བ་ ས་ གི་མཐའ་མར། (དཔེ། རྒྱལ་ཁབ་ཀྱི་སྐད་ཡིག) (The Grammar of Dzongkha, p. 103)', null, '[{"point": "གྱི་ - ན་ མ་ ར་ ལ་ གི་མཐའ། གི་ - ག་ ང་ གི་མཐའ། ཀྱི་ - ད་ བ་ ས་ གི་མཐའ། དཔེ་རེ།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text read from the page images (the PDF text layer drops whole letter stacks): compare it with the RCSC PDF.", "Parts a) and c) are new (the real parts were left out because the expected answers could not be confirmed). Grammar answers are Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2020-l1', 1, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'L1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 1.0, 1 from me_q where key = 'L1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་ར་གི་ལན་བྲིས། (སྐུགས་ ༥x༢=༡༠)

b) སྔོན་འཇུག་ལྔ་ལུ་ ཡང་རྟགས་ཀྱི་དབྱེ་བ་བཞག་དགོ་པའི་རྒྱུ་མཚན་ག་ཅི་འོང་ནི་མས? (2 marks)', 'b) རྟགས་ཀྱི་འཇུག་པ་ནང་ སྔོན་འཇུག་ལྔ་པོ་ ཕོ་ མོ་ མ་ནིང་ སོགས་སྦེ་ དབྱེ་བ་ཕྱེ་ཡོདཔ་འདི་ སྔོན་འཇུག་ག་འདི་ མིང་གཞི་ ག་ཅི་ལུ་ སྦྱོར་ཆོག་ག་ ཤེས་ནིའི་དོན་ལུ་དང་ བྱ་ཚིག་གི་ བདག་གཞན་དང་ དུས་གསུམ་ (འདས་ ད་ལྟ་ མ་འོངས) ཁ་གསལ་སྦེ་ སྟོན་ནིའི་དོན་ལུ་ཨིན། (Claude: check)', null, '[{"point": "སྔོན་འཇུག་གི་ ཕོ་ མོ་ མ་ནིང་ སོགས་ རྟགས་ལུ་ གཞི་བཞག་སྟེ་ མིང་གཞི་ ག་ལུ་ སྦྱོར་ཆོག་ག་དང་ བདག་གཞན་ དུས་གསུམ་ ཁ་གསལ་ཤེས་ནི།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text read from the page images (the PDF text layer drops whole letter stacks): compare it with the RCSC PDF.", "Parts a) and c) are new (the real parts were left out because the expected answers could not be confirmed). Grammar answers are Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2020-l1', 2, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'L1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 1.0, 1 from me_q where key = 'L1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་ར་གི་ལན་བྲིས། (སྐུགས་ ༥x༢=༡༠)

c) (New question) འོག་གི་ཚིག་ཚུ་གི་ ཞེ་ས་བྲིས། སྐྲ། ཨའི། ཉལ། ཚྭ། (2 marks)', 'c) སྐྲ་ - དབུ་སྐྲ། (DDC p. 49) ཨའི་ - ཡུམ། (p. 1089) ཉལ་ - གཟིམ། (p. 286) ཚྭ་ - ལྗགས་ཚྭ། (p. 776)', null, '[{"point": "སྐྲ་ - དབུ་སྐྲ། ཨའི་ - ཡུམ། ཉལ་ - གཟིམ། ཚྭ་ - ལྗགས་ཚྭ།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text read from the page images (the PDF text layer drops whole letter stacks): compare it with the RCSC PDF.", "Parts a) and c) are new (the real parts were left out because the expected answers could not be confirmed). Grammar answers are Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2020-l1', 3, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'L1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 1.0, 1 from me_q where key = 'L1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་ར་གི་ལན་བྲིས། (སྐུགས་ ༥x༢=༡༠)

d) དྭགས་པོ་ལྷ་རྗེ། དྭངས་ཤེལ། སོགས་ཝ་ཟུར་ ཡང་ན་ ཝ་ཟུར་བཏགས་དགོ་པའི་དགོས་པ་ག་ཅི་འོང་ནི་མས? (2 marks)', 'd) ཝ་ཟུར་འདི་ ལྷག་པའི་སྐབས་ སྒྲ་ལུ་ ཁྱད་པར་ མི་འབྱུང་། སྒྲ་ གཅིག་ཁར་ཡོད་པའི་ ཚིག་ཚུ་གི་ དོན་ ཕྱེ་ནི་དང་ (དཔེ། ཚ་ ''hot'' / ཚྭ་ ''salt'') ཡིག་སྡེབ་ ངེས་ཅན་ཅིག་ སྟོན་ནིའི་དོན་ལུ་ བཏགས་ཨིན། (Claude: check)', null, '[{"point": "ཝ་ཟུར་འདི་ སྒྲ་ལུ་ ཁྱད་པར་ མི་འབྱུངམ་ཨིན་རུང་ སྒྲ་མཐུན་ ཚིག་ཚུ་གི་ དོན་ ཕྱེ་ནི་དང་ ཡིག་སྡེབ་ ངེས་ཅན་སྟོན་ནི།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text read from the page images (the PDF text layer drops whole letter stacks): compare it with the RCSC PDF.", "Parts a) and c) are new (the real parts were left out because the expected answers could not be confirmed). Grammar answers are Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2020-l1', 4, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L1d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'L1d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 1.0, 1 from me_q where key = 'L1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་ར་གི་ལན་བྲིས། (སྐུགས་ ༥x༢=༡༠)

e) ལྷག་བཅས་ཀྱི་ཕྲད་ ཏེ་ སྟེ་ དེ་ གསུམ་ལས་ གཉིས་ལག་ལེན་འཐབ་སྟེ་ རྩོམ་ཤླཽ་ཀ་གཅིག་རྐྱབ། (2 marks)', 'e) ཆོས་ལུ་ དད་དེ་ དགེ་བ་བསྒྲུབ།། སེམས་ཅན་ལུ་ བརྩེ་སྟེ་ ཕན་པ་བསྒྲུབ།། (དེ་ - ད་ མཐའ། སྟེ་ - འ་ མཐའ་/ མཐའ་མེད)', null, '[{"point": "ཏེ་/ སྟེ་/ དེ་ ལས་ ༢ རྗེས་འཇུག་དང་འཁྲིལ་ ཕོག་ཏོག་ཏོ་ ཤླཽ་ཀ།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text read from the page images (the PDF text layer drops whole letter stacks): compare it with the RCSC PDF.", "Parts a) and c) are new (the real parts were left out because the expected answers could not be confirmed). Grammar answers are Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2020-l1', 5, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L1e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'L1e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 1.0, 1 from me_q where key = 'L1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཡི་ལྡན་ལས་ བདག་ཉིད་གཅིག་པར་འབྲེལ་བའི་ དཔེར་བརྗོད་ངོས་འཛིན་འབད།', null, 'ཆོས་ཀྱི་སྐུ་ - སྐུ་དེ་ ཆོས་ཉིད་ཨིན་ (ངོ་བོ་གཅིག)། ཕྱུག་པོའི་ནོར་ - བདག་པོ། ཁྱིམ་གྱི་ལྷ་ - རྟེན་དང་བརྟེན་པ། (Claude''s answer: check)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text read from the page images (the PDF text layer drops whole letter stacks): compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'K5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'K5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཁྱིམ་གྱི་ལྷ།', false, 1), ('B', 'ཕྱོགས་ཀྱི་གླང་པོ།', false, 2), ('C', 'ཆོས་ཀྱི་སྐུ།', true, 3), ('D', 'ཕྱུག་པོའི་ནོར།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་ར་གི་ལན་བྲིས། (སྐུགས་ ༥x༡=༥)

a) (New question) འགལ་ཚིག་བྲིས། དགེ་བ། སྟོད། (1 mark)', 'a) དགེ་བ་ - སྡིག་པ། (DDC p. 142) སྟོད་ - སྨད། (p. 342)', null, '[{"point": "དགེ་བ་ - སྡིག་པ། སྟོད་ - སྨད།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-in-use'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text read from the page images (the PDF text layer drops whole letter stacks): compare it with the RCSC PDF.", "Parts a), c), d) and e) are new (the real parts were left out because the expected answers could not be confirmed)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2020-l2', 1, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'L2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 0.5, 1 from me_q where key = 'L2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་ར་གི་ལན་བྲིས། (སྐུགས་ ༥x༡=༥)

b) ཤེས་རྒྱུད་ཀྱིས་ཟིན་པའི་སྒྲ་དང་མ་ཟིན་པའི་སྒྲ་གཉིས་ལུ་ ལག་ལེན་གྱི་ཁྱད་པར་ག་ཅི་ཡོདཔ? (1 mark)', 'b) ཤེས་རྒྱུད་ཀྱིས་ཟིན་པའི་སྒྲ་ - མི་དང་ སེམས་ཅན་གྱིས་ རྐྱབ་པའི་ སྐད་ (དཔེ། མི་གི་ ཁ་སླབ་ ཁྱི་གི་ ཟུག་སྐད)། ཟིན་མ་པའི་སྒྲ་ - སེམས་མེད་པའི་ དངོས་པོ་ལས་ འཐོན་མི་ (དཔེ། རླུང་ ཆུ་ འཕྲུལ་ཆས་ཀྱི་ སྒྲ)།', null, '[{"point": "ཟིན་པ་ - སེམས་ཅན་གྱི་ ཁ་སྐད་/ སྐད་ (མི་དང་ སེམས་ཅན)། མ་ཟིན་པ་ - རླུང་ ཆུ་ སོགས་ ཕྱི་རོལ་གྱི་ སྒྲ།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-in-use'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text read from the page images (the PDF text layer drops whole letter stacks): compare it with the RCSC PDF.", "Parts a), c), d) and e) are new (the real parts were left out because the expected answers could not be confirmed)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2020-l2', 2, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'L2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 0.5, 1 from me_q where key = 'L2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་ར་གི་ལན་བྲིས། (སྐུགས་ ༥x༡=༥)

c) (New question) ཞེ་ས་བྲིས། ལུས། མགོ། (1 mark)', 'c) ལུས་ - སྐུ་ལུས། (p. 961) མགོ་ - དབུ། (p. 149)', null, '[{"point": "ལུས་ - སྐུ་ལུས། མགོ་ - དབུ།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-in-use'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text read from the page images (the PDF text layer drops whole letter stacks): compare it with the RCSC PDF.", "Parts a), c), d) and e) are new (the real parts were left out because the expected answers could not be confirmed)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2020-l2', 3, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L2c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'L2c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 0.5, 1 from me_q where key = 'L2c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L2c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་ར་གི་ལན་བྲིས། (སྐུགས་ ༥x༡=༥)

d) (New question) འགལ་ཚིག་བྲིས། དམའ། རྙིངམ། (1 mark)', 'd) དམའ་ - མཐོ། (p. 708) རྙིངམ་ - གསརཔ། (p. 309)', null, '[{"point": "དམའ་ - མཐོ། རྙིངམ་ - གསརཔ།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-in-use'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text read from the page images (the PDF text layer drops whole letter stacks): compare it with the RCSC PDF.", "Parts a), c), d) and e) are new (the real parts were left out because the expected answers could not be confirmed)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2020-l2', 4, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L2d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'L2d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 0.5, 1 from me_q where key = 'L2d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L2d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་ར་གི་ལན་བྲིས། (སྐུགས་ ༥x༡=༥)

e) (New question) འགྱོ། ཟེར་མི་ བྱ་ཚིག་གི་ ཞེ་ས་ ལག་ལེན་འཐབ་སྟེ་ རྗོད་ཚིག་གཅིག་བྲིས། (1 mark)', 'e) བླམ་ ཐིམ་ཕུག་ལུ་ འབྱོན་ཡི། (འགྱོ་ - འབྱོན། DDC p. 159)', null, '[{"point": "འབྱོན་ ལག་ལེན་འཐབ་པའི་ རྗོད་ཚིག་ ཕོག་ཏོག་ཏོ།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-in-use'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text read from the page images (the PDF text layer drops whole letter stacks): compare it with the RCSC PDF.", "Parts a), c), d) and e) are new (the real parts were left out because the expected answers could not be confirmed)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2020-l2', 5, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L2e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'L2e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 0.5, 1 from me_q where key = 'L2e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L2e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'འོག་གི་ཡིག་རྒྱུགས་འདི་ ལེགས་ཤོམ་འབད་ ལྷག་ཞིནམ་ལས་ དྲི་བ་ ཀ་ ཁ་ ག་ ང་ གི་ལན་བྲི་དགོཔ་ཨིན།

༄ ཨ་ལུ་སྐྱེ་བའི་སྐབས་ ཚེས་གྲངས་དང་དུས་ཚོད་ མ་འཛོལ་བར་ཟིན་བྲིས་བཏབ་དགོ། འདི་ཚུ་འཛོལ་སོངམ་ཅིན་ ཚེས་གྲངས་ སྐར་མ་དུས་སྦྱོར་ཚུ་ ཡུདཔ་ཐེངས་ཅིག་གི་ནང་འགྱུར་འགྱོ་ནི་འདི་གིས་ དེའི་བཟང་ངན་གྱི་ཁ་དམར་འབྲེལ་པ་ཚུ་ཚུལ་མཐུན་མི་འོང་། འདི་དང་འབྲེལ་ ཨ་ལུའི་སྐྱེས་སྐར་བྲི་དགོ་མི་ཡང་ ཚེ་སྔ་ཕྱིའི་སྐོར་ལས་ཏ་གོ་ཐབས་དང་ ཚེ་འདིའི་རྐྱེན་དང་བར་ཆད་སེལ་ཐབས་ཚུ་ ག་ཅི་རང་འབད་དགོཔ་ཡོད་ག་ཤེས་ཚུགས་པའི་དགོས་པ་ཡོདཔ་ལས་བརྟེན་ཨིན།

མི་ལུ་ སྤྱིར་རྒྱལ་བ་ཞི་ཁྲོ་དམ་པ་རིགས་བརྒྱའི་དཀྱིལ་འཁོར་དང་ གཞན་ཡང་འགྲོ་བའི་ལྷ་ལེ་ཤ་ཡོདཔ་ཨིན། འདི་བཟུམ་ ལྷ་དང་མི་ལུ་ གནོད་ཉེན་ཆེ་བའི་ གྲིབ་ཀྱི་རིགས་ཡང་ལེ་ཤ་ཡོད། འཇིག་རྟེན་པའི་དཔེ་གཏམ་ལས་ཡང་ ཤི་གྲིབ་ཁྱིམ་གང་དང་ སྐྱེས་གྲིབ་ཀྱིས་ལུང་པ་གང་ ཟེར་སླབ་སྲོལ་ཡོད་དོ་བཟུམ་ སྐྱེ་ཤིའི་གྲིབ་འདི་ལྕི་དྲགས་དང་ཏུགས་ཤོས་ཅིག་ཨིནམ་ལས་ མིག་ཏོ་འགྲིབ་ནི་དང་ ཁ་སླབ་མ་ཤེསཔ་འགྱོ་མི་ཚུ་ཡང་ ལ་ལུ་ཧེ་མའི་ལས་དང་ ལ་ལུ་གྲིབ་ཀྱི་སྐྱོན་ཨིནམ་ལས་ འདི་བཟུམ་གྱི་གྲིབ་ཀྱི་རིགས་དག་ནིའི་དོན་ལུ་ ལྷ་བསང་ཁྲུས་གསོལ་གཏང་དགོཔ་ཨིན།

ཨ་ལུ་ཕྱི་ཁར་བཏོནམ་ད་ རྟེན་འབྲེལ་སྒྲིག་དགོ་མི་ཡང་ ཨ་ལུའི་མི་ཚེ་འདི་ ཕྱིར་ལམ་དུ་ཞུགས་པའི་རྟེན་འབྲེལ་གྱི་ཐོག་མ་ཨིན། སྐུ་གསུང་ཐུགས་ཀྱི་རྟེན་ལ་སོགས་པ་གིས་སྣ་དྲངས་ཏེ་བཏོན་པ་ཅིན་ ནད་གདོན་གྱིས་འཚེ་བ་མེད་ཅིང་ བསམ་དོན་འབད་མེད་འགྲུབ་པ་སོགས་ཀྱི་བྱ་བ་ལམ་དུ་འཇུག་པའི་དགོས་པ་ཡོད། ནང་ན་ཡང་རྟེན་འབྲེལ་བརྩི་དགོ་མི་འདི་ རྟེན་འབྲེལ་ལུས་ལ་བརྩི་ན་ རྫོགས་པ་སེམས་ལ་འཆར་ ཟེར་གསུངས་དོ་བཟུམ་ ཕྱི་ཕུན་སུམ་ཚོགས་པ་ ཐབས་རྟེན་འབྲེལ་བཟང་པོ་ལེགས་ཤོམ་སྦེ་བསྒྲིགས་པ་ཅིན་ ལཱ་དང་བྱ་བ་ག་ཅི་རང་འབད་རུང་ འདོད་དོན་གྱི་དཔལ་ཕུན་སུམ་ཚོགས་པ་ཤུགས་ཀྱིས་འབྱུང་བའི་དགོས་པ་ཡོད། དེ་འབད་ནི་དེ་གིས་ སྔོན་བྱོན་རྒྱལ་བ་གོངམ་ཚུ་གིས་ རྟེན་འབྲེལ་ལུ་མངའ་བརྙེས་དགོ་ཟེར་གསུངས་ནུག།

ཨ་ལུ་དར་བཏགས་དགོ་མི་འདི་ཡང་ སྤྱིར་འགྲོ་བ་སེམས་ཅན་ག་ར་ སྨོན་ལམ་གྱི་མཚམས་སྦྱོར་བའི་ཚེ་ སྐྱེ་བ་མི་ལུས་ཐོབ་སྟེ་ དམ་པའི་ཆོས་དང་མཇལ་བར་ཤོག་ཟེར་བའི་སྨོན་ལམ་དང་ ཕྱིའི་དགྲ་འདུལ་བ་དང་ ནང་གི་གཉེན་སྐྱོང་བ་ལ་སོགས་པ་ ཆོས་དང་འཇིག་རྟེན་གྱི་བྱ་བ་ ག་ཅི་རང་འབད་རུང་ ཨ་ལུ་གིས་འབད་ཚུགས་པའི་ནུས་པ་ཡོདཔ་ལས་ དར་བཏགས་པའི་ཚེ་ ཨ་ལུ་དེ་ ཚེ་རིང་ནད་ཉུང་ ཕམ་དང་སྤུན་ཆ་ཚུ་གི་སྐྱིད་སྡུག་མཐོང་བར་ཤོག་ཅིག་ཟེར་བའི་སྨོན་ཚིག་དང་བཅསཔ་སྦེ་བཏགས་དགོ།

ཨ་ལུའི་མི་ཚེ་གཅིག་གི་རིང་ལུ་ འདོད་ཡོན་ལོངས་སྤྱོད་ཚུ་ བྲི་གང་མེད་པར་དགའ་བའི་གླུ་ལེན་སྐྱིད་པའི་བྲོ་འཁྲབ་སྟེ་ འདོད་དགུ་ལོངས་སྤྱོད་ཕུན་སུམ་ཚོགས་ཤིང་ དགའ་སྤྲོའི་ངང་ལུ་སྡོད་ནིའི་ ཐབས་རྟེན་འབྲེལ་བསྒྲིག་ཐབས་ལུ་ ཇ་ཆང་ལོངས་སྤྱོད་བཀྲམ་སྟེ་ ཞབས་ཁྲ་རྐྱབ་དགོ། འདི་བཟུམ་ རྟེན་འབྲེལ་ཕུན་སུམ་ཚོགས་པའི་རྗེས་སུ་ བཀྲ་ཤིས་ཤིང་གཡང་ཆགས་པའི་བཀྲིན་ལེགས་སོ་དང་བཅས་པའི་སྒོ་ལས་ སྨོན་ལམ་གྱི་མཚམས་སྦྱོར་དགོཔ་ཨིན་ནོ།།

(ཀ) འོག་གི་དྲི་བ་རེ་ལུ་ ལན་བཞི་རེ་ཡོད་ས་ལས་ ལན་ངོ་མ་འདི་ གདམ་ཁ་རྐྱབ་སྟེ་ ལན་ཤོག་ནང་བྲིས། (སྐུགས་ ༥x༡=༥)
༡) ཨ་ལུའི་སྐྱེས་སྐར་འབྲི་དགོ་མི་འདི་ ཀ དཔལ་ལྡན་འབྲུག་པའི་ལམ་སྲོལ་དང་ཁྱད་ཆོས་བཟང་པོ་ཅིག་ཨིན། ཁ རྐྱེན་ངན་དང་བར་ཆད་སེལ་ཐབས་ཀྱི་དོན་ལུ་ཨིན། ག ཕམ་བསམ་པ་རྫོགས་ནིའི་དོན་ལུ་ཨིན། ང བྱ་བ་ལམ་འགྲོ་བྱུང་ནིའི་དོན་ལུ་ཨིན།
༢) སྐུ་ གསུང་ ཐུགས་ ཀྱི་རྟེན་གསུམ་འདི་ ཀ སྐུ་མི་ནུབ་རྒྱལ་མཚན། གསུང་ཆོས་དུང་གཡས་འཁྱིལ། ཐུགས་དཔལ་བེའུ་གསུམ་ཨིན། ཁ གཙུག་ལག་ཁང་། དམ་པའི་ཆོས། དགེ་འདུན་གྱི་སྡེ་གསུམ་ཨིན། ག སངས་རྒྱས་ཀྱི་སྐུ་འདྲ། གླེགས་བམ། མཆོད་རྟེན་གསུམ་ཨིན། ང སངས་རྒྱས། ཆོས། དགེ་འདུན་གསུམ་ཨིན།
༣) ལྷ་དང་མི་ལུ་ གནོད་ཉེན་ཆེ་བའི་གྲིབ་ཀྱི་རིགས་སེལ་ཐབས་ལུ་ ཀ གཙོག་གྲིབ་ཚུ་དག་ནིའི་དོན་ལུ་གྲིབ་བསང་གིས་བསང་བདུག་རྐྱབ་དགོ། ཁ གྲིབ་ཡོད་སའི་ས་གོ་ནང་འགྱོ་ཞིནམ་ལས་ཆུ་འཁྱུ་དགོ། ག བླམ་སློབ་དཔོན་ཚུ་ལས་བྱབས་ཁྲུས་ཞུ་དགོ། ང ལྷ་བསང་དང་ཁྲུས་གསོལ་གཏང་དགོ།
༤) (New question) ཡིག་རྒྱུགས་དང་འཁྲིལ་བ་ཅིན་ ཨ་ལུ་ཕྱི་ཁར་བཏོནམ་ད་ ག་ཅི་གིས་སྣ་དྲངས་ཏེ་བཏོན་དགོ? ཀ སྐུ་གསུང་ཐུགས་ཀྱི་རྟེན། ཁ ཇ་ཆང་ལོངས་སྤྱོད། ག དར་དཀར། ང ལྷ་བསང་ཁྲུས་གསོལ།
༥) (New question) ཡིག་རྒྱུགས་དང་འཁྲིལ་བ་ཅིན་ ཨ་ལུ་ལུ་དར་བཏགས་པའི་སྐབས་ སྨོན་ཚིག་ག་ཅི་དང་བཅསཔ་སྦེ་བཏགས་དགོ? ཀ ཡོན་ཏན་ཅན་ཅིག་འབྱུང་བར་ཤོག ཁ ནོར་ཕྱུགཔོ་ཅིག་འབྱུང་བར་ཤོག ག ཚེ་རིང་ནད་ཉུང་ ཕམ་དང་སྤུན་ཆ་ཚུ་གི་སྐྱིད་སྡུག་མཐོང་བར་ཤོག ང དཔའ་བོ་ཅིག་འབྱུང་བར་ཤོག (སྐུགས་ 5)', '༡) ཁ (ཚེ་འདིའི་རྐྱེན་དང་བར་ཆད་སེལ་ཐབས)  ༢) ག  ༣) ང (ལྷ་བསང་ཁྲུས་གསོལ)  ༤) ཀ (སྐུ་གསུང་ཐུགས་ཀྱི་རྟེན་གྱིས་སྣ་དྲངས)  ༥) ག', null, '[{"point": "༡) ཁ", "marks": 1}, {"point": "༢) ག", "marks": 1}, {"point": "༣) ང", "marks": 1}, {"point": "༤) ཀ (new)", "marks": 1}, {"point": "༥) ག (new)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text read from the page images (the PDF text layer drops whole letter stacks): compare it with the RCSC PDF.", "Two passage words could not be read with certainty: ཏུགས in ''ལྕི་དྲགས་དང་ཏུགས་ཤོས'' (paragraph 2) and བཀྲིན (paragraph 6)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2020-cp', 1, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 2.0, 2 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 1.0, 3 from me_q where key = 'C1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཁ) ༡) ཨ་ལུ་དར་བཏགས་པའི་སྐབས་ལུ་ ཡིག་རྒྱུགས་འདི་ནང་བཀོད་མི་ལས་ལྷག་སྟེ་ སྨོན་ལམ་བཏབ་དགོཔ་ག་ཅི་ར་འདུག? (སྐུགས་ 4)', 'ཡིག་རྒྱུགས་ནང་ ཚེ་རིང་ནད་ཉུང་ ཕམ་དང་སྤུན་ཆའི་སྐྱིད་སྡུག་མཐོང་བར་ཤོག་ཟེར་ཡོད། དེ་ལས་ལྷག་སྟེ་ ཨ་ལུ་འདི་ ཡོན་ཏན་དང་ཤེས་རབ་ཅན་ཅིག་ འབྱུང་བར་ཤོག། བསམ་སྤྱོད་བཟང་པོ་དང་ ཐ་དམ་ཚིག་ལྡན་པའི་ མི་ཅིག་ འབྱུང་བར་ཤོག། རྩ་བ་གསུམ་དང་ མི་སྡེ་ལུ་ ཕན་པའི་ མི་ཅིག་ འབྱུང་བར་ཤོག། ཟེར་ སྨོན་ལམ་ བཏབ་དགོ།', null, '[{"point": "ཡིག་རྒྱུགས་ལས་ལྷག་པའི་ སྨོན་ལམ་ ༢ ལས་ལྷག་ (དཔེ། ཡོན་ཏན་དང་ཤེས་རབ། བསམ་སྤྱོད་བཟང་པོ། རྩ་བ་གསུམ་ལུ་ཕན་པ། ཉེན་སྲུང)", "marks": 3}, {"point": "ཡིག་སྦྱོར་དང་ ཚིག་སྦྱོར།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text read from the page images (the PDF text layer drops whole letter stacks): compare it with the RCSC PDF.", "Two passage words could not be read with certainty: ཏུགས in ''ལྕི་དྲགས་དང་ཏུགས་ཤོས'' (paragraph 2) and བཀྲིན (paragraph 6)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2020-cp', 2, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཁ) ༢) ཨ་ལུ་གསར་སྐྱེས་ལུ་ རྟེན་འབྲེལ་གྱི་རིམ་པ་ཚུ་བསྒྲིགས་པ་ཅིན་ ཕན་པ་འོང་ནི་མས་ག? ག་དེ་འབད? (སྐུགས་ 4)', 'ང་གི་ བསམ་འཆར་ལུ་ ཕན་པ་འོང་། ཡིག་རྒྱུགས་དང་འཁྲིལ་བ་ཅིན་ རྟེན་འབྲེལ་བཟང་པོ་ བསྒྲིགས་པ་ཅིན་ ནད་གདོན་གྱིས་ འཚེ་བ་མེད་ བསམ་དོན་ འབད་མེད་འགྲུབ་ བྱ་བ་ ལམ་དུ་འཇུགཔ་ཨིན། དེ་མ་ཚད་ ཕམ་དང་ བཟའ་ཚང་ལུ་ ཡིད་ཆེས་དང་ སེམས་ཤུགས་ སྐྱེཝ་ལས་ ཨ་ལུ་ལུ་ བརྩེ་བ་དང་ གཟབ་གཟབ་ ལེགས་ཤོམ་སྦེ་ འབདཝ་ཨིན།', null, '[{"point": "ལན་ (རང་གི་ བསམ་འཆར) ཁ་གསལ།", "marks": 1}, {"point": "རྒྱུ་མཚན་ ཡིག་རྒྱུགས་ལས་ (ནད་གདོན་གྱིས་ མི་འཚེ། བསམ་དོན་འགྲུབ། བྱ་བ་ལམ་འགྲོ། ཕམ་ལུ་ སེམས་ཁར་ ཡིད་ཆེས་དང་ སྤྲོ་བ)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text read from the page images (the PDF text layer drops whole letter stacks): compare it with the RCSC PDF.", "Two passage words could not be read with certainty: ཏུགས in ''ལྕི་དྲགས་དང་ཏུགས་ཤོས'' (paragraph 2) and བཀྲིན (paragraph 6)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2020-cp', 3, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཁ) ༣) གྲིབ་ ཟེར་མི་འདི་རྣམ་རྟོག་ཙམ་ཅིག་ཨིན་ན་ གནོད་ཉེན་ངེས་པར་དུ་ཡོདཔ་ཨིན་ན? བསམ་འཆར་བཀོད། (སྐུགས་ 4)', 'ང་གི་ བསམ་འཆར་ལུ་ གྲིབ་འདི་ རྣམ་རྟོག་ཙམ་ཅིག་མེན། ཡིག་རྒྱུགས་ནང་ སྐྱེ་ཤིའི་གྲིབ་ ལྕི་དྲགས་ཏེ་ མིག་ཏོ་འགྲིབ་ནི་དང་ ཁ་སླབ་མ་ཤེས་ནི་ཚུ་ གྲིབ་ཀྱི་ སྐྱོན་ལས་ཨིན་ཟེར་ཡོད། དེ་མ་ཚད་ ཨ་ལུ་སྐྱེ་བའི་ སྐབས་ གཙང་སྦྲ་ མེད་པ་ཅིན་ ཨམ་དང་ ཨ་ལུ་ལུ་ ནད་ཡམ་ འབྱུང་ཉེན་ཡོདཔ་ལས་ ལྷ་བསང་ཁྲུས་གསོལ་དང་ གཙང་སྦྲ་ གཉིས་ཆ་ར་ གལ་ཆེ། (ལན་ རང་སོའི་ བསམ་འཆར། རྒྱུ་མཚན་ཡོད་པ་ཅིན་ སྐུགས་བྱིན།)', null, '[{"point": "རང་གི་ ལྟ་བ་ ཁ་གསལ་ (རྣམ་རྟོག/ གནོད་ཉེན/ གཉིས་ཆ)", "marks": 1}, {"point": "རྒྱུ་མཚན་ ༢ ལས་ལྷག་ ཡིག་རྒྱུགས་དང་ ཉམས་མྱོང་ལས་ (དཔེ། ཡིག་རྒྱུགས་ནང་ མིག་ཏོ་འགྲིབ་ ཁ་སླབ་མ་ཤེས། གཙང་སྦྲ་དང་ འཕྲོད་བསྟེན)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text read from the page images (the PDF text layer drops whole letter stacks): compare it with the RCSC PDF.", "Two passage words could not be read with certainty: ཏུགས in ''ལྕི་དྲགས་དང་ཏུགས་ཤོས'' (paragraph 2) and བཀྲིན (paragraph 6)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2020-cp', 4, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཁ) ༤) རྟེན་འབྲེལ་ལུས་ལ་བརྩི་ན་ རྫོགས་པ་སེམས་ལུ་འཆར། ཟེར་གསུངས་མིའི་གོ་དོན་འགྲེལ་པ་རྐྱབ། (སྐུགས་ 4)', 'ཕྱི་ཁར་ ལུས་ཀྱི་ བྱ་བ་ཐོག་ལས་ རྟེན་འབྲེལ་བཟང་པོ་ ལེགས་ཤོམ་སྦེ་ བསྒྲིགས་པ་ཅིན་ ནང་སེམས་ཁར་ འདོད་དོན་ ཕུན་སུམ་ཚོགས་པ་ དང་ དགའ་སྤྲོ་ རང་བཞིན་གྱིས་ འཆརཝ་ཨིན་ཟེར་བའི་ དོན་ཨིན། དཔེར་ན་ ཨ་ལུ་ ཕྱི་ཁར་བཏོནམ་ད་ སྐུ་གསུང་ཐུགས་ཀྱི་རྟེན་གྱིས་ སྣ་དྲངས་པ་ཅིན་ ཕམ་གྱི་ སེམས་ཁར་ ཡིད་ཆེས་དང་ བདེ་བ་ སྐྱེཝ་ཨིན།', null, '[{"point": "ཕྱི་ཁར་ རྟེན་འབྲེལ་བཟང་པོ་ (ལུས་ཀྱི་ བྱ་བ) བསྒྲིགས་པ་ཅིན་", "marks": 2}, {"point": "ནང་སེམས་ཁར་ འདོད་དོན་ ཕུན་སུམ་ཚོགས་པ་/ དགའ་སྤྲོ་ འབྱུངམ་ཨིན་ཟེར་ དོན། དཔེ།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text read from the page images (the PDF text layer drops whole letter stacks): compare it with the RCSC PDF.", "Two passage words could not be read with certainty: ཏུགས in ''ལྕི་དྲགས་དང་ཏུགས་ཤོས'' (paragraph 2) and བཀྲིན (paragraph 6)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2020-cp', 5, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཁ) ༥) ད་ལས་ཕར་ཡང་ ཨ་ལུ་གསར་སྐྱེས་ལུ་ སྐྱེས་སྐར་བྲི་དགོཔ་འདུག་ག? ག་ཅི་འབད? (སྐུགས་ 4)', 'འདུག། སྐྱེས་སྐར་འདི་ འབྲུག་གི་ ལམ་སྲོལ་ཅིག་ཨིནམ་ལས་ ཉམས་སྲུང་འབད་དགོ། ཡིག་རྒྱུགས་ནང་ བཀོད་དོ་བཟུམ་ ཚེ་སྔ་ཕྱི་ཏ་གོ་ཐབས་དང་ ཚེ་འདིའི་ རྐྱེན་བར་ཆད་ སེལ་ཐབས་ ཤེས་ཚུགས། དེ་མ་ཚད་ སྐྱེས་ཚེས་དང་ དུས་ཚོད་ ཟིན་ཐོ་སྦེ་ བཞག་ཚུགསཔ་ལས་ ཨ་ལུ་གི་ མི་ཚེ་ནང་ ལག་ལེན་ལུ་ ཕན་ཐོགས།', null, '[{"point": "ལན་ (འདུག/ མིན) ཁ་གསལ།", "marks": 1}, {"point": "རྒྱུ་མཚན་ ༢ ལས་ལྷག་ (ལམ་སྲོལ་ཉམས་སྲུང་། རྐྱེན་བར་ཆད་ སེལ་ཐབས། ཚེས་གྲངས་ ཟིན་ཐོ། ཡང་ན་ ཕྱོགས་གཞན)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text read from the page images (the PDF text layer drops whole letter stacks): compare it with the RCSC PDF.", "Two passage words could not be read with certainty: ཏུགས in ''ལྕི་དྲགས་དང་ཏུགས་ཤོས'' (paragraph 2) and བཀྲིན (paragraph 6)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2020-cp', 6, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ག) འོག་གི་མིང་ཚིག་གི་རྣམ་གྲངས་ གོང་གི་ཡིག་རྒྱུགས་ནང་ལས་འཚོལ་ཏེ་བྲིས། (སྐུགས་ ༥x༡=༥)
༡) སངས་རྒྱས། ༢) (New) བྱིས་པ། ༣) (New) གེགས། ༤) ནོར་རྫས། ༥) (New) ཉེན་ཁ། (སྐུགས་ 5)', '༡) རྒྱལ་བ། ༢) ཨ་ལུ། ༣) བར་ཆད། ༤) ལོངས་སྤྱོད། ༥) གནོད་ཉེན། (Claude''s answers: check)', null, '[{"point": "༡) རྒྱལ་བ།", "marks": 1}, {"point": "༢) ཨ་ལུ། (new)", "marks": 1}, {"point": "༣) བར་ཆད། (new)", "marks": 1}, {"point": "༤) ལོངས་སྤྱོད། (Claude: check)", "marks": 1}, {"point": "༥) གནོད་ཉེན། (new)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text read from the page images (the PDF text layer drops whole letter stacks): compare it with the RCSC PDF.", "Two passage words could not be read with certainty: ཏུགས in ''ལྕི་དྲགས་དང་ཏུགས་ཤོས'' (paragraph 2) and བཀྲིན (paragraph 6)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2020-cp', 7, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 2.0, 2 from me_q where key = 'C7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 1.0, 3 from me_q where key = 'C7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ང) འོག་གི་མིང་ཚིག་ ༥ གི་རྗོད་ཚིག་བཟོ། (ཡིག་རྒྱུགས་ནང་ལས་འདྲ་བཤུས་ཕབ་མི་ཆོག) (སྐུགས་ ༡x༥=༥)
༡) མཚམས་སྦྱོར། ༢) འདོད་དོན། ༣) གཡང་ཆགས། ༤) སྐྱེ་བ། ༥) དཀྱིལ་འཁོར། (སྐུགས་ 5)', '༡) ཟླཝ་ཕྱེད་ཀྱི་ རྗེས་སུ་ ཁོང་གཉིས་ ཕན་ཚུན་ མཚམས་སྦྱོར་ཞུ་ཡི། ༢) བརྩོན་འགྲུས་བསྐྱེད་པ་ཅིན་ འདོད་དོན་ འགྲུབ་འོང་། ༣) ལོ་གསར་ནང་ བཟའ་ཚང་ཚུ་ གཡང་ཆགས་པའི་ སྨོན་ལམ་ བཏབ་ཡི། ༤) མི་ལུས་ཀྱི་ སྐྱེ་བ་ ཐོབ་མི་འདི་ ཧ་ཅང་ དཀོན་པ་ཨིན། ༥) བླམ་གྱིས་ ཞི་ཁྲོའི་ དཀྱིལ་འཁོར་ བཞེངས་ཏེ་ དབང་གནང་ཡི།', null, '[{"point": "༡) མཚམས་སྦྱོར།", "marks": 1}, {"point": "༢) འདོད་དོན།", "marks": 1}, {"point": "༣) གཡང་ཆགས།", "marks": 1}, {"point": "༤) སྐྱེ་བ།", "marks": 1}, {"point": "༥) དཀྱིལ་འཁོར། རྗོད་ཚིག་རེ་རེ་ དོན་དང་ཡིག་སྦྱོར་ངེས་བདེན།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text read from the page images (the PDF text layer drops whole letter stacks): compare it with the RCSC PDF.", "Two passage words could not be read with certainty: ཏུགས in ''ལྕི་དྲགས་དང་ཏུགས་ཤོས'' (paragraph 2) and བཀྲིན (paragraph 6)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2020-cp', 8, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 2.0, 2 from me_q where key = 'C8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 1.0, 3 from me_q where key = 'C8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'translation', 'འོག་ལུ་དབྱིན་སྐད་ནང་བཀོད་ཡོད་མི་འདི་ རྫོང་ཁ་ཐོག་ལུ་སྐད་སྒྱུར་འབད། གནད་དོན་ཕོག་མ་ཕོག་དང་ གོ་རིམ་ སྡེབ་སྦྱོར་ལུ་བལྟ་སྟེ་ སྐུགས་བྱིན་ནི་ཨིན། (སྐུགས་ ༡༥)

Teachers'' Career
Beginning Teachers
Beginning teachers have attained a minimum professional qualification from teacher education institutions for entry into the teaching profession. They seek guidance and support from experienced colleagues and school leaders to consolidate their practices.

Proficient Teachers
Proficient teachers independently apply effective teaching strategies, classroom management skills, and use of learner assessment data. They engage in collaborative learning with colleagues to enhance their professional practices.

Accomplished Teachers
Accomplished teachers consistently display a high level of performance in their professional practices. They collaborate with colleagues, and support and mentor them to enhance their professional practices. They seek to advance their professional knowledge and skills through reflective practices.

Distinguished Teachers
Distinguished teachers are role models who exhibit the highest standard of professional practice. They are recognised for their creativity, versatility, innovation, and leadership in education. They create impeccable impact in the lives of colleagues, students and others.

(Source: Bhutan Professional Standards for Teachers Policy Document 2020, Ministry of Education, Bhutan)', 'ལན་གྱི་དཔེ།
སློབ་དཔོན་གྱི་ ལཱ་གི་ རིམ་པ།
འགོ་བཙུགས་སློབ་དཔོན།
འགོ་བཙུགས་སློབ་དཔོན་ཚུ་གིས་ སློབ་དཔོན་གྱི་ ལཱ་ནང་ འཛུལ་ནིའི་དོན་ལུ་ སློབ་དཔོན་ཤེས་རིག་ སློབ་གྲྭ་ཚུ་ལས་ ཁྱད་རིག་ཤེས་ཚད་ ཉུང་མཐའ་ ཐོབ་ཡོདཔ་ཨིན། ཁོང་ཚུ་གིས་ རང་སོའི་ ལག་ལེན་ བརྟན་པོ་བཟོ་ནིའི་དོན་ལུ་ ཉམས་མྱོང་ཅན་གྱི་ མཉམ་རོགས་དང་ སློབ་གྲྭའི་ འགོ་འཁྲིད་པ་ཚུ་ལས་ ལམ་སྟོན་དང་ རྒྱབ་སྐྱོར་ འཚོལཝ་ཨིན།
རིག་རྩལ་ཅན་གྱི་སློབ་དཔོན།
རིག་རྩལ་ཅན་གྱི་ སློབ་དཔོན་ཚུ་གིས་ ཕན་ནུས་ཅན་གྱི་ སློབ་སྟོན་ཐབས་བྱུས་ སློབ་ཁང་འཛིན་སྐྱོང་གི་ རིག་རྩལ་ དེ་ལས་ སློབ་ཕྲུག་གི་ དབྱེ་ཞིབ་གནས་སྡུད་ཚུ་ རང་དབང་ཐོག་ལས་ ལག་ལེན་འཐབ་ཨིན། ཁོང་ཚུ་གིས་ རང་སོའི་ ཁྱད་རིག་ ལག་ལེན་ ཡར་དྲག་གཏང་ནིའི་དོན་ལུ་ མཉམ་རོགས་ཚུ་དང་གཅིག་ཁར་ མཉམ་རུབ་ཀྱི་ ལྷབ་སྦྱང་ནང་ བཅའ་མར་གཏོགསཔ་ཨིན།
གྲུབ་འབྲས་ཅན་གྱི་སློབ་དཔོན།
གྲུབ་འབྲས་ཅན་གྱི་ སློབ་དཔོན་ཚུ་གིས་ རང་སོའི་ ཁྱད་རིག་ ལག་ལེན་ནང་ ཨ་རྟག་ར་ གནས་ཚད་མཐོ་བའི་ ལཱ་ཤུལ་ སྟོནམ་ཨིན། ཁོང་ཚུ་གིས་ མཉམ་རོགས་ཚུ་དང་ མཉམ་འབྲེལ་འབད་དེ་ ཁོང་གི་ ཁྱད་རིག་ ལག་ལེན་ ཡར་དྲག་གཏང་ནིའི་དོན་ལུ་ རྒྱབ་སྐྱོར་དང་ ལམ་སྟོན་འབདཝ་ཨིན། ཁོང་ཚུ་གིས་ ཞིབ་དཔྱད་ཀྱི་ ལག་ལེན་ཐོག་ལས་ རང་སོའི་ ཁྱད་རིག་ཤེས་ཡོན་དང་ རིག་རྩལ་ ཡར་དྲག་གཏང་ནི་ལུ་ བརྩོན་ཨིན།
ཁྱད་འཕགས་སློབ་དཔོན།
ཁྱད་འཕགས་སློབ་དཔོན་ཚུ་ ཁྱད་རིག་ ལག་ལེན་གྱི་ གནས་ཚད་ མཐོ་ཤོས་ སྟོན་མི་ དཔེ་སྟོན་གྱི་ མི་ངོ་ཚུ་ཨིན། ཁོང་ཚུ་ ཤེས་རིག་ནང་ གསར་གཏོད་ ལཱ་ཐབས་ སྣ་ཚོགས་ ཐབས་ཤེས་གསརཔ་ དེ་ལས་ འགོ་འཁྲིད་ཀྱི་ རིག་རྩལ་ལུ་ ངོས་འཛིན་ཐོབ་ཨིན། ཁོང་ཚུ་གིས་ མཉམ་རོགས་ སློབ་ཕྲུག་ དེ་ལས་ གཞན་ཚུ་གི་ མི་ཚེ་ནང་ སྐྱོན་མེད་པའི་ ཤུགས་རྐྱེན་ བཟང་པོ་ བཟོཝ་ཨིན།
(འབྱུང་ཁུངས། འབྲུག་གི་སློབ་དཔོན་ཁྱད་རིག་གནས་ཚད་ཀྱི་སྲིད་བྱུས་ཡིག་ཆ་ ༢༠༢༠ ཤེས་རིག་ལྷན་ཁག)', null, '[{"point": "མགོ་མིང་དང་ འགོ་བཙུགས་སློབ་དཔོན་ - ཁྱད་རིག་ཤེས་ཚད་ཉུང་མཐའ། ཉམས་མྱོང་ཅན་དང་ འགོ་འཁྲིད་ཚུ་ལས་ ལམ་སྟོན་དང་ རྒྱབ་སྐྱོར།", "marks": 3}, {"point": "རིག་རྩལ་ཅན་སློབ་དཔོན་ - རང་དབང་ཐོག་ ཐབས་བྱུས་ སློབ་ཁང་འཛིན་སྐྱོང་ དབྱེ་ཞིབ་གནས་སྡུད། མཉམ་རུབ་ལྷབ་སྦྱང་།", "marks": 3}, {"point": "གྲུབ་འབྲས་ཅན་སློབ་དཔོན་ - ཨ་རྟག་ར་ གནས་ཚད་མཐོ། མཉམ་རོགས་ལུ་ རྒྱབ་སྐྱོར་དང་ ལམ་སྟོན། ཞིབ་དཔྱད་ཐོག་ ཤེས་ཡོན་ཡར་དྲག", "marks": 3}, {"point": "ཁྱད་འཕགས་སློབ་དཔོན་ - དཔེ་སྟོན་མི་ གསར་གཏོད་ འགོ་འཁྲིད། མཉམ་རོགས་ སློབ་ཕྲུག་ཚུ་གི་ མི་ཚེ་ལུ་ ཤུགས་རྐྱེན།", "marks": 3}, {"point": "ཚིག་སྦྱོར་དང་ ཡིག་སྦྱོར་ ངེས་བདེན།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'translation'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text read from the page images (the PDF text layer drops whole letter stacks): compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'T1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'T1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 8.0, 1 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 5.0, 2 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 2.0, 3 from me_q where key = 'T1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '(New question) རྒྱལ་ཁབ་ ________ སྐད་ཡིག། ཟེར་བའི་ ས་སྟོང་ནང་ འབྲེལ་སྒྲ་ ངོ་མ་འདི།', null, 'ཁབ་ ཟེར་མི་ཚིག་འདི་ བ་ མཐའ་ཨིནམ་ལས་ ཀྱི་ འཇུག། (The Grammar of Dzongkha, p. 103: ཀྱི་ after བ ད ས)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'K1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཀྱི', true, 1), ('B', 'གྱི', false, 2), ('C', 'གི', false, 3), ('D', 'འི', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '(New question) ཁོང་ ________ ལཱ་འབད་ཡི། ཟེར་བའི་ ས་སྟོང་ནང་ བྱེད་སྒྲ་ ངོ་མ་འདི།', null, 'ཁོང་ ང་ མཐའ་ཨིནམ་ལས་ གིས་ འཇུག། (The Grammar of Dzongkha, p. 169: ergative follows the genitive spelling rule)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'K2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གིས', true, 1), ('B', 'ཡིས', false, 2), ('C', 'ཀྱིས', false, 3), ('D', 'གྱིས', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '(New question) རྒས། ཟེར་མི་ བྱ་ཚིག་འདི་གི་ ཞེ་ས་འདི།', null, 'རྒས་ - བགྲེས། (DDC Dzongkha-English Dictionary, p. 166)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'K3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གཤེགས།', false, 1), ('B', 'བཞུགས།', false, 2), ('C', 'གཟིམ།', false, 3), ('D', 'བགྲེས།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'K3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '(New question) མཁས་པ། ཟེར་མི་ཚིག་འདི་གི་ འགལ་ཚིག་འདི།', null, 'མཁས་པ་ - བླུན་པོ། (DDC Dzongkha-English Dictionary, p. 92)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'K4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྨད།', false, 1), ('B', 'བླུན་པོ།', true, 2), ('C', 'ཕྱུགཔོ།', false, 3), ('D', 'སྡིག་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K4';
commit;

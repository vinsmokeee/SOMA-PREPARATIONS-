-- ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2014, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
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
  values ('ME', 'essay', 'འོག་ལུ་བཀོད་དེ་ཡོད་པའི་ འབྲི་རྩོམ་གྱི་དོན་ཚན་གཉིས་ལས་ གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ཚིག་འབྲུ་ ༦༠༠ ལྷགཔ་ཅིག་ནང་བྲིས། (སྐུགས་ ༣༠)
(བརྗོད་དོན་ལུ་སྐུགས་ ༡༥། ཚིག་སྦྱོར་ལུ་སྐུགས་ ༡༠། འབྲི་བཀོད་ལུ་སྐུགས་ ༥།)

རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས་ཀྱི་ ལྟ་བ་དང་མཐུན་པའི་ སློབ་སྟོན་གྱི་ ལཱ་འགན།', 'ལན་གྱི་དཔེ་ (outline)
མགོ་བཙུགས། རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས་ཟེར་མི་ མི་སེར་ཚུ་གི་ ཕྱི་ནང་གཉིས་ཀྱི་ གོང་འཕེལ་ ཆ་སྙོམས་ཐོག་ལས་ དགའ་སྐྱིད་ འབྱུང་ཐབས་ཀྱི་ ལྟ་བ་ཨིན། ཤེས་རིག་འདི་ ལྟ་བ་དེ་ ལག་ལེན་འཐབ་ནིའི་ ལམ་གཙོ་བོ་ཨིནམ་ལས་ སློབ་དཔོན་ཚུ་ལུ་ ལཱ་འགན་ སྦོམ་ཕོགཔ་ཨིན།
ལཱ་འགན། ༡. སློབ་ཕྲུག་ཚུ་ལུ་ ཤེས་ཡོན་ རྐྱངམ་ཅིག་ མེན་པར་ གཞི་རྩའི་ ཀུན་སྤྱོད་ (ཐ་དམ་ཚིག་ ལས་རྒྱུ་འབྲས་ བྱམས་བརྩེ) སྟོན་དགོ། ༢. ཁོར་ཡུག་ སྲུང་སྐྱོབ་ཀྱི་ ལས་རིམ་ (ཤིང་འཛུགས་ གཙང་སྦྲ) ནང་ སློབ་ཕྲུག་ བཅའ་མར་ གཏོགས་བཅུག་དགོ། ༣. རང་གི་ ལམ་སྲོལ་ སྐད་ཡིག་ ཆོས་ལུགས་ཚུ་ གཅེས་འཛིན་ འབད་ཤེས་པའི་ སློབ་སྟོན་ འབད་དགོ། ༤. སེམས་ཀྱི་ བདེ་ཐང་ ཡིད་ལུ་བཀོད་ཐབས་ (mindfulness) ཀྱི་ ལག་ལེན་ འབད་དགོ།
ཐབས་ལམ། སློབ་ཁང་ནང་ སློབ་ཚན་ ག་ར་ལུ་ དགའ་སྐྱིད་དཔལ་འཛོམས་ཀྱི་ གནས་གོང་ ཚུད་བཅུག་ སློབ་དཔོན་ རང་ར་གིས་ དཔེ་སྟོན་ འབད་དགོ།
མཇུག་བསྡུ། སློབ་དཔོན་ཚུ་གིས་ དགའ་སྐྱིད་དཔལ་འཛོམས་ཀྱི་ ལྟ་བ་དང་མཐུན་པའི་ མི་རབས་ བཟོ་བ་ཅིན་ རྒྱལ་ཁབ་ ཡུན་བརྟན་ འོང་།', null, '[{"point": "མགོ་བཙུགས། རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས་ཀྱི་ དོན་དག་ (ཀ་ཆེན་ ༤ / ཕྱོགས་ ༩) དང་ སློབ་སྟོན་གྱི་ འབྲེལ་བ།", "marks": 4}, {"point": "ལཱ་འགན་ ༣ ལས་ལྷག་ (དཔེ། གཞི་རྩའི་ཀུན་སྤྱོད་ སྤེལ་ནི། ཁོར་ཡུག་ སྲུང་སྐྱོབ། ལམ་སྲོལ་དང་ སྐད་ཡིག། སེམས་ཀྱི་ བདེ་ཐང་ དང་ ཡིད་ལུ་ བཀོད་ཐབས། ཡོངས་འབྲེལ་ སློབ་སྟོན) ལུང་དང་ དཔེ།", "marks": 12}, {"point": "ལག་ལེན་གྱི་ ཐབས་ལམ་ (སློབ་ཁང་ནང་ ལག་ལེན། སློབ་དཔོན་གྱི་ དཔེ་སྟོན)", "marks": 8}, {"point": "མཇུག་བསྡུ།", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'E1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'E1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 15.0, 1 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 10.5, 2 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 4.5, 3 from me_q where key = 'E1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'འོག་ལུ་བཀོད་དེ་ཡོད་པའི་ འབྲི་རྩོམ་གྱི་དོན་ཚན་གཉིས་ལས་ གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ཚིག་འབྲུ་ ༦༠༠ ལྷགཔ་ཅིག་ནང་བྲིས། (སྐུགས་ ༣༠)
(བརྗོད་དོན་ལུ་སྐུགས་ ༡༥། ཚིག་སྦྱོར་ལུ་སྐུགས་ ༡༠། འབྲི་བཀོད་ལུ་སྐུགས་ ༥།)

འབྲི་ལྷག་གཉིསཔོ་འདི་ ཡོན་ཏན་ག་ར་གི་ གཞི་རྟེན་ཨིན།', 'ལན་གྱི་དཔེ་ (outline)
མགོ་བཙུགས། ཡི་གུ་ འབྲི་ཤེས་ ལྷག་ཤེས་ མེད་པ་ཅིན་ ཡོན་ཏན་ གཞན་ ག་ཅི་ཡང་ སྦྱང་མི་ཚུགས། དེ་འབདཝ་ལས་ འབྲི་ལྷག་འདི་ ཡོན་ཏན་ ག་ར་གི་ གཞི་རྟེན་ཨིན།
རྒྱབ་ཁུངས། ༡. སློབ་ཚན་ ག་ར་ དཔེ་དེབ་དང་ ཡིག་ཆ་ལས་ སྦྱངམ་ཨིན། ༢. ཆོས་ ལོ་རྒྱུས་ ཁྲིམས་ཚུ་ ཡི་གུ་ནང་ བཞག་སྟེ་ མི་རབས་ ཤུལ་མ་ལུ་ སྤྲོདཔ་ཨིན། ༣. ལཱ་གཡོག་ནང་ ཡིག་ཆ་ བཟོ་ནི་ སྙན་ཞུ་ འབྲི་ནི་ ཚུ་ལུ་ དགོཔ་ཨིན། ༤. ཡིག་མ་འབྱང་ མི་ཚུ་ ཁྲིམས་ དང་ འཐོབ་དབང་ ཤེས་ནི་ལུ་ དཀའ་ངལ་ འཐོན། དཔེ་གཏམ་ལས་ ཡི་གུ་མ་ཤེས་པའི་མི་ མིག་ཡོད་ལོང་བ་ ཟེར་ཨིན།
ཐབས་ལམ། ཆུང་ཀུ་ལས་ར་ ལྷག་ནིའི་ གོམས་གཤིས་ བཟོ་ དཔེ་མཛོད་ལག་ལེན་ ཉིནམ་རེ་ ཉིན་ཐོ་ འབྲི་ནི།
མཇུག་བསྡུ། འབྲི་ལྷག་ ལེགས་ཤོམ་ ཤེས་པ་ཅིན་ ཡོན་ཏན་ ག་ར་གི་ སྒོ་ ཕྱེཝ་ཨིན།', null, '[{"point": "མགོ་བཙུགས། འབྲི་ལྷག་གི་ དོན་དག་དང་ རང་གི་ བསམ་འཆར།", "marks": 4}, {"point": "རྒྱབ་ཁུངས་ ༣ ལས་ལྷག་ (དཔེ། ཤེས་ཡོན་ ག་ར་ དཔེ་དེབ་ལས་ ཐོབ། བརྡ་དོན་ བརྗེ་སོར། ཆོས་དང་ ལོ་རྒྱུས་ ཤེས་ནི། ལཱ་གཡོག་ དང་ འཚོ་བ) ལུང་དང་ དཔེ།", "marks": 12}, {"point": "འབྲི་ལྷག་ ཡར་དྲག་གཏང་ཐབས་ (ལྷག་ནིའི་ གོམས་གཤིས། ཉིནམ་རེ་ འབྲི་ནི)", "marks": 8}, {"point": "མཇུག་བསྡུ།", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'E2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'E2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 15.0, 1 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 10.5, 2 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 4.5, 3 from me_q where key = 'E2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ཚུ་གི་ ལན་བྲིས། (སྐུགས་ ༢x༥=༡༠)

a) (New question) སྔོན་འཇུག་ ག་ ད་ བ་ མ་ འ་ ལྔ་ལས་ གང་རུང་ གཉིས་ཞུགས་པའི་ ཚིག་རེ་རེ་ དཔེར་བཀོད་དེ་ སྔོན་འཇུག་ ངོས་འཛིན་འབད། (2 marks)', 'a) གཞི་ - སྔོན་འཇུག་ ག། དམག་ - སྔོན་འཇུག་ ད། བཀྲ་ཤིས་ - སྔོན་འཇུག་ བ། མགོ་ - སྔོན་འཇུག་ མ། འབྲུག་ - སྔོན་འཇུག་ འ། (གང་རུང་ ༢)', null, '[{"point": "སྔོན་འཇུག་ཅན་གྱི་ ཚིག་ ༢ (དཔེ། གཞི་ - ག། དམག་ - ད། བཀྲ་ཤིས་ - བ། མགོ་ - མ། འབྲུག་ - འ) ཚིག་ (༡) སྔོན་འཇུག་ ངོས་འཛིན་ (༡)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Parts a), c), d) and e) are new (the real parts were left out because the expected answers could not be confirmed). Grammar answers are Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2014-l1', 1, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'L1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 1.0, 1 from me_q where key = 'L1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ཚུ་གི་ ལན་བྲིས། (སྐུགས་ ༢x༥=༡༠)

b) ཚིག་རྐང་པ་ཁ་སྐོང་དགོཔ། ཟེར་མི་དེ་ ག་ཅི་བཟུམ་ཅིག་ལུ་གོཝ་ཨིན་ན? (2 marks)', 'b) ཚིགས་བཅད་ཀྱི་ ཚིག་རྐང་ རེ་རེ་ནང་ ཚིག་འབྲུ་གི་ གྱངས་ཁ་ (དཔེ། ༧ ཡང་ན་ ༩) འདྲ་མཉམ་ ཚང་དགོཔ་ལས་ ཚིག་འབྲུ་ ཉུང་བ་ཅིན་ འབྲེལ་སྒྲ་ ཡི་ བྱེད་སྒྲ་ ཡིས་ བཟུམ་གྱི་ ཚིག་ ཁ་སྐོང་ བཙུགས་ཏེ་ ཚིག་རྐང་ ཆ་ཚང་ བཟོ་ནི་ལུ་ གོཝ་ཨིན། དཔེ། ལྷའི་གོས་ -> ལྷ་ཡི་གོས།', null, '[{"point": "ཚིགས་བཅད་ཀྱི་ ཚིག་རྐང་ རེ་རེ་ལུ་ ཚིག་འབྲུ་ ཚད་ཡོད་ (དཔེ། ༧ / ༩) ཚང་ནི་ལུ་ ཚིག་འབྲུ་ ཁ་སྐོང་ (ཡི་ ཡིས་ སོགས) བཙུགས་ནི།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Parts a), c), d) and e) are new (the real parts were left out because the expected answers could not be confirmed). Grammar answers are Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2014-l1', 2, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'L1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 1.0, 1 from me_q where key = 'L1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ཚུ་གི་ ལན་བྲིས། (སྐུགས་ ༢x༥=༡༠)

c) (New question) ཞེ་ས་བྲིས། མགུ་ཏོ། ཉལ་ཁང་། (2 marks)', 'c) མགུ་ཏོ་ - དབུ། (DDC Dzongkha-English Dictionary, p. 147) ཉལ་ཁང་ - གཟིམ་ཁང་། (p. 287)', null, '[{"point": "མགུ་ཏོ་ - དབུ། ཉལ་ཁང་ - གཟིམ་ཁང་།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Parts a), c), d) and e) are new (the real parts were left out because the expected answers could not be confirmed). Grammar answers are Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2014-l1', 3, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'L1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 1.0, 1 from me_q where key = 'L1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ཚུ་གི་ ལན་བྲིས། (སྐུགས་ ༢x༥=༡༠)

d) (New question) རྫོང་ཁའི་ནང་ སྐད་གདངས་ མཐོ་དམའ་གི་ ཁྱད་པར་ཁོ་ར་ལས་ གོ་དོན་སོ་སོ་ འགྱོ་མི་ ཚིག་ཟུང་ གཉིས་ དཔེར་བཀོད། (2 marks)', 'd) ལྔ་ (’nga, five, སྐད་གདངས་མཐོ) - ང་ (nga, I, སྐད་གདངས་དམའ)། གློ་ (’lo, cough) - ལོ་ (lo, year)། (The Grammar of Dzongkha, p. 27)', null, '[{"point": "ལྔ་ (’nga ལྔ) - ང་ (nga ང་)། གློ་ (’lo ཁ་ཟུག) - ལོ་ (lo ལོ) ཡང་ན་ ཟུང་ ངེས་བདེན་གཞན།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Parts a), c), d) and e) are new (the real parts were left out because the expected answers could not be confirmed). Grammar answers are Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2014-l1', 4, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L1d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'L1d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 1.0, 1 from me_q where key = 'L1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ཚུ་གི་ ལན་བྲིས། (སྐུགས་ ༢x༥=༡༠)

e) (New question) ཆ་ཁྱབ། ཟེར་མི་འདི་ ག་ཅི་གི་དོན་ལུ་ ལག་ལེན་འཐབ་ཨིན་ན་ དཔེ་གཉིས་དང་བཅས་བྲིས། (2 marks)', 'e) ཆ་ཁྱབ་ ཟེར་མི་འདི་ ག་ར་ (all, collective) གི་ དོན་ལུ་ མང་ཚིག་གི་ བདག་ཚིག་ ཡང་ན་ མི་ སྟོན་པའི་ མིང་ཚིག་ལུ་ སྦྱོརཝ་ཨིན། དཔེ། ཁྱེད་ཆ་ཁྱབ་ (you all)། ཨམ་ཚུ་ཆ་ཁྱབ་ (all the women)། (The Grammar of Dzongkha, p. 99)', null, '[{"point": "ཆ་ཁྱབ་ - ག་ར་ (collective) - མང་ཚིག་གི་ བདག་ཚིག་དང་ མི་གི་ མིང་ལུ་ སྦྱོར། དཔེ། ཁྱེད་ཆ་ཁྱབ། ཨམ་ཚུ་ཆ་ཁྱབ།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Parts a), c), d) and e) are new (the real parts were left out because the expected answers could not be confirmed). Grammar answers are Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2014-l1', 5, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L1e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'L1e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 1.0, 1 from me_q where key = 'L1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཆུ་ལེན་པར་སོང་། ཟེར་མི་འདི་', null, 'ཆུ་ ལེན་ནིའི་ དོན་ལུ་ སོང་ཟེར་ བྱ་བའི་ དམིགས་ཡུལ་ སྟོནམ་ལས་ ལ་དོན་ ར་ དགོས་ཆེད་ (རྣམ་དབྱེ་བཞི་པ) གི་ དཔེ་ཨིན།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'K2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'K2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'དེ་ཉིད་ཀྱི་དཔེར་བརྗོད་ཨིན།', false, 1), ('B', 'ལས་སུ་བྱ་བའི་དཔེར་བརྗོད་ཨིན།', false, 2), ('C', 'དགོས་ཆེད་ཀྱི་དཔེར་བརྗོད་ཨིན།', true, 3), ('D', 'ཚེ་སྐབས་ཀྱི་དཔེར་བརྗོད་ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་གི་དཔེར་བརྗོད་ཀྱི་དྲི་བ་༥ ག་རའི་ལན་བྲིས། (སྐུགས་ ༥x༡=༥)

a) (New question) འགལ་ཚིག་བྲིས། སྡུག་བསྔལ། སྦོམ། (1 mark)', 'a) སྡུག་བསྔལ་ - བདེ་བ། (DDC p. 465, 439) སྦོམ་ - ཕྲ་ / ཆུང་། (p. 653)', null, '[{"point": "སྡུག་བསྔལ་ - བདེ་བ། སྦོམ་ - ཕྲ་/ ཆུང་།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-in-use'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Parts a), b), d) and e) are new: the real parts 1, 2, 4 and 5 were left out because the expected answers could not be confirmed. Part c) is Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2014-l2', 1, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'L2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 0.5, 1 from me_q where key = 'L2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་གི་དཔེར་བརྗོད་ཀྱི་དྲི་བ་༥ ག་རའི་ལན་བྲིས། (སྐུགས་ ༥x༡=༥)

b) (New question) ཐོབ། ཟ། ཟེར་བའི་ བྱ་ཚིག་གཉིས་ལུ་ མཐོང་ཚུལ་འདས་པའི་ཕྲད་ (ཡི་ ཡང་ན་ ཅི) བཙུགས་ཏེ་ རྗོད་ཚིག་རེ་བྲིས། (1 mark)', 'b) ང་ དཀའ་ངལ་ ལེ་ཤ་ ཐོབ་ཅི། (ཐོབ་ - p ཟེར་ མཐའ་ཨིནམ་ལས་ ཅི) ང་གིས་ ཁ་ལག་ ཟ་ཡི། (ཟ་ - དབྱངས་མཐའ་ཨིནམ་ལས་ ཡི) (The Grammar of Dzongkha, p. 243)', null, '[{"point": "ཐོབ་ཅི་ (མཐའ་ p) ཟ་ཡི་ (དབྱངས་མཐའ) རྗོད་ཚིག་ ༢", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-in-use'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Parts a), b), d) and e) are new: the real parts 1, 2, 4 and 5 were left out because the expected answers could not be confirmed. Part c) is Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2014-l2', 2, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'L2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 0.5, 1 from me_q where key = 'L2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་གི་དཔེར་བརྗོད་ཀྱི་དྲི་བ་༥ ག་རའི་ལན་བྲིས། (སྐུགས་ ༥x༡=༥)

c) མིང་གཞི་ལུ་ སྔོན་འཇུག་ཞུགསཔ་ད་ མིང་གཞིའི་རྗོད་སྒྲ་འགྱུར་འགྱོ་བའི་ དཔེ་༢་བྲིས། (1 mark)', 'c) ཡ་ (ya, སྐད་གདངས་དམའ) ལུ་ སྔོན་འཇུག་ ད་ བ་ ཞུགས་ཏེ་ དབྱར་ (''ya, སྐད་གདངས་མཐོ) ཟེར་ ལྷགཔ་ཨིན། ན་ (na) ལུ་ སྔོན་འཇུག་ ག་ ཞུགས་ཏེ་ གནང་ (''nang, སྐད་གདངས་མཐོ) ཟེར་ ལྷགཔ་ཨིན། (The Grammar of Dzongkha, p. 28 table, p. 57 གནང; Claude''s answer: check)', null, '[{"point": "དཔེ་ ༢ (ཡ་ -> དབྱ་ དབྱར། ན་ -> གན་ གནང་། སྐད་གདངས་ མཐོ་རུ་ འགྱུར) (Claude: check)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-in-use'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Parts a), b), d) and e) are new: the real parts 1, 2, 4 and 5 were left out because the expected answers could not be confirmed. Part c) is Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2014-l2', 3, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L2c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'L2c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 0.5, 1 from me_q where key = 'L2c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L2c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་གི་དཔེར་བརྗོད་ཀྱི་དྲི་བ་༥ ག་རའི་ལན་བྲིས། (སྐུགས་ ༥x༡=༥)

d) (New question) བཟའ་ཟླ། ཟེར་མི་ཚིག་གི་ ཞེ་ས་ ལག་ལེན་འཐབ་སྟེ་ རྗོད་ཚིག་གཅིག་བྲིས། (1 mark)', 'd) དཔོན་གྱི་ སྐུ་ཟླ་ ཡང་ དགའ་སྟོན་ལུ་ ཕེབས་ཡི། (བཟའ་ཟླ་ - སྐུ་ཟླ། DDC p. 853)', null, '[{"point": "སྐུ་ཟླ་ ལག་ལེན་ (དཔེ། དཔོན་གྱི་ སྐུ་ཟླ་ ཕེབས་ཡི)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-in-use'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Parts a), b), d) and e) are new: the real parts 1, 2, 4 and 5 were left out because the expected answers could not be confirmed. Part c) is Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2014-l2', 4, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L2d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'L2d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 0.5, 1 from me_q where key = 'L2d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L2d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་གི་དཔེར་བརྗོད་ཀྱི་དྲི་བ་༥ ག་རའི་ལན་བྲིས། (སྐུགས་ ༥x༡=༥)

e) (New question) བྱེད་སྒྲ་ ཀྱིས་ ཟེར་མི་འདི་ རྗེས་འཇུག་ ག་ཅི་གི་མཐའ་ལུ་ འཇུག་ནི་ཨིན་ན་ དཔེ་གཅིག་དང་བཅས་བྲིས། (1 mark)', 'e) ཀྱིས་ - རྗེས་འཇུག་ ད་ བ་ ས་ གི་མཐའ་ལུ་ འཇུགཔ་ཨིན། དཔེ། བཀྲ་ཤིས་ཀྱིས་ ཡི་གུ་ བྲི་ཡི། (The Grammar of Dzongkha, p. 169)', null, '[{"point": "ད་ བ་ ས་ གི་མཐའ་ལུ། དཔེ་ ༡ (བཀྲ་ཤིས་ཀྱིས།)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-in-use'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Parts a), b), d) and e) are new: the real parts 1, 2, 4 and 5 were left out because the expected answers could not be confirmed. Part c) is Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2014-l2', 5, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L2e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'L2e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 0.5, 1 from me_q where key = 'L2e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L2e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'འོག་གི་ཡིག་རྒྱུགས་འདི་ལྷག་སྟེ་ དྲི་བ་ ཀ་ཁ་ག་ང་ བཞི་བཀོད་ཡོད་མི་ཚུ་གི་ལན་བྲིས།

ཨམ་སྲུ་ཚུ་ལུ་རྩུབ་སྤྱོད། (སྤྱི་ཚེས་༢༦/༡༡/༢༠༡༤ གི་ ཀུན་གསལ་གསར་ཤོག་ལས།)

༉ ཁ་ཙ་ ཐིམ་ཕུག་དགེ་བསྙེན་ཁ་ལུ་ འཛམ་གླིང་ཨམ་སྲུ་ལུ་ རྩུབ་སྤྱོད་རྩ་མེདཔ་གཏང་ནིའི་ཉིནམ་ བརྩི་སྲུང་འབདཝ་བཞིན་དུ་ འབྲུག་ལུ་ཡང་ འདི་བཟུམ་མའི་ དཀའ་ངལ་ཡོད་པའི་ གསལ་སྟོན་འབད་ནུག། སྤྱིར་འཛམ་གླིང་ནང་ ཨམ་སྲུ་ཚུ་ལུ་ སྡུག་སྦྱོང་དང་ རྩུབ་སྤྱོད་འབད་མི་ མང་ཤོས་ར་ རྨགཔ་ཚུ་ཨིན་པའི་ ངོས་འཛིན་འབད་ཡོདཔ་ད་ འབྲུག་ལུ་ཡང་ རྒྱུ་རྐྱེན་ཅིག་ ཨམ་སྲུ་ལུ་ འཐོན་ཁུངས་མེད་པར་ རྨགཔ་གི་ དངུལ་ཕོགས་ལུ་བརྟེན་ སྡོད་ནི་དེ་གིས་ཨིན་པའི་ ངོས་འཛིན་བྱུང་ནུག།

ཨིན་རུང་ འབྲུག་གི་གནས་སྟངས་ནང་ རྩུབ་སྤྱོད་ཀྱི་ དཀའ་ངལ་གཙོ་བོ་ར་ བཟའ་གྲོགས་གཉིས་ཆ་ར་ ཆང་འཐུང་མི་ལུ་བརྟེན་ བྱུང་དོ་ཡོདཔ་ད་ རྒྱལ་ཡོངས་ཨམ་སྲུ་དང་ ཨ་ལུ་ལྷན་ཚོགས་ཀྱིས་ སྤྱི་ལོ་༢༠༡༢ ལུ་ བརྟག་ཞིབ་ཅིག་འབད་མིའི་ནང་ འབྲུག་གི་མི་འབོར་ལས་ ཨམ་སྲུ་བརྒྱ་ཆ་༡༢ལུ་ རྩུབ་སྤྱོད་འབད་བའི་ ངོས་འཛིན་བྱུང་ནུག། འབྲི་ལྷག་གི་ ཤེས་ཡོན་མེད་མི་དང་ འབབ་ཁུངས་ག་ནི་ཡང་མེད་པར་ རྨགཔ་གི་དངུལ་ཕོགས་ལུ་བརྟེན་སྡོད་མི་ ཨམ་སྲུ་ཚུ་ལུ་ རང་སོའི་རྨགཔ་ཚུ་གིས་ གོ་སྐབས་ལེན་ཐོག་ལས་ རྩུབ་སྤྱོད་མངམ་འབད་དོ་ཡོདཔ་ད་ རྩོད་དོན་མང་ཤོས་ར་ རྨགཔ་ཆང་འགྲངས་ཏེ་ བརྡུང་རྫོབ་འབད་མི་ལུ་བརྟེན་ བྱུངམ་ཨིན་མས།

དེ་མ་ཚད་ བཟའ་གྲོགས་གཉིས་ཆ་ར་ ཤོ་ཏ་ཟེ་རྐྱབ་མི་ཨིན་པ་ཅིན་ རྨགཔ་དང་གནས་ཚང་གི་བར་ན་ གོ་བ་བརྡ་ལོག་བྱུང་པའི་ ཤུལ་ལུ་ ཁྱིམ་ནང་གི་ རྩུབ་སྤྱོད་ཚུ་ བྱུང་དོ་ཡོདཔ་ལས་ མཐའན་མཇུག་ལུ་ རང་གི་ཨ་ལུ་ཚུ་ལུ་ བྱེམ་ཕོག་དོ་ཡོདཔ་ཨིན་མས། དེ་ལས་ རྩོད་དོན་ལ་ལུ་ཅིག་ནང་ བཟའ་ཟླ་གང་རུང་ བུམོ་དང་ ཨམ་སྲུ་ དེ་ལས་ ཕོ་སྐྱེས་གཞན་ཚུ་དང་ དགའ་མཐུན་ཡོད་པའི་ དོགས་པ་ལུ་བརྟེན་ གཅིག་གིས་གཅིག་ལུ་ མིག་སེར་བལྟ་མི་ལུ་བརྟེན་ རྩུབ་སྤྱོད་ཀྱི་ དཀའ་ངལ་ཚུ་ བྱུངམ་ཨིན་མས།

ཨམ་སྲུ་ཚུ་ལུ་ རྩུབ་སྤྱོད་འབད་ནི་དེ་ ད་རེས་ནངས་པ་ འཛམ་གླིང་གི་ གྲོས་སྟངས་ཅིག་ལུ་ གྱུར་ཡོདཔ་ལས་ འཛམ་གླིང་མི་སྡེ་གིས་ ལོ་བསྟར་བཞིན་དུ་ ཨམ་སྲུ་ལུ་ རྩུབ་སྤྱོད་རྩ་མེད་གཏང་ནིའི་ཉིནམ་ བརྩི་སྲུང་འབད་མི་དེ་གིས་ རྩུབ་སྤྱོད་མེདཔ་བཟོ་ཚུགས་ནི་ཨིན་ན? འབྲུག་ལུ་འབད་བ་ཅིན་ ཆང་འཐུང་མིའི་གནས་ཚད་ མཐོ་དྲགས་འབད་ཡོདཔ་ལས་ ཁྱིམ་ནང་གི་ རྩུབ་སྤྱོད་ཚུ་ འཕྲོ་མཐུད་དེ་ར་ འབྱུང་ཉེན་ཡོདཔ་ཨིན།

མ་གཞི་ ང་བཅས་ག་ར་ ལགཔ་གཅིག་ཁར་མཐུད་དེ་ ཨམ་སྲུ་ལུ་ རྩུབ་སྤྱོད་འབད་ནི་ཚུ་ བཀག་ཚུགས་ནི་ཨིན་རུང་ ང་བཅས་ཀྱིས་ དང་ཕུའི་མནོ་ལུགས་ཚུ་ཡང་ སྒྱུར་བཅོས་འབད་ནི་དེ་གལ་ཆེ། ག་འཆརཔ་ཟེར་བ་ཅིན་ ཕོ་སྐྱེས་དང་ ཨམ་སྲུའི་བར་ན་ གནད་དོན་ག་ཅིའི་ཐད་ལས་འབད་རུང་ ཁྱད་པར་ཡོདཔ་འབད་ བརྩི་ནི་དེ་གིས་ཨིན།

ཨམ་སྲུ་དང་ ཕོ་སྐྱེས་ ཨ་ལུ་ ཆ་མཉམ་ལུ་ འགྲོ་བ་མིའི་འཐོབ་དབང་ཡོདཔ་ལས་ བཟའ་ཟླ་གང་རུང་གི་ ཁ་ཐུག་ལས་ བརྡུང་རྫོབ་དང་ རྩུབ་སྤྱོད་འབད་བ་ཅིན་ ཁྲིམས་འགལ་ཨིནམ་ལས་ ཉེས་ཁྲིམས་ཕོག་ནི་ཨིན་རུང་ ཉམས་རྒུད་པ་ཚུ་གིས་ འདི་གི་སྐོར་ལས་ འབྲེལ་ཡོད་དབང་འཛིན་ཚུ་ལུ་ སྙན་ཞུ་མ་འབད་བར་ བཞག་ནི་དེ་གིས་ དཀའ་ངལ་ཧེང་སྐལ་བྱུངམ་ཨིན་མས།

ཨམ་སྲུ་ཚུ་ལུ་ རྩུབ་སྤྱོད་ཀྱི་ དཀའ་ངལ་བྱུང་མི་དེ་ བཀག་ཐབས་འབད་དགོ་པ་ཅིན་ ཨམ་སྲུ་ཁོང་ར་གིས་ར་ རྨགཔ་ལུ་ འདྲོག་འཇིགས་དང་ འཚེར་སྣང་མེད་པར་ གདོང་ཁར་ཐོན་ཏེ་ ཁྲིམས་མཐུན་དབང་འཛིན་ལུ་ སྙན་ཞུ་འབད་ཐོག་ལས་ ཁྲིམས་དང་འཁྲིལ་ ངོས་ལེན་འབད་དགོ། འདི་དང་གཅིག་ཁར་ ང་བཅས་ག་ར་ ལགཔ་གཅིག་ཁར་མཐུད་དེ་ རྩུབ་སྤྱོད་འབད་མི་ཚུ་ལུ་ གདོང་ལེན་འབད་བ་ཅིན་ རྩུབ་སྤྱོད་རྩ་མེད་གཏང་ནི་གི་ འོས་འབབ་མེད་རུང་ འབྱུང་རྐྱེན་ཚུ་ མར་ཕབ་འབད་ཚུགས་ཟེར་ ཞུ་ནི་ཨིན།

(ཀ) འོག་གི་དྲི་བ་རེ་རེ་ལུ་ ལན་ ཀ་ཁ་ག་ང་ ཟེར་ བཞི་རེ་ བཀོད་ཡོད་ས་ལས་ ལན་ངོ་མ་ག་ཨིན་མི་འདི་ གདམ་ཁ་རྐྱབ་སྟེ་ ལན་ཤོག་ནང་བྲིས། (སྐུགས་ ༥x༡=༥)
༡) འཛམ་གླིང་ཨམ་སྲུ་ལུ་ རྩུབ་སྤྱོད་རྩ་མེདཔ་གཏང་ནིའི་ཉིནམ་འདི་ ནམ་རྩིས་སྲུང་ཞུ་ནུག་གོ? ཀ སྤྱི་ཚེས་༢༦/༡༡/༢༠༡༤ལུ་ རྩིས་སྲུང་ཞུ་ནུག། ཁ སྤྱི་ཚེས་༢༧/༡༡/༢༠༡༤ལུ་ རྩིས་སྲུང་ཞུ་ནུག། ག སྤྱི་ཚེས་༢༦/༡༢/༢༠༡༤ལུ་ རྩིས་སྲུང་ཞུ་ནུག། ང སྤྱི་ཚེས་༢༥/༡༡/༢༠༡༤ལུ་ རྩིས་སྲུང་ཞུ་ནུག།
༢) ཨམ་སྲུ་ལུ་ མ་བཏུབ་པའི་ རྩུབ་སྤྱོད་བྱུང་མི་འདི་ གནད་དོན་ཁྱབ་ཆེ་ཤོས་ར་ ཀ ཤོ་ཏ་ཟེ་ལུ་བརྟེན་ཏེ་ འབྱུངམ་ཨིན་མས། ཁ དགའ་མཐུན་གྱི་དོགས་པ་ལུ་བརྟེན་ཏེ་ འབྱུངམ་ཨིན་མས། ག ཆང་ལུ་བརྟེན་ཏེ་འབྱུངམ་ཨིན་མས། ང ཨམ་སྲུ་གི་ འོང་འབབ་ཆུང་ནི་དེ་གིས་ འབྱུངམ་ཨིན་མས།
༣) ཕོ་མོ་གཉིས་ སྐྱེས་རབས་འདྲ་མཉམ་མེནམ་འབད་ བཤད་མི་འདི་ མ་བདེནམ་འབད་ ཀ དོན་མཚམས་ ༥ པའི་ནང་འཐོནམ་ཨིན་མས། ཁ དོན་མཚམས་ ༡ པའི་ནང་འཐོནམ་ཨིན་མས། ག དོན་མཚམས་ ༢ པའི་ནང་འཐོནམ་ཨིན་མས། ང དོན་མཚམས་ ༧ པའི་ནང་འཐོནམ་ཨིན་མས།
༤) བཟའ་ཟླ་ཟེར་མི་འདི་ ཀ གཟའ་ཟླཝ་ལུ་གོཝ་ཨིན། ཁ སྤུན་ཆ་ལུ་གོཝ་ཨིན། ག ཕོ་མོ་བཟའ་ཚང་བསྡོམས་ཏེ་སྡོད་མི་ལུ་གོཝ་ཨིན། ང ཕོ་སྐྱེས་དང་ཨམ་སྲུ་སྤྱིར་བཏང་ལུ་གོཝ་ཨིན།
༥) ཡིག་རྒྱུགས་ནང་ ཨམ་སྲུ་ལུ་ རྩུབ་སྤྱོད་བྱུང་པའི་ རྒྱུ་རྐྱེན་མེན་མི་འདི་ ཀ ཤོ་ཏ་ཟེ་རྩེ་མི་འདི་ཨིན། ཁ དགའ་མཐུན་གྱི་དོགས་པ་ཆགས་མི་དེ་ཨིན། ག ཆང་འཐུང་མི་འདི་ཨིན། ང ཨམ་སྲུ་ཁ་རྩུབ་དྲགས་འབད་མི་འདི་ཨིན། (སྐུགས་ 5)', '༡) ང (གསར་ཤོག་ ༢༦/༡༡ ལུ་ ཐོན་ཏེ་ ཁ་ཙ་ ཟེར་ཡོདཔ་ལས་ ༢༥/༡༡/༢༠༡༤ - ཡུ་ཨེན་གྱི་ ཉིནམ་ཡང་ ཟླ་ ༡༡ ཚེས་ ༢༥)  ༢) ག (དོན་མཚམས་ ༢ པ - ཆང)  ༣) ཀ (དོན་མཚམས་ ༥ པ - ཁྱད་པར་ཡོདཔ་འབད་ བརྩི་ནིའི་ མནོ་ལུགས་ སྒྱུར་བཅོས)  ༤) ག (DDC p. 853 partner, spouse)  ༥) ང', null, '[{"point": "༡) ང", "marks": 1}, {"point": "༢) ག", "marks": 1}, {"point": "༣) ཀ", "marks": 1}, {"point": "༤) ག", "marks": 1}, {"point": "༥) ང", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2014-cp', 1, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 2.0, 2 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 1.0, 3 from me_q where key = 'C1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཁ) ༡) ཡིག་རྒྱུགས་ནང་ ཨམ་སྲུ་ཚུ་ལུ་ རྩུབ་སྤྱོད་བྱུང་པའི་ རྒྱུ་རྐྱེན་ཚུ་ལས་ རྒྱུ་རྐྱེན་ ༤ ཐོ་བཀོད་འབད། (སྐུགས་ 4)', '༡. བཟའ་གྲོགས་ གཉིས་ཆ་ར་ ཆང་ འཐུང་མི། ༢. ཨམ་སྲུ་ཚུ་ འབབ་ཁུངས་ མེད་པར་ རྨགཔ་གི་ དངུལ་ཕོགས་ལུ་ བརྟེན་ སྡོད་མི། ༣. ཤོ་ཏ་ཟེ་ རྐྱབ་སྟེ་ བཟའ་ཚང་ནང་ གོ་བ་ བརྡ་ལོག་ བྱུང་མི། ༤. ཕོ་མོ་ གཞན་དང་ དགའ་མཐུན་ ཡོདཔ་ཨིན་ན་ཟེར་ དོགས་པ་ ཟ་སྟེ་ མིག་སེར་ བལྟ་མི།', null, '[{"point": "རྒྱུ་རྐྱེན་ ༤ (རེ་རེ་ལུ་ ༡) - ཆང་འཐུང་། ཨམ་སྲུ་ འབབ་ཁུངས་མེད་པར་ རྨགཔ་གི་ དངུལ་ཕོགས་ལུ་ བརྟེན། ཤོ་ཏ་ཟེ། དགའ་མཐུན་གྱི་ དོགས་པ་/ མིག་སེར། འབྲི་ལྷག་གི་ ཤེས་ཡོན་ མེདཔ།", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2014-cp', 2, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཁ) ༢) ཨམ་སྲུ་ཚུ་རྩུབ་སྤྱོད་མེད་པར་ ཞི་བདེའི་ངང་དུ་ གནས་དགོ་པ་ཅིན་ ཕོ་མོ་གཉིས་ཆ་རའི་ཁ་ཐུག་ལས་ ག་ཅི་ར་འབད་ དགོཔ་འདུག་གོ? (སྐུགས་ 4)', 'ཕོ་མོ་ གཉིས་ཆ་ར་གིས་ ཆ་མཉམ་གྱི་ འགྲོ་བ་མིའི་ འཐོབ་དབང་ ཡོདཔ་ ངོས་ལེན་ འབད་ཞིནམ་ལས་ ཕོ་སྐྱེས་དང་ ཨམ་སྲུ་ ཁྱད་པར་ ཡོདཔ་ སྦེ་ བརྩི་ནིའི་ དང་ཕུའི་ མནོ་ལུགས་ སྒྱུར་བཅོས་ འབད་དགོ། ཆང་འཐུང་ནི་དང་ ཤོ་ཏ་ཟེ་ རྐྱབ་ནི་ ཉུང་གཏང་ གཅིག་གིས་གཅིག་ལུ་ ཡིད་ཆེས་ བཞག་དགོ། རྩུབ་སྤྱོད་ བྱུང་པ་ཅིན་ ཨམ་སྲུ་ཚུ་གིས་ མ་འདྲོག་པར་ ཁྲིམས་མཐུན་ དབང་འཛིན་ལུ་ སྙན་ཞུ་ འབད་དགོ།', null, '[{"point": "ཕོ་མོ་ ཆ་མཉམ་ འཐོབ་དབང་ ཡོདཔ་ ངོས་ལེན་ (ཁྱད་པར་ཡོད་པའི་ མནོ་ལུགས་ སྒྱུར་བཅོས) ཆང་དང་ ཤོ་ཏ་ཟེ་ ཉུང་གཏང་།", "marks": 2}, {"point": "ཨམ་སྲུ་ཚུ་གིས་ མ་འདྲོག་པར་ ཁྲིམས་མཐུན་ དབང་འཛིན་ལུ་ སྙན་ཞུ། ག་ར་ ལགཔ་གཅིག་ཁར་ མཐུད་ཏེ་ གདོང་ལེན།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2014-cp', 3, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཁ) ༣) རྩུབ་སྤྱོད་འབད་མི་ཚུ་ལུ་ གདོང་ལེན་འབད། ཟེར་བའི་སྐབས་ ག་ཅི་བཟུམ་འབད་མི་ལུ་གོཝ་སྨོ? (སྐུགས་ 4)', 'གདོང་ལེན་ ཟེར་མི་འདི་ རྩུབ་སྤྱོད་ འབད་མི་ཚུ་ལུ་ འདྲོག་ ཡང་ན་ ངོ་ཚ་སྟེ་ བཟོད་བསྲན་ མ་འབད་བར་ ཁ་ཐུག་ ལངས་ཏེ་ ཁྲིམས་མཐུན་ དབང་འཛིན་ལུ་ སྙན་ཞུ་ འབད་ ཁྲིམས་དང་འཁྲིལ་ ཉེས་ཁྲིམས་ ཕོག་བཅུག་ནི་དང་ མི་སྡེ་ ག་ར་ གཅིག་ཁར་ བཀག་ཐབས་ འབད་ནི་ལུ་ གོཝ་ཨིན།', null, '[{"point": "རྩུབ་སྤྱོད་ འབད་མི་ལུ་ མ་འདྲོག་པར་ ཁ་ཐུག་ བཀག་ཐབས་ (བཟོད་བསྲན་ མ་འབད)", "marks": 2}, {"point": "སྙན་ཞུ་ ཁྲིམས་དང་འཁྲིལ་ ཉེས་ཁྲིམས་ (མི་སྡེ་ ག་ར་ མཉམ་འབྲེལ)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2014-cp', 4, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཁ) ༤) ཡིག་རྒྱུགས་ནང་ལུ་ དང་ཕུའི་མནོ་ལུགས་ཚུ་ཡང་ སྒྱུར་བཅོས་འབད་ནི་དེ་གལ་ཆེ། ཟེར་བྲི་དགོ་པའི་ རྒྱུ་མཚན་ ག་ཅི་ལས་བརྟེན་ཏེ་ཨིནམ་འབད་ཚོརཝ་མས་གོ? (སྐུགས་ 4)', 'དང་ཕུའི་ མནོ་ལུགས་ནང་ ཕོ་སྐྱེས་དང་ ཨམ་སྲུ་ ཁྱད་པར་ ཡོདཔ་ (ཕོ་ མཐོ་ མོ་ དམའ) སྦེ་ བརྩི་ཡོདཔ་ཨིན། དེ་གིས་ ཨམ་སྲུ་ལུ་ བརྩི་མཐོང་ མེད་པར་ རྩུབ་སྤྱོད་ཀྱི་ རྩ་བ་ བཟོཝ་ལས་ ཁྲིམས་ རྐྱངམ་ཅིག་གིས་ བཀག་མ་ཚུགས། མནོ་ལུགས་ སྒྱུར་བཅོས་ འབད་ ཕོ་མོ་ ཆ་མཉམ་ སྦེ་ བརྩི་བ་ཅིན་ར་ རྩུབ་སྤྱོད་ མར་ཕབ་ འགྱོ་ནི་ཨིན།', null, '[{"point": "དང་ཕུའི་ མནོ་ལུགས་ - ཕོ་སྐྱེས་དང་ ཨམ་སྲུ་ ཁྱད་པར་ཡོདཔ་ (ཕོ་ མཐོ་ མོ་ དམའ) སྦེ་ བརྩི་ནི།", "marks": 2}, {"point": "མནོ་ལུགས་ དེ་གིས་ ཨམ་སྲུ་ལུ་ བརྩི་མཐོང་ མེད་པར་ རྩུབ་སྤྱོད་ཀྱི་ རྩ་བ་ བཟོཝ་ལས་ ཁྲིམས་ རྐྱངམ་ཅིག་གིས་ མི་ལང་།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2014-cp', 5, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཁ) ༥) ཡིག་རྒྱུགས་ཀྱི་བརྗོད་དོན་ལུ་གཞི་བཞག་སྟེ་ ཚིག་འབྲུ་དགུ་མ་འབད་མི་ རྩོམ་ཚིགས་བཅད་༢ གསར་རྩོམ་འབད། (སྐུགས་ 4)', '།ཕོ་དང་མོ་གཉིས་འཐོབ་དབང་ཆ་མཉམ་ཨིན། །ཆང་དང་ཤོ་ཏ་ཟེ་ལུ་མ་བརྟེན་པར། །བཟའ་ཚང་ནང་ན་ཞི་བདེ་གཏན་ལུ་སྡོད།
།ཨམ་སྲུ་ལུ་རྩུབ་སྤྱོད་མ་འབད་ཤིག །ཁྲིམས་དང་འཁྲིལ་ཏེ་སྙན་ཞུ་འབད་དགོ་པས། །ང་བཅས་ག་ར་ལགཔ་གཅིག་ཁར་མཐུད།', null, '[{"point": "ཚིགས་བཅད་ ༢ (ཚིག་རྐང་རེ་ལུ་ ཚིག་འབྲུ་ ༩)", "marks": 2}, {"point": "ཡིག་རྒྱུགས་ཀྱི་ བརྗོད་དོན་ (ཨམ་སྲུ་ལུ་ རྩུབ་སྤྱོད་ བཀག་ཐབས) དང་ ཡིག་སྦྱོར།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2014-cp', 6, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ག) འོག་གི་ མིང་ཚིག་ཚུ་གི་རྣམ་གྲངས་ གོང་གི་ཡིག་རྒྱུགས་ནང་ལས་ འཚོལ་ཏེ་བྲིས། (སྐུགས་ ༡x༥=༥)
༡) རྒྱུན་མཐུད། ༢) བུད་མེད། ༣) དངངས་སྐྲག། ༤) སྐྱིད་སྡུག་ཕོག་མི། ༥) དེང་སང་། (སྐུགས་ 5)', '༡) འཕྲོ་མཐུད། (DDC p. 594) ༢) ཨམ་སྲུ། ༣) འདྲོག་འཇིགས། ༤) ཉམས་རྒུད་པ། (p. 284 victim) ༥) ད་རེས་ནངས་པ། (p. 386 nowadays)', null, '[{"point": "༡) འཕྲོ་མཐུད།", "marks": 1}, {"point": "༢) ཨམ་སྲུ།", "marks": 1}, {"point": "༣) འདྲོག་འཇིགས།", "marks": 1}, {"point": "༤) ཉམས་རྒུད་པ།", "marks": 1}, {"point": "༥) ད་རེས་ནངས་པ།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2014-cp', 7, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 2.0, 2 from me_q where key = 'C7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 1.0, 3 from me_q where key = 'C7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ང) འོག་གི་ མིང་ཚིག་ཚུ་གི་ རྗོད་ཚིག་བཟོ། ཡིག་རྒྱུགས་ནང་ལས་ འདྲ་བཤུས་རྐྱབ་མི་ཆོག། (སྐུགས་ ༡x༥=༥)
༡) བཟའ་ཟླ། ༢) གསལ་སྟོན། ༣) གདོང་ལེན། ༤) བྱེམ་ཕོག། ༥) གནས་ཚད། (སྐུགས་ 5)', '༡) བཟའ་ཟླ་ གཉིས་ཀྱིས་ གཅིག་གིས་གཅིག་ལུ་ བརྩི་མཐོང་ འབད་དགོ། ༢) སློབ་དཔོན་གྱིས་ སློབ་ཕྲུག་ཚུ་ལུ་ ཐིག་ཁྲམ་ཐོག་ལས་ གསལ་སྟོན་ འབད་ཡི། ༣) ན་གཞོན་ཚུ་གིས་ ལཱ་གཡོག་གི་ དཀའ་ངལ་ལུ་ གདོང་ལེན་ འབད་དགོ། ༤) ཕམ་གཉིས་ རྩོད་རྙོག་ རྐྱབ་པ་ཅིན་ ཨ་ལུ་ཚུ་ལུ་ བྱེམ་ཕོགཔ་ཨིན། ༥) ད་རེས་ སློབ་ཕྲུག་ཚུ་གི་ ལྷག་ནིའི་ གནས་ཚད་ ཡར་དྲག་ སོང་ཡི།', null, '[{"point": "༡) བཟའ་ཟླ།", "marks": 1}, {"point": "༢) གསལ་སྟོན།", "marks": 1}, {"point": "༣) གདོང་ལེན།", "marks": 1}, {"point": "༤) བྱེམ་ཕོག།", "marks": 1}, {"point": "༥) གནས་ཚད། རྗོད་ཚིག་རེ་རེ་ དོན་དང་ཡིག་སྦྱོར་ངེས་བདེན།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2014-cp', 8, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 2.0, 2 from me_q where key = 'C8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 1.0, 3 from me_q where key = 'C8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'translation', 'འོག་ལུ་དབྱིན་སྐད་ནང་བཀོད་ཡོད་མི་ཚུ་ རྫོང་ཁའི་ནང་ སྐད་སྒྱུར་འབད། (སྐུགས་ ༡༥)

Students in grades IX and above in all schools are expected to do some Socially Useful and Productive Work (SUPW) for which they are graded. As per the SUPW framework, this work must be planned ensuring certain number of hours spread throughout the year. Since temporary jobs and volunteer works undertaken during their summer and winter vacations can be credited to their SUPW grade, volunteering to read for a few hours to their junior students must also be encouraged by the schools. This will enhance reading skills of the slow readers, inculcate good reading habits and promote a spirit of volunteerism.', 'ལན་གྱི་དཔེ།
སློབ་གྲྭ་ ག་ར་ནང་ སློབ་རིམ་ ༩ པ་དང་ དེ་ལས་ ཡར་གྱི་ སློབ་ཕྲུག་ཚུ་གིས་ སྤྱི་ཚོགས་ལུ་ ཕན་པའི་ ཐོན་སྐྱེད་ཅན་གྱི་ ལཱ་ (SUPW) ལ་ལུ་ཅིག་ འབད་དགོཔ་དང་ དེ་གི་དོན་ལུ་ ཁོང་ཚུ་ལུ་ གནས་རིམ་ བྱིནམ་ཨིན། SUPW གི་ རྩ་བཞི་དང་འཁྲིལ་ ལཱ་འདི་ ལོ་འཁོར་ ཆ་ཚང་གི་ནང་ ཆུ་ཚོད་ གྱངས་ཁ་ ངེས་ཅན་ཅིག་ བགོ་བཀྲམ་ འབད་ཡོདཔ་ ངེས་བརྟན་བཟོ་སྟེ་ འཆར་གཞི་ བརྩམ་དགོཔ་ཨིན། ཁོང་ཚུ་གི་ བྱཱར་དང་ དགུན་གྱི་ ངལ་གསོའི་ སྐབས་ འབད་མི་ གནས་སྐབས་ཀྱི་ ལཱ་དང་ རང་སེམས་ཀྱི་ ལཱ་ཚུ་ SUPW གི་ གནས་རིམ་ནང་ བརྩི་ཚུགསཔ་ལས་ རང་ལས་ ཆུང་བའི་ སློབ་ཕྲུག་ཚུ་ལུ་ ཆུ་ཚོད་ ལ་ལུ་ཅིག་ ལྷག་སྟེ་ བྱིན་ནིའི་ རང་སེམས་ཀྱི་ ལཱ་ཡང་ སློབ་གྲྭ་ཚུ་གིས་ རྒྱུད་སྐུལ་ འབད་དགོ། དེ་གིས་ ལྷག་ནི་ དལ་མི་ཚུ་གི་ ལྷག་ནིའི་ རིག་རྩལ་ ཡར་དྲག་ གཏང་ ལྷག་ནིའི་ གོམས་གཤིས་ ལེགས་ཤོམ་ བཙུགས་ དེ་ལས་ རང་སེམས་ཀྱི་ སེམས་ཤུགས་ ཡར་དྲག་ གཏང་ནི་ཨིན།', null, '[{"point": "སློབ་རིམ་ ༩ པ་ལས་ ཡར་ སློབ་ཕྲུག་ཚུ་གིས་ སྤྱི་ཚོགས་ལུ་ ཕན་པའི་ ཐོན་སྐྱེད་ཅན་གྱི་ ལཱ་ (SUPW) འབད་ཞིནམ་ལས་ གནས་རིམ་ བྱིན་ནི།", "marks": 3}, {"point": "རྩ་བཞི་དང་འཁྲིལ་ ལོ་འཁོར་ནང་ ཆུ་ཚོད་ གྱངས་ཁ་ ཅིག་ བགོ་བཀྲམ་ འཆར་གཞི།", "marks": 3}, {"point": "བྱཱར་དང་ དགུན་གྱི་ ངལ་གསོ་ནང་ གནས་སྐབས་ལཱ་ དང་ རང་སེམས་ལཱ་ ཚུ་ SUPW ནང་ བརྩི། སློབ་ཕྲུག་ཆུང་ཀུ་ཚུ་ལུ་ ལྷག་ནི་ སློབ་གྲྭས་ རྒྱུད་སྐུལ།", "marks": 4}, {"point": "ལྷག་ནི་ དལ་མི་ཚུ་གི་ ལྷག་ནིའི་ རིག་རྩལ་ ཡར་དྲག། ལྷག་ནིའི་ གོམས་གཤིས་ ལེགས་ཤོམ། རང་སེམས་ཀྱི་ སེམས་ཤུགས།", "marks": 3}, {"point": "ཚིག་སྦྱོར་དང་ ཡིག་སྦྱོར་ ངེས་བདེན།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'translation'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'T1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'T1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 8.0, 1 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 5.0, 2 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 2.0, 3 from me_q where key = 'T1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '(New question) བུད་མེད། ཟེར་མི་ཚིག་འདི་གི་ འགལ་ཚིག་འདི།', null, 'བུད་མེད་ - སྐྱེས་པ། (DDC Dzongkha-English Dictionary, p. 606)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2014, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'K1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཨམ་སྲུ།', false, 1), ('B', 'བུམོ།', false, 2), ('C', 'ཨ་ལུ།', false, 3), ('D', 'སྐྱེས་པ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'K1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '(New question) མིག་ཆུ། ཟེར་མི་ཚིག་འདི་གི་ ཞེ་ས་འདི།', null, 'མིག་ཆུ་ - སྤྱན་ཆབ། (DDC Dzongkha-English Dictionary, p. 684)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2014, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'K3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཞལ་ཆབ།', false, 1), ('B', 'སྤྱན་ཆབ།', true, 2), ('C', 'ཕྱག་ཆབ།', false, 3), ('D', 'གསོལ་ཆབ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '(New question) ཞན་པ། ཟེར་མི་ཚིག་འདི་གི་ འགལ་ཚིག་འདི།', null, 'ཞན་པ་ - དྲག་པ། (DDC Dzongkha-English Dictionary, p. 806)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2014, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'K4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'དྲག་པ།', true, 1), ('B', 'ངན་པ།', false, 2), ('C', 'ཉམ་ཆུང་།', false, 3), ('D', 'ཆུང་བ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '(New question) ང་ ________ དཔེ་ཆ་འདི་ ག་ཏེ་ཡོདཔ་ཨིན་ན? ཟེར་བའི་ སྟོང་ས་ནང་ འབྲེལ་སྒྲ་ ངོ་མ་འདི།', null, 'ང་ - རྗེས་འཇུག་མེད་པའི་ དབྱངས་མཐའ་ཨིནམ་ལས་ ངའི་ ཟེར་ འི་ འཇུག། (The Grammar of Dzongkha, p. 103)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2014, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'K5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'འི', true, 1), ('B', 'གྱི', false, 2), ('C', 'ཀྱི', false, 3), ('D', 'གི', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K5';
commit;

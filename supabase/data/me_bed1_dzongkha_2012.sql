-- ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2012, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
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

རྒྱལ་ཁབ་ནང་ལུ་ ལཱ་གཡོག་མ་ཐོབ་པའི་དཀའ་ངལ་འདི་ འགྲོས་ཀྱིས་འབད་ ཡར་སེང་འགྱོཝ་ཨིན་མས། ཁྱོད་ཀྱིས་འབད་ཅིན་ དཀའ་ངལ་དེ་ཞི་ཐབས་ལུ་ ག་ཅིར་འབད་དགོཔ་འདུག་གོ?', 'ལན་གྱི་དཔེ་ (outline)
མགོ་བཙུགས། ད་རེས་ནངས་པ་ སློབ་གྲྭ་ མཐར་འཁྱོལ་མི་ ལོ་བསྟར་ ཡར་སེང་འགྱོཝ་ད་ ལཱ་གཡོག་ ཐོབ་མ་ཚུགས་མི་ཡང་ ཡར་སེང་འགྱོ་དོ་ཡོདཔ་ཨིན།
རྒྱུ་རྐྱེན། ༡. ན་གཞོན་ ལེ་ཤ་གིས་ གཞུང་གཡོག་རྐྱངམ་ཅིག་ལུ་ རེ་བ་བསྐྱེདཔ། ༢. ལཱ་གཡོག་ལུ་ དགོ་པའི་ ལག་ལེན་གྱི་ རིག་རྩལ་ མ་ལྡནམ། ༣. སོ་ནམ་དང་ ལག་ཤེས་ཀྱི་ ལཱ་ལུ་ དམའ་འབེབས་ བལྟཝ།
ཐབས་ལམ། ༡. ན་གཞོན་ཚུ་གིས་ རང་ལཱ་ (ཚོང་ལས་ཆུང་ཀུ) གཞི་བཙུགས་ནི་ལུ་ གཞུང་གིས་ མ་དངུལ་ བུན་དངུལ་ ཕན་འདེབས་ བྱིན་དགོ། ༢. ལག་ཤེས་ སྦྱོང་བརྡར་ཁང་ཚུ་ ཡར་སེང་བཏང་དགོ། ༣. སོ་ནམ་གྱི་ ལཱ་ལུ་ འཕྲུལ་ཆས་དང་ ཐབས་ལམ་གསརཔ་ ལག་ལེན་འཐབ་དགོ། ༤. ཤེས་རིག་ནང་ ལཱ་དང་འབྲེལ་བའི་ རིག་རྩལ་ ལྷབ་སྟོན་འབད་དགོ། ༥. ལཱ་ ག་ཅི་ཨིན་རུང་ བརྩི་མཐོང་ བསྐྱེད་དགོ།
མཇུག་བསྡུ། གཞུང་ ཕམ་ ན་གཞོན་ ག་ར་ མཉམ་འབྲེལ་འབད་བ་ཅིན་ དཀའ་ངལ་འདི་ མར་ཕབ་འབད་ཚུགས།', null, '[{"point": "མགོ་བཙུགས། ལཱ་གཡོག་མ་ཐོབ་པའི་ དཀའ་ངལ་ ཡར་སེང་འགྱོ་བའི་ གནས་སྟངས་ ཁ་གསལ།", "marks": 4}, {"point": "རྒྱུ་རྐྱེན་ (དཔེ། ཞི་གཡོག་ཁོ་ན་ལུ་ རེ་བ། ལག་ལེན་གྱི་ རིག་རྩལ་ མ་ལྡན། ལས་སྒོ་ ཉུང་། སོ་ནམ་དང་ ལག་ཤེས་ལཱ་ལུ་ མ་དགའ) བཤད།", "marks": 8}, {"point": "ཐབས་ལམ་ ༣ ལས་ལྷག་ (དཔེ། རང་ལཱ་ (ཚོང་ལས) གཞི་བཙུགས། ལག་ཤེས་ སྦྱོང་བརྡར། སོ་ནམ། ཕྱག་ལཱ་ལུ་ བརྩི་མཐོང་། ཤེས་རིག་ནང་ ལཱ་དང་འབྲེལ་བའི་ རིག་རྩལ) ལུང་དང་ དཔེ།", "marks": 12}, {"point": "མཇུག་བསྡུ།", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text typed by Claude from a scanned PDF (no text layer): compare it with the RCSC PDF.", "The other essay printed this year (harsh punishment or gentle guidance for students'' behaviour) repeats the live 2015 essay and was left out."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'E1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'E1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 15.0, 1 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 10.5, 2 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 4.5, 3 from me_q where key = 'E1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་༥ བཀོད་ཡོད་མི་ཚུ་གི་ལན་བྲིས། (སྐུགས་ ༢x༥=༡༠)

a) (New question) ཞེ་ས་བྲིས། སོ། ལྕེ། (2 marks)', 'a) སོ་ - ཚེམས། (DDC Dzongkha-English Dictionary, p. 1022) ལྕེ་ - ལྗགས། (p. 239)', null, '[{"point": "སོ་ - ཚེམས། ལྕེ་ - ལྗགས། (DDC p. 1022, 239)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text typed by Claude from a scanned PDF (no text layer): compare it with the RCSC PDF.", "Parts a) and b) are new (the real parts 1 and 2 were left out because the expected answers could not be confirmed). Grammar answers are Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2012-l1', 1, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'L1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 1.0, 1 from me_q where key = 'L1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་༥ བཀོད་ཡོད་མི་ཚུ་གི་ལན་བྲིས། (སྐུགས་ ༢x༥=༡༠)

b) (New question) འགལ་ཚིག་བྲིས། ཉོ། ཐོབ། (2 marks)', 'b) ཉོ་ - བཙོང་། (DDC p. 299) ཐོབ་ - ཤོར། (p. 367)', null, '[{"point": "ཉོ་ - བཙོང་། ཐོབ་ - ཤོར། (DDC p. 299, 367)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text typed by Claude from a scanned PDF (no text layer): compare it with the RCSC PDF.", "Parts a) and b) are new (the real parts 1 and 2 were left out because the expected answers could not be confirmed). Grammar answers are Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2012-l1', 2, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'L1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 1.0, 1 from me_q where key = 'L1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་༥ བཀོད་ཡོད་མི་ཚུ་གི་ལན་བྲིས། (སྐུགས་ ༢x༥=༡༠)

c) བརྩེགས་འདོགས་ཅན་ཟེར་མི་འདི་ ཡི་གུ་ག་ཅི་བཟུམ་ལུ་གོཝ་སྨོ? (2 marks)', 'c) བརྩེགས་འདོགས་ཅན་ཟེར་མི་འདི་ མིང་གཞིའི་ སྟེང་ལུ་ ཡི་གུ་ཅིག་ བརྩེགས་ཏེ་ (མགོ་ཅན - ར་མགོ་ ལ་མགོ་ ས་མགོ) འོག་ལུ་ཡང་ ཡི་གུ་ཅིག་ བཏགས་ཏེ་ (བཏགས་ཅན - ཡ་བཏགས་ ར་བཏགས) ཡོད་པའི་ ཡི་གུ་ལུ་ གོཝ་ཨིན། དཔེ། སྒྲ། རྒྱ། སྐྱ། (Claude''s answer: check)', null, '[{"point": "མགོ་ཅན་ (སྟེང་ལུ་ བརྩེགས) དང་ བཏགས་ཅན་ (འོག་ལུ་ བཏགས) གཉིས་ཆ་ར་ ཡོད་པའི་ ཡི་གུ། དཔེ། སྒྲ། རྒྱ། (Claude: check)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text typed by Claude from a scanned PDF (no text layer): compare it with the RCSC PDF.", "Parts a) and b) are new (the real parts 1 and 2 were left out because the expected answers could not be confirmed). Grammar answers are Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2012-l1', 3, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'L1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 1.0, 1 from me_q where key = 'L1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་༥ བཀོད་ཡོད་མི་ཚུ་གི་ལན་བྲིས། (སྐུགས་ ༢x༥=༡༠)

d) ཚིགས་བཅད་ཀྱི་སྐབས་ ཚིག་རྐང་གི་མཇུག་ལུ་ ཤད་གཅིག་འབྲི་ནི་དང་ ཤད་གཉིས་འབྲི་ནི་ཡོད་མི་གཉིས་ཀྱི་ ཁྱད་པར་བྲིས། (2 marks)', 'd) ཚིགས་བཅད་ནང་ ཚིག་རྐང་ རེ་རེའི་ མཇུག་ལུ་ ཤད་གཅིག་ (།) བྲིཝ་ཨིན། ཚིགས་བཅད་ ཆ་ཚང་ (ཡང་ན་ དོན་ཚན་ཅིག) རྫོགསཔ་ད་ མཇུག་ལུ་ ཤད་གཉིས་ (།།) བྲིཝ་ཨིན། (Claude''s answer: check)', null, '[{"point": "ཚིག་རྐང་ རེ་རེའི་ མཇུག་ - ཤད་གཅིག ཚིགས་བཅད་ ཆ་ཚང་ (ཡང་ན་ དོན་ཚན) རྫོགསཔ་ད་ - ཤད་གཉིས། (Claude: check)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text typed by Claude from a scanned PDF (no text layer): compare it with the RCSC PDF.", "Parts a) and b) are new (the real parts 1 and 2 were left out because the expected answers could not be confirmed). Grammar answers are Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2012-l1', 4, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L1d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'L1d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 1.0, 1 from me_q where key = 'L1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་༥ བཀོད་ཡོད་མི་ཚུ་གི་ལན་བྲིས། (སྐུགས་ ༢x༥=༡༠)

e) ལྷ་ཁང་གི་སྐུ། ཆུའི་ཉ། ཟེར་བའི་ རྟེན་དང་བརྟེན་པའི་དཔེར་བརྗོད་འདི་ ལ་དོན་གྱི་ བརྟེན་གནས་ཀྱི་དཔེར་བརྗོད་ལུ་ བསྒྱུར་ཏེ་བྲིས། (2 marks)', 'e) ལྷ་ཁང་ན་སྐུ་བཞུགས། ཆུ་ན་ཉ་གནས། (རྫོང་ཁ་ལུ། ལྷ་ཁང་ནང་ལུ་ སྐུ་ ཡོད། ཆུ་ནང་ལུ་ ཉ་ ཡོད།) - འབྲེལ་སྒྲ་ གི་/འི་ གི་ ཚབ་ལུ་ ལ་དོན་ ན་/ནང་ བཙུགས་མི་འདི་གིས་ བརྟེན་གནས་ སྟོནམ་ཨིན། (The Grammar of Dzongkha, p. 104: locative ནང / ལུ)', null, '[{"point": "ལྷ་ཁང་ན་སྐུ། ཆུ་ན་ཉ། (ཡང་ན་ ལྷ་ཁང་ནང་ལུ་ སྐུ་ ཡོད། ཆུ་ནང་ལུ་ ཉ་ ཡོད།)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text typed by Claude from a scanned PDF (no text layer): compare it with the RCSC PDF.", "Parts a) and b) are new (the real parts 1 and 2 were left out because the expected answers could not be confirmed). Grammar answers are Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2012-l1', 5, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L1e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'L1e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 1.0, 1 from me_q where key = 'L1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཡི་གུའི་སྐྱེ་གནས་འདི་ ལེགས་ཤོམ་འབད་ཤེས་པ་ཅིན་', null, 'སྐྱེ་གནས་ - ཡི་གུ་ སྐྱེ་སའི་ ས་གནས་ (མགྲིན་པ་ རྐན་ སོ་ མཆུ་ ལྕེ་) ཤེསཔ་ད་ རྗོད་སྒྲ་ དག་ཏོག་ཏོ་ སླབ་ཚུགས། (Claude''s answer: check)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text typed by Claude from a scanned PDF (no text layer): compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'K1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'K1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རྗོད་སྒྲ་དག་ཏོག་ཏོ་འབད་སླབ་ཚུགས།', true, 1), ('B', 'ཡི་གུའི་འཇུག་པ་ཚུ་ ཤེས་ཚུགས།', false, 2), ('C', 'ཡིག་སྐྱོན་མ་འཛོལ་བར་འབྲི་ཚུགས།', false, 3), ('D', 'ཡི་གུའི་ ཕོ་མོའི་དབྱེ་བ་ཚུ་ ཤེས་ཚུགས།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'གྲུམ། ཆག། འཕེལ། ཟེར་མི་ཚུ་', null, 'གྲུམ་ (crumble, DDC p. 124 ཆག་གྲུམ) ཆག་ (break) འཕེལ་ (increase) - བྱེད་པ་པོ་ མེད་པར་ རང་བཞིན་གྱིས་ འབྱུང་བའི་ བྱེད་མེད་ལས་ཚིག་ཨིན། (Claude''s answer: check)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text typed by Claude from a scanned PDF (no text layer): compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'K5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'K5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'བྱ་ཚིག་གི་ཚིག་གྲོགས་ཨིན།', false, 1), ('B', 'བྱེད་འབྲེལ་གྱི་བྱ་ཚིག་ཨིན།', false, 2), ('C', 'སྐུལ་ཚིག་ཨིན།', false, 3), ('D', 'བྱེད་མེད་ལས་ཚིག་ཨིན།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'K5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་གི་དཔེར་བརྗོད་ཀྱི་ དྲི་བ་༥ ག་རའི་ལན་བྲིས། (སྐུགས་ ༡x༥=༥)

a) (New question) ཞེ་ས་བྲིས། ཁ། སྐེ། (1 mark)', 'a) ཁ་ - ཞལ། (DDC Dzongkha-English Dictionary, p. 55) སྐེ་ - མགུལ། (p. 36)', null, '[{"point": "ཁ་ - ཞལ། སྐེ་ - མགུལ།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-in-use'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text typed by Claude from a scanned PDF (no text layer): compare it with the RCSC PDF.", "Parts a), b) and d) are new: the real parts 1 and 2 (answers not confirmed) and 4 (repeats a live part of this group) were left out."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2012-l2', 1, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'L2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 0.5, 1 from me_q where key = 'L2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་གི་དཔེར་བརྗོད་ཀྱི་ དྲི་བ་༥ ག་རའི་ལན་བྲིས། (སྐུགས་ ༡x༥=༥)

b) (New question) འགལ་ཚིག་བྲིས། གཉེན། བཟང་པོ། (1 mark)', 'b) གཉེན་ - དགྲ། (DDC p. 303) བཟང་པོ་ - ངན་པ། (p. 851)', null, '[{"point": "གཉེན་ - དགྲ། བཟང་པོ་ - ངན་པ།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-in-use'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text typed by Claude from a scanned PDF (no text layer): compare it with the RCSC PDF.", "Parts a), b) and d) are new: the real parts 1 and 2 (answers not confirmed) and 4 (repeats a live part of this group) were left out."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2012-l2', 2, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'L2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 0.5, 1 from me_q where key = 'L2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་གི་དཔེར་བརྗོད་ཀྱི་ དྲི་བ་༥ ག་རའི་ལན་བྲིས། (སྐུགས་ ༡x༥=༥)

c) དུས་གསུམ་ལུ་ ཡིག་སྡེབ་འགྱུར་བ་ཡོད་པའི་ བྱ་ཚིག་གི་དཔེ་ ༢ བྲིས། (1 mark)', 'c) སྒྲུབ་ (ད་ལྟ) - བསྒྲུབས་ (འདས་པ) - བསྒྲུབ་ (མ་འོངས)། ལྟ་ (ད་ལྟ) - བལྟས་ (འདས་པ) - བལྟ་ (མ་འོངས)། (Claude''s answer: check)', null, '[{"point": "དཔེ། སྒྲུབ་ - བསྒྲུབས་ - བསྒྲུབ། ལྟ་ - བལྟས་ - བལྟ། (Claude: check)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-in-use'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text typed by Claude from a scanned PDF (no text layer): compare it with the RCSC PDF.", "Parts a), b) and d) are new: the real parts 1 and 2 (answers not confirmed) and 4 (repeats a live part of this group) were left out."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2012-l2', 3, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L2c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'L2c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 0.5, 1 from me_q where key = 'L2c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L2c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་གི་དཔེར་བརྗོད་ཀྱི་ དྲི་བ་༥ ག་རའི་ལན་བྲིས། (སྐུགས་ ༡x༥=༥)

d) (New question) སློབ་དཔོན་ ________ བསླབ་བྱ་གནང་ཡི། ཨ་ཞང་ ________ ཞིང་རྐྱབ་ཨིན། ཟེར་བའི་ སྟོང་ས་ནང་ བྱེད་སྒྲ་བཙུགས། (1 mark)', 'd) སློབ་དཔོན་གྱིས་ བསླབ་བྱ་ གནང་ཡི། (ན་ མཐའ - གྱིས) ཨ་ཞང་གིས་ ཞིང་ རྐྱབ་ཨིན། (ང་ མཐའ - གིས) (The Grammar of Dzongkha, p. 169)', null, '[{"point": "སློབ་དཔོན་གྱིས། ཨ་ཞང་གིས།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-in-use'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text typed by Claude from a scanned PDF (no text layer): compare it with the RCSC PDF.", "Parts a), b) and d) are new: the real parts 1 and 2 (answers not confirmed) and 4 (repeats a live part of this group) were left out."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2012-l2', 4, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L2d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'L2d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 0.5, 1 from me_q where key = 'L2d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L2d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་གི་དཔེར་བརྗོད་ཀྱི་ དྲི་བ་༥ ག་རའི་ལན་བྲིས། (སྐུགས་ ༡x༥=༥)

e) བྱ་བའི་ཁྱད་ཚིག་གི་ དཔེར་བརྗོད་ ༢ རྐྱབ། (1 mark)', 'e) བྱ་བའི་ཁྱད་ཚིག་ - བྱ་བ་ ག་དེ་སྦེ་ འབདཝ་ཨིན་ན་ སྟོན་མི་ཚིག དཔེ། ཁོ་ མགྱོགས་པར་ (ཚབ་ཚུབ་སྦེ) འགྱོ་ཡི། ཡི་གུ་ ཧིང་སངས་ས་འབད་ བྲིས། (Claude''s answer: check)', null, '[{"point": "བྱ་ཚིག་ ཁྱད་པར་དུ་ འབྱེད་མི་ ཚིག་ ༢ (དཔེ། མགྱོགས་པར་ འགྱོ། ཧིང་སངས་ས་འབད་ བྲིས།) (Claude: check)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-in-use'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text typed by Claude from a scanned PDF (no text layer): compare it with the RCSC PDF.", "Parts a), b) and d) are new: the real parts 1 and 2 (answers not confirmed) and 4 (repeats a live part of this group) were left out."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2012-l2', 5, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L2e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'L2e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 0.5, 1 from me_q where key = 'L2e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L2e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'འོག་གི་ ཡིག་རྒྱུགས་འདི་ ལྷག་ཞིནམ་ལས་ དྲི་བ་ ཀ་ཁ་ག་ང་ བཞི་བཀོད་ཡོད་མི་ཚུ་གི་ ལན་བྲིས།

༄ གངས་ཅན་གྱི་ལྗོངས་སུ་སྟོན་པ་མྱ་ངན་ལས་འདས་ནས་ལོ་ཅིག་སྟོང་ཉིས་བརྒྱ་ལྔ་བཅུ་ང་བཞི་ལ་བྱང་ཆུབ་སེམས་དཔའ་ཀུན་ཏུ་བཟང་པོའི་རྣམ་འཕྲུལ་རྒྱལ་པོ་ཐོ་ཐོ་རི་གཉན་བཙན་འཁྲུངས་འདུག། རྒྱལ་པོ་དེ་དགུང་ལོ་ཁལ་གསུམ་གྱི་དུས་སུ་ཕོ་བྲང་ཡུམ་བུ་བླ་སྒང་གི་ཐོག་ཏུ་དཔང་སྐོང་ཕྱག་རྒྱ་སོགས་ནམ་མཁའ་ནས་བབས་ཏེ་དམ་པའི་ཆོས་ཀྱི་དབུ་བརྙེས།

དུས་དེ་ཡན་ཆད་དུ་སངས་རྒྱས་ཀྱི་བསྟན་པ་མེད་པས་ཡི་གེ་ཀློག་མ་ཤེས། རྒྱལ་རབས་ལྔ་ན་དེའི་དོན་ཤེས་པ་འོང་ཞེས་ནམ་མཁའ་ནས་ལུང་བསྟན་བྱུང་བ་བཞིན། རིགས་གསུམ་མགོན་པོའི་སྤྲུལ་པ་ཆོས་རྒྱལ་མེས་དབོན་རྣམ་གསུམ་བྱོན་པ་ལས། འདས་ལོ་ཅིག་སྟོང་བཞི་བརྒྱ་གོ་དགུ་ལ་གནམ་རི་སྲོང་བཙན་གྱི་སྲས་རྒྱལ་རབས་ལྷ་པ་སྤྱན་རས་གཟིགས་ཀྱི་སྤྲུལ་པ་ཆོས་རྒྱལ་སྲོང་བཙན་སྒམ་པོ་བྱོན།

དེའི་སྐབས་བོད་དུ་སྤྱིར་དཀོན་མཆོག་གསུམ་གྱི་སྣང་བ་མེད་པ་དང་། ལྷག་པར་དམ་པའི་ཆོས་ཀྱི་སྣང་བ་ཡི་གེའི་གཟུགས་བརྙན་ཙམ་ཡང་མེད་པས་ཆོས་དང་འཇིག་རྟེན་གྱི་ལུགས་གང་ཐད་ནས་ཏ་ཅང་མུན་པའི་གླིང་ལྟ་བུར་ཡོད་པ་ལ། ཆོས་རྒྱལ་དེ་ཉིད་ཀྱིས་འདས་ལོ་(༡༥༢༣)ལ་ལྷ་ས་བཏབ་ཅིང་སངས་རྒྱས་ཀྱི་བསྟན་པ་དམ་པའི་ཆོས་ཀྱི་སྲོལ་གཏོད་པའི་ཐུགས་བཞེད་གནང་བཞིན་བཞུགས།

དེའི་སྐབས་ན། གཡོར་པོ་ཡུལ་དགུའི་ནང་ཚན་གཉལ་ཞེས་བྱ་བའི་ཡུལ་དུ་ཐུབ་འམ་ཐོན་ཞེས་ཡོངས་སུ་གྲགས་པའི་རིགས་བརྒྱུད་རྣམ་པར་དག་པ་ལས། འཇམ་དཔལ་དབྱངས་ཀྱི་སྤྲུལ་པ་སཾ་བྷོ་ཊ་ཞེས་བྱ་བ་ཡབ་ཨ་ནུའི་སྲས་སུ་སྐུ་འཁྲུངས། དེ་ཡང་སཾ་ཞེས་པ་ཡང་དག་པ་དང་བཟང་པོའི་དོན་ལ་འཇུག་པ་དང་། བྷོ་ཊ་ཞེས་པ་བོད་ལ་འཇུག་པས། ཡང་དག་པའི་བོད་དམ་བོད་བཟང་པོ་ཞེས་བྱ་བའི་མཚན་གྱི་སྙན་གྲགས་ཕྱོགས་ཀུན་ཏུ་ཁྱབ་པ་བྱུང་།

དེ་རྒྱལ་པོའི་བློན་པོ་བྱས་པ་ལས་བློན་པོ་ཐམས་ཅད་ཀྱི་ནང་ནས་གཤིས་རྒྱུད་བཟང་ཞིང་ཟབ་གསལ་སྨྱུར་བའི་བློ་གྲོས་ལྡན་པས་ཤེས་རབ་ཀྱི་རྩལ་ཆེ་བ་སྙིང་སྟོབས་ལྡན་པས་གྲོགས་ཀུན་ལས་ཁྱད་པར་དུ་འཕགས་པའི་ཆོས་བློན་ཆེན་པོ་ཐུ་མི་སཾ་བྷོ་ཊ་དེ་ལ། ཆོས་རྒྱལ་སྲོང་བཙན་སྒམ་པོས། རྒྱ་གར་འཕགས་པའི་ཡུལ་དུ་དར་བའི་སངས་རྒྱས་ཀྱི་བསྟན་པ་མདོ་རྒྱུད་རིག་གནས་དང་བཅས་པའི་དམ་པའི་ཆོས་ཀྱི་སྒྲོན་མེ་ཆེན་པོ་བོད་ཡུལ་མུན་པའི་གླིང་དུ་དར་བའི་ཕྱིར། གསེར་གྱི་པ་ཏྲ་དང་གསེར་གྱི་ཕྱེ་བྲེ་གང་སོགས་གནང་ཞིང་ཀུན་ཏུ་དགེ་བའི་བཀའ་ལུང་བཟང་པོ་བསྩལ་ཏེ་ཡི་གེ་སོགས་ཕྱི་ནང་གི་རིག་པའི་གནས་མ་ལུས་པ་བསླབ་པར་གྲོགས་དང་བཅས་ཏེ་རྒྱ་གར་འཕགས་པའི་ཡུལ་དུ་བརྫངས་པར་མཛད་དོ།།

(ཀ) འོག་གི་དྲི་བ་རེ་ལུ་ ལན་བཞི་རེ་ཡོད་མི་ལས་ ལན་ངོ་མ་འདི་ གདམ་ཁ་རྐྱབ་སྟེ་ ལན་ཤོག་ནང་བྲིས། (སྐུགས་ ༡x༥=༥)
༡) སྤྲུལ་པ་ཆོས་རྒྱལ་སྲོང་བཙན་སྒམ་པོ་མཆོག་ སྟོན་པའི་འདས་ལོ་ ཀ ཅིག་སྟོང་ཉིས་བརྒྱ་ལྔ་བཅུ་ང་བཞི་ལུ་བྱོན་ནུག། ཁ ཁལ་གསུམ་གྱི་དུས་ལུ་བྱོན་ནུག། ག ཅིག་སྟོང་བཞི་བརྒྱ་གོ་དགུ་ལུ་བྱོན་ནུག། ང ༡༥༢༣ ལུ་བྱོན་ནུག།
༢) ཡུམ་བུ་བླ་སྒང་གི་ ཕོ་བྲང་ཐོག་ལུ་ དཔང་སྐོང་ཕྱག་རྒྱ་སོགས་བབས་མི་འདི་ ཀ རྒྱལ་པོ་སྲོང་བཙན་སྒམ་པོའི་སྐབས་ལུ་ཨིན། ཁ རྒྱལ་པོ་གནམ་རི་སྲོང་བཙན་གྱི་སྐབས་ལུ་ཨིན། ག རྒྱལ་རབས་ལྷ་པའི་སྐབས་ལུ་ཨིན། ང རྒྱལ་པོ་ཐོ་ཐོ་རི་གཉན་བཙན་གྱི་སྐབས་ལུ་ཨིན།
༣) ཐོན་མི་མཁན་པོ་སམ་བྷོ་ཊ་མཆོག་ ཀ སྤྱན་རས་གཟིགས་ཀྱི་སྤྲུལ་པ་ཨིན། ཁ འཇམ་དཔལ་དབྱངས་ཀྱི་སྤྲུལ་པ་ཨིན། ག རིགས་གསུམ་མགོན་པོའི་རྣམ་སྤྲུལ་ཨིན། ང དཀོན་མཆོག་གསུམ་གྱི་རྣམ་སྤྲུལ་ཨིན།
༤) སམ་བྷོ་ཊའི་ རིགས་དང་མཚན་གྱི་སྐོར་ལས་ དོན་མཚམས་ ཀ དང་པའི་ནང་བཤད་ནུག། ཁ གསུམ་པའི་ནང་བཤད་ནུག། ག བཞི་པའི་ནང་བཤད་ནུག། ང ལྔ་པའི་ནང་བཤད་ནུག།
༥) (New question) ཆོས་རྒྱལ་སྲོང་བཙན་སྒམ་པོ་གིས་ སམ་བྷོ་ཊ་ རྒྱ་གར་ལུ་ བཏང་བའི་སྐབས་ གནང་མི་འདི་ ཀ གསེར་གྱི་པ་ཏྲ་དང་ གསེར་གྱི་ཕྱེ་བྲེ་གང་ཨིན་མས། ཁ དངུལ་གྱི་པ་ཏྲ་དང་ རྟ་གཅིག་ཨིན་མས། ག དཔང་སྐོང་ཕྱག་རྒྱ་ཨིན་མས། ང གཡུ་དང་ བྱུ་རུ་ཨིན་མས། (སྐུགས་ 5)', '༡) ག (འདས་ལོ་ཅིག་སྟོང་བཞི་བརྒྱ་གོ་དགུ་ལ་ ... ཆོས་རྒྱལ་སྲོང་བཙན་སྒམ་པོ་བྱོན། - ཀ་ ཐོ་ཐོ་རི་གཉན་བཙན་གྱི་ འཁྲུངས་ལོ། ང་ ལྷ་ས་ བཏབ་པའི་ ལོ)  ༢) ང  ༣) ཁ (འཇམ་དཔལ་དབྱངས་ཀྱི་སྤྲུལ་པ་སཾ་བྷོ་ཊ)  ༤) ག (དོན་མཚམས་བཞི་པ་ - དེའི་སྐབས་ན། གཡོར་པོ་ཡུལ་དགུའི...)  ༥) ཀ (གསེར་གྱི་པ་ཏྲ་དང་གསེར་གྱི་ཕྱེ་བྲེ་གང་སོགས་གནང)', null, '[{"point": "༡) ག", "marks": 1}, {"point": "༢) ང", "marks": 1}, {"point": "༣) ཁ", "marks": 1}, {"point": "༤) ག", "marks": 1}, {"point": "༥) ཀ (new)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text typed by Claude from a scanned PDF (no text layer): compare it with the RCSC PDF.", "Q 5 is new: the real Q 5 (why the fame of the name Sambhota spread) had no option that matches the passage clearly."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2012-cp', 1, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 2.0, 2 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 1.0, 3 from me_q where key = 'C1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཁ) འོག་གི་དྲི་བ་ལྔ་གི་ལན་ རྫོང་ཁའི་ཐོག་ལུ་བྲིས། (སྐུགས་ ༤x༥=༢༠)
༡) སམ་བྷོ་ཊ་ རྒྱ་གར་ལུ་ གཏང་དགོ་པའི་ རྒྱུ་མཚན་ག་ཅི་ལས་བརྟེན་ཏེ་ཨིན་ན? (སྐུགས་ 4)', 'དེ་བསྒང་ བོད་ལུ་ དཀོན་མཆོག་གསུམ་གྱི་ སྣང་བ་ ཡི་གེའི་ གཟུགས་བརྙན་ཙམ་ཡང་ མེདཔ་ལས་ རྒྱ་གར་ལུ་ དར་བའི་ སངས་རྒྱས་ཀྱི་ བསྟན་པ་ མདོ་རྒྱུད་ རིག་གནས་དང་བཅས་པའི་ ཆོས་ཀྱི་ སྒྲོན་མེ་ བོད་ལུ་ དར་ནིའི་དོན་ལུ་ ཡི་གེ་ལ་སོགས་པའི་ ཕྱི་ནང་གི་ རིག་པའི་གནས་ ག་ར་ སྦྱང་སྟེ་ འོང་ནི་ལུ་ བཏང་ཡི།', null, '[{"point": "རྒྱ་གར་ལུ་ དར་བའི་ སངས་རྒྱས་ཀྱི་ བསྟན་པ་ (མདོ་རྒྱུད་ རིག་གནས) བོད་ མུན་པའི་གླིང་ལུ་ དར་ནིའི་དོན་ལུ།", "marks": 2}, {"point": "བོད་ལུ་ ཡི་གེ་ མེདཔ་ལས་ ཡི་གེ་དང་ ཕྱི་ནང་གི་ རིག་པའི་གནས་ ཚུ་ སྦྱང་ནིའི་དོན་ལུ།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text typed by Claude from a scanned PDF (no text layer): compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2012-cp', 2, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཁ) ༢) སམ་བྷོ་ཊ་ ཟེར་བའི་གོ་དོན་དང་ འཁྲུངས་ཡུལ་ རིགས་བརྒྱུད་ཚུ་ ག་དེ་འབད་ཨིན་ན? (སྐུགས་ 4)', 'སཾ་ ཟེར་མི་ ཡང་དག་པ་ དང་ བཟང་པོ་ བྷོ་ཊ་ ཟེར་མི་ བོད་ ཨིནམ་ལས་ སཾ་བྷོ་ཊ་ ཟེར་མི་ ཡང་དག་པའི་བོད་ ཡང་ན་ བོད་བཟང་པོ་ ཟེར་ གོཝ་ཨིན། ཁོ་ གཡོར་པོ་ ཡུལ་དགུའི་ ནང་ཚན་ གཉལ་ ཟེར་ ས་གནས་ནང་ ཐུབ་འམ་ཐོན་ (ཐོན་མི) གི་ རིགས་བརྒྱུད་ནང་ ཡབ་ ཨ་ནུའི་ སྲས་སུ་ འཁྲུངས་ཡི།', null, '[{"point": "གོ་དོན། སཾ་ - ཡང་དག་པ་/བཟང་པོ། བྷོ་ཊ་ - བོད། ཡང་དག་པའི་བོད་ (བོད་བཟང་པོ)", "marks": 2}, {"point": "འཁྲུངས་ཡུལ་ གཡོར་པོ་ ཡུལ་དགུའི་ ནང་ཚན་ གཉལ། རིགས་བརྒྱུད་ ཐུབ་འམ་ཐོན། ཡབ་ ཨ་ནུ།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text typed by Claude from a scanned PDF (no text layer): compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2012-cp', 3, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཁ) ༣) འོག་གི་དོན་མཚམས་འདི་ ཚིག་མཚམས་བཅད་དེ་ ལྷག་གོ་བདེ་ཏོག་ཏོ་བཟོ།
གངས་ཅན་གྱི་ལྗོངས་སུ་སྟོན་པ་མྱ་ངན་ལས་འདས་ནས་ལོ་ཅིག་སྟོང་ཉིས་བརྒྱ་ལྔ་བཅུ་ང་བཞི་ལ་བྱང་ཆུབ་སེམས་དཔའ་ཀུན་ཏུ་བཟང་པོའི་རྣམ་འཕྲུལ་རྒྱལ་པོ་ཐོ་ཐོ་རི་གཉན་བཙན་འཁྲུངས་འདུག། རྒྱལ་པོ་དེ་དགུང་ལོ་ཁལ་གསུམ་གྱི་དུས་སུ་ཕོ་བྲང་ཡུམ་བུ་བླ་སྒང་གི་ཐོག་ཏུ་དཔང་སྐོང་ཕྱག་རྒྱ་སོགས་ནམ་མཁའ་ནས་བབས་ཏེ་དམ་པའི་ཆོས་ཀྱི་དབུ་བརྙེས། (སྐུགས་ 4)', 'གངས་ཅན་གྱི་ ལྗོངས་སུ་ སྟོན་པ་ མྱ་ངན་ལས་འདས་ནས་ ལོ་ ཅིག་སྟོང་ཉིས་བརྒྱ་ལྔ་བཅུ་ང་བཞི་ལ་ བྱང་ཆུབ་སེམས་དཔའ་ ཀུན་ཏུ་བཟང་པོའི་ རྣམ་འཕྲུལ་ རྒྱལ་པོ་ ཐོ་ཐོ་རི་གཉན་བཙན་ འཁྲུངས་འདུག། རྒྱལ་པོ་དེ་ དགུང་ལོ་ ཁལ་གསུམ་གྱི་ དུས་སུ་ ཕོ་བྲང་ ཡུམ་བུ་བླ་སྒང་གི་ ཐོག་ཏུ་ དཔང་སྐོང་ཕྱག་རྒྱ་ སོགས་ ནམ་མཁའ་ནས་ བབས་ཏེ་ དམ་པའི་ ཆོས་ཀྱི་ དབུ་བརྙེས། (Claude''s word breaks: check)', null, '[{"point": "ཚིག་ (ཚིག་གྲུབ) རེ་རེའི་ བར་ན་ བར་སྟོང་ (ཚིག་མཚམས) ངེས་བདེན།", "marks": 3}, {"point": "ཤད་ ངེས་བདེན་ (འདུག། བརྙེས།)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text typed by Claude from a scanned PDF (no text layer): compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2012-cp', 4, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཁ) ༤) རྒྱལ་པོ་སྲོང་བཙན་སྒམ་པོ་ ཁྲི་ཐོག་མ་བྱོན་གྱི་རིང་ལུ་ བོད་ཀྱི་རྒྱལ་ཁབ་འདི་ ག་དེ་སྦེ་སྡོད་ནུག་གོ? (སྐུགས་ 4)', 'སྲོང་བཙན་སྒམ་པོ་ ཁྲི་ཐོག་ལུ་ མ་བྱོན་པའི་ ཧེ་མ་ བོད་ལུ་ སྤྱིར་ དཀོན་མཆོག་གསུམ་གྱི་ སྣང་བ་ མེད། ལྷག་པར་དུ་ ཆོས་ཀྱི་ སྣང་བ་ ཡི་གེའི་ གཟུགས་བརྙན་ཙམ་ཡང་ མེདཔ་ལས་ ཡི་གེ་ ཀློག་ མ་ཤེས། ཆོས་དང་ འཇིག་རྟེན་གྱི་ ལུགས་ ག་ཅིའི་ ཐད་ཁ་ལས་ཡང་ ཏ་ཅང་ མུན་པའི་གླིང་ བཟུམ་ ཡོདཔ་ཨིན།', null, '[{"point": "དཀོན་མཆོག་གསུམ་གྱི་ སྣང་བ་ མེད། ཆོས་ཀྱི་ སྣང་བ་ ཡི་གེའི་ གཟུགས་བརྙན་ཙམ་ཡང་ མེད།", "marks": 2}, {"point": "ཆོས་དང་ འཇིག་རྟེན་གྱི་ ལུགས་ ག་ཅི་ཡང་ མ་ཤེས་པར་ མུན་པའི་གླིང་ (ཏ་ཅང) བཟུམ་ ཡོད། ཡི་གེ་ ཀློག་ མ་ཤེས།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text typed by Claude from a scanned PDF (no text layer): compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2012-cp', 5, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཁ) ༥) བསྩལ། བརྫངས། མ་ལུས་པ། རྣམ་འཕྲུལ། ཟེར་བའི་ ཚིག་ཚུ་གི་ གོ་དོན་བྲིས། (སྐུགས་ 4)', 'བསྩལ་ - གནང་ (བྱིན་ ཟེར་མིའི་ ཞེ་ས)། བརྫངས་ - བཏང་ (མངགས)། མ་ལུས་པ་ - ལྷག་མ་ མེད་པར་ ག་ར། རྣམ་འཕྲུལ་ - སྤྲུལ་པ་ (ཡང་ན་ ཅོ་འཕྲུལ)། (Claude''s answers: check)', null, '[{"point": "བསྩལ་ - གནང་ / བྱིན་ (ཞེ་ས)", "marks": 1}, {"point": "བརྫངས་ - བཏང་ (མངགས)", "marks": 1}, {"point": "མ་ལུས་པ་ - ག་ར་ / ཆ་མཉམ་ (ལྷག་མ་མེད་པ)", "marks": 1}, {"point": "རྣམ་འཕྲུལ་ - སྤྲུལ་པ་ (ཡང་ན་ ཅོ་འཕྲུལ)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text typed by Claude from a scanned PDF (no text layer): compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2012-cp', 6, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ག) འོག་གི་མིང་ཚིག་གི་རྣམ་གྲངས་ གོང་གི་ཡིག་རྒྱུགས་ནང་ལས་ འཚོལ་ཏེ་བྲིས། (སྐུགས་ ༡x༥=༥)
༡) ཐོག་ཁར། ༢) གནམ་མེད་ས་མེད། ༣) གཡུས་ལུ། ༤) སྲོལ་བཙུགས། ༥) ཟེར་བའི། (སྐུགས་ 5)', '༡) ཐོག་ཏུ། (ཡུམ་བུ་བླ་སྒང་གི་ཐོག་ཏུ) ༢) ཏ་ཅང་། (ཏ་ཅང་མུན་པའི་གླིང) ༣) ཡུལ་དུ། ༤) སྲོལ་གཏོད། ༥) ཞེས་བྱ་བའི།', null, '[{"point": "༡) ཐོག་ཏུ།", "marks": 1}, {"point": "༢) ཏ་ཅང་།", "marks": 1}, {"point": "༣) ཡུལ་དུ།", "marks": 1}, {"point": "༤) སྲོལ་གཏོད།", "marks": 1}, {"point": "༥) ཞེས་བྱ་བའི། (ཡང་ན་ ཞེས་པ)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text typed by Claude from a scanned PDF (no text layer): compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2012-cp', 7, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 2.0, 2 from me_q where key = 'C7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 1.0, 3 from me_q where key = 'C7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ང) འོག་གི་མིང་ཚིག་ཚུ་གི་རྗོད་ཚིག་བཟོ། ཡིག་རྒྱུགས་ནང་ལས་ འདྲ་བཤུས་རྐྱབ་མི་ཆོག། (སྐུགས་ ༡x༥=༥)
༡) གཤིས་རྒྱུད། ༢) ཀློག ༣) ཀུན་ཏུ། ༤) དབུ་བརྙེས། ༥) ལྟ་བུ། (སྐུགས་ 5)', '༡) ང་གི་ ཆ་རོགས་འདི་ གཤིས་རྒྱུད་ བཟང་པོ་ཅིག་ཨིན། ༢) ཨ་ལུ་ཚུ་གིས་ ཉིནམ་རེ་ དཔེ་དེབ་ ཀློགཔ་ཨིན། ༣) བླམ་གྱི་ མཚན་སྙན་ ཀུན་ཏུ་ ཁྱབ་སོ། ༤) རྒྱལ་པོ་གིས་ ཆོས་ཀྱི་ དབུ་བརྙེས་ཏེ་ ལྷ་ཁང་ བཞེངས་ཡི། ༥) བླམ་འདི་ ཡིད་བཞིན་ནོར་བུ་ ལྟ་བུ་ཅིག་ཨིན།', null, '[{"point": "༡) གཤིས་རྒྱུད།", "marks": 1}, {"point": "༢) ཀློག", "marks": 1}, {"point": "༣) ཀུན་ཏུ།", "marks": 1}, {"point": "༤) དབུ་བརྙེས།", "marks": 1}, {"point": "༥) ལྟ་བུ། རྗོད་ཚིག་རེ་རེ་ དོན་དང་ཡིག་སྦྱོར་ངེས་བདེན།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text typed by Claude from a scanned PDF (no text layer): compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2012-cp', 8, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 2.0, 2 from me_q where key = 'C8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 1.0, 3 from me_q where key = 'C8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'translation', 'འོག་ལུ་ དབྱིན་སྐད་ནང་བཀོད་ཡོད་མི་འདི་ རྫོང་ཁའི་ཐོག་ལུ་ སྐད་སྒྱུར་འབད། སྐད་སྒྱུར་འདི་ དོན་སྒྱུར་དང་ ཚིག་སྒྱུར་ སྡེབ་དང་སྦྱོར་བ་ཚུ་ལུ་བལྟ་སྟེ་ དབྱེ་ཞིབ་འབད་ནི་ཨིན། (སྐུགས་ ༡༥)

When I dropped out of class ten and later joined the army I never knew I would continue my studies. But the lessons that I learnt and the faces of the teachers who had taught me always used to come to my mind during work. I saw images of my best teachers in junior school persuading my heart and soul to continue studying.

I would like to thank my present teachers who are facilitating the continuing education program in every possible ways. Thank you teachers for giving us chhe nang neki yonten (spiritual and worldly education). My new teachers create a conducive atmosphere to learn and they never forget to respect us at the same time.

Once I enter the class I never feel that I am too old to learn. I become young in thirst for knowledge. On the occasion of Teachers'' Day, I would like to extend my heartiest gratitude to the government for giving us the privilege to study again.

(Source: Sangay Wangdi, 11 Arts, Kelki, 3rd May 2009, Bhutan Times)', 'ལན་གྱི་དཔེ།
ང་ སློབ་རིམ་ ༡༠ པ་ལས་ སློབ་གྲྭ་ བཀོ་བཞག་སྟེ་ ཤུལ་ལས་ དམག་ནང་ འཛུལ་བའི་ སྐབས་ ང་གིས་ སློབ་སྦྱོང་ འཕྲོ་མཐུད་དེ་ འབད་འོང་ ཟེར་ ནམ་ཡང་ མ་ཤེས་མས། ཨིན་རུང་ ང་གིས་ ལཱ་ འབད་བའི་ སྐབས་ ཧེ་མ་ ལྷབ་མི་ སློབ་ཚན་ཚུ་དང་ ང་ལུ་ ཤེས་ཡོན་ བསླབ་མི་ སློབ་དཔོན་ཚུ་གི་ གདོང་ཚུ་ ཨ་རྟག་ར་ སེམས་ཁར་ དྲན་དོ་ཡོདཔ་ཨིན། སློབ་གྲྭ་ འོག་མའི་ སློབ་དཔོན་ ལེགས་ཤོམ་ཚུ་གིས་ ང་ལུ་ སློབ་སྦྱོང་ འཕྲོ་མཐུད་ཅི་ ཟེར་ སེམས་ཀྱི་ གཏིང་ལས་ སྐུལ་མ་འབད་དོ་བཟུམ་ མཐོང་ཡི།
ང་གིས་ ཐབས་ལམ་ ག་ཅི་ཡོད་ཚད་ཀྱི་ ཐོག་ལས་ འཕྲོ་མཐུད་ཤེས་རིག་གི་ ལས་རིམ་ ཕྱག་ཁྱེར་ གནང་མི་ ད་ལྟོའི་ སློབ་དཔོན་ཚུ་ལུ་ བཀྲིན་ཆེ་ཞུ་ནི་ཨིན། སློབ་དཔོན་ཚུ་གིས་ ང་བཅས་ལུ་ ཆོས་ནང་ནེ་ཀི་ཡོན་ཏན་ (ཆོས་དང་ འཇིག་རྟེན་གྱི་ ཤེས་ཡོན) གནང་མི་ལུ་ བཀྲིན་ཆེ། སློབ་དཔོན་གསརཔ་ཚུ་གིས་ ལྷབ་ནི་ལུ་ ཕན་པའི་ གནས་སྟངས་ བཟོཝ་མ་ཚད་ ང་བཅས་ལུ་ བརྩི་མཐོང་ཡང་ ནམ་ཡང་ མ་བརྗེད།
སློབ་ཁང་ནང་ འཛུལཝ་ཅིག་ ང་ ལྷབ་ནི་ལུ་ རྒས་དྲགས་ཡི་ ཟེར་ ནམ་ཡང་ མི་ཚོར། ཤེས་ཡོན་གྱི་ སྐོམ་པ་ལུ་ ང་ ན་གཞོན་ ཅིག་ བཟུམ་ ཡོད། སློབ་དཔོན་གྱི་ཉིནམ་གྱི་ དུས་ཚིགས་ལུ་ ང་བཅས་ལུ་ ལོག་སྟེ་ ལྷབ་ནིའི་ གོ་སྐབས་ གནང་མི་ གཞུང་ལུ་ སེམས་ཀྱི་ གཏིང་ལས་ བཀའ་དྲིན་ ཞུ་ནི་ཨིན།', null, '[{"point": "དོན་ཚན་ ༡ - སློབ་རིམ་ ༡༠ པ་ བཀོ་བཞག་སྟེ་ དམག་ནང་ འཛུལ། སློབ་དཔོན་ཚུ་གི་ གདོང་ སེམས་ཁར་ དྲན།", "marks": 4}, {"point": "དོན་ཚན་ ༢ - ད་ལྟོའི་ སློབ་དཔོན་ཚུ་ལུ་ བཀྲིན་ཆེ། ཆོས་ནང་ནེ་ཀི་ཡོན་ཏན། སློབ་སྦྱོང་འབད་ནིའི་ གནས་སྟངས་ བདེ་བ།", "marks": 4}, {"point": "དོན་ཚན་ ༣ - རྒས་ཏེ་ ལྷབ་མ་ཚུགས་ མི་ཚོར། སློབ་ཚེས་ཀྱི་ སྐབས་ གཞུང་ལུ་ བཀའ་དྲིན་ཞུ།", "marks": 4}, {"point": "ཚིག་སྒྱུར་ སྡེབ་སྦྱོར་ ངེས་བདེན།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'translation'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text typed by Claude from a scanned PDF (no text layer): compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'T1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'T1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 8.0, 1 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 5.0, 2 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 2.0, 3 from me_q where key = 'T1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '(New question) རྟ། ཟེར་མི་ཚིག་འདི་གི་ ཞེ་ས་འདི།', null, 'རྟ་ - ཆིབས། (ཆིབས་རྟ) (DDC Dzongkha-English Dictionary, p. 327)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'K2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གཟིམ།', false, 1), ('B', 'བཞེས།', false, 2), ('C', 'ཆིབས།', true, 3), ('D', 'ཞབས།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '(New question) སྨན་ཁང་ ________ སྨན་པ། ཟེར་བའི་ སྟོང་ས་ནང་ འབྲེལ་སྒྲ་ ངོ་མ་འདི།', null, 'སྨན་ཁང་ ང་ མཐའ་ཨིནམ་ལས་ གི་ འཇུག། (ག་ ང་ གི་མཐའ་ལུ་ གི - The Grammar of Dzongkha, p. 103)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'K3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གི', true, 1), ('B', 'ཀྱི', false, 2), ('C', 'གྱི', false, 3), ('D', 'འི', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '(New question) ཕམ་ ________ ཨ་ལུ་ཚུ་ལུ་ ལྟོ་བཟོ་སྟེ་བྱིན་ཡི། ཟེར་བའི་ སྟོང་ས་ནང་ བྱེད་སྒྲ་ ངོ་མ་འདི།', null, 'ཕམ་ མ་ མཐའ་ཨིནམ་ལས་ གྱིས་ འཇུག། (ན་ མ་ ར་ ལ་ གི་མཐའ་ལུ་ གྱིས - The Grammar of Dzongkha, p. 169)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'K4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གིས', false, 1), ('B', 'གྱིས', true, 2), ('C', 'ཡིས', false, 3), ('D', 'ཀྱིས', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K4';
commit;

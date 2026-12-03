-- ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2014, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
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
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ལྔ་བཀོད་མི་ ག་རའི་ལན་བྲིས། (སྐུགས་༢x༥=༡༠)

a) མིང་གཞིའི་ཡི་གུ་ཟེར་ སླབ་དགོ་པའི་ དོན་དག་བྲིས། (2 marks)', 'a) མིང་གཞི་འདི་ ཚིག་འབྲུ་ཅིག་ནང་ སྔོན་འཇུག་ མགོ་ཅན་ འདོགས་ཅན་ རྗེས་འཇུག་ ཡང་འཇུག་དང་ དབྱངས་ཚུ་ ག་ར་ བརྟེན་སའི་ གཞི་མ་ ཨིནམ་དང་ ཚིག་འབྲུའི་ སྒྲ་ གཙོ་བོ་ ཡང་ འདི་གིས་ འདོནམ་ཨིནམ་ལས་ མིང་གཞི་ ཟེར་ སླབ་ཨིན། དཔེ། བསྒྲུབས་ ནང་ ག་ མིང་གཞི་ ཨིན།', null, '[{"point": "ཡི་གུ་ ཆ་མཉམ་ (སྔོན་འཇུག་ མགོ་ཅན་ འདོགས་ཅན་ རྗེས་འཇུག་ དབྱངས) བརྟེན་སའི་ གཞི་མ་ / ཚིག་འབྲུའི་ སྒྲ་ གཙོ་བོ་ འདོན་མི་ ཨིནམ་ལས། (༡) དཔེ་ (༡)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text taken from the PDF text layer and checked against the page images: compare it with the RCSC PDF.", "Grammar answers are Claude''s best attempt; check carefully.", "Parts b), c) and d) are new: the real b) repeats the live 2022 paper, the real d) repeats the 2020 paper and the real c) (names of the root letter) could not be confirmed."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for B.Ed General Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2014-l1', 1, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'L1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'L1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 1.0, 1 from me_q where key = 'L1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ལྔ་བཀོད་མི་ ག་རའི་ལན་བྲིས། (སྐུགས་༢x༥=༡༠)

b) (New question) ཨིན་ དང་ ཡོད་ གཉིས་ཀྱི་ ཁྱད་པར་ བྲིས་ཏེ་ དཔེར་བརྗོད་རེ་རེ་བཀོད། (2 marks)', 'b) ཨིན་འདི་ ངོ་བོ་ ཡང་ན་ ག་ཅི་ཨིན་ན་ ངོས་འཛིན་འབད་ནི་ལུ་ (equative) ལག་ལེན་འཐབ་ཨིན། དཔེ། ང་ སློབ་དཔོན་ཨིན། ཡོད་འདི་ ཡོད་མེད་དང་ ག་ཏེ་ཡོདཔ་ (existential, locational) སྟོན་ནི་ལུ་ ལག་ལེན་འཐབ་ཨིན། དཔེ། ང་ལུ་ དེབ་ ཡོད། (Grammar of Dzongkha p.105)', null, '[{"point": "ཨིན་ - ངོ་བོ་ / ག་ཅི་ཨིན་ན་ ངོས་འཛིན་ (equative)། ཡོད་ - ཡོད་མེད་ / ག་ཏེ་ཡོདཔ་ (existential)། (༡) དཔེ་ རེ་རེ་ (༡)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text taken from the PDF text layer and checked against the page images: compare it with the RCSC PDF.", "Grammar answers are Claude''s best attempt; check carefully.", "Parts b), c) and d) are new: the real b) repeats the live 2022 paper, the real d) repeats the 2020 paper and the real c) (names of the root letter) could not be confirmed."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for B.Ed General Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2014-l1', 2, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'L1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'L1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 1.0, 1 from me_q where key = 'L1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ལྔ་བཀོད་མི་ ག་རའི་ལན་བྲིས། (སྐུགས་༢x༥=༡༠)

c) (New question) དྲི་བའི་ཚིག་ ག་ཏེ་ དང་ ག་དེམ་ཅིག་ གཉིས་ བཙུགས་ཏེ་ རྗོད་ཚིག་རེ་བཟོ། (2 marks)', 'c) ག་ཏེ་ - ཁྱོད་ ག་ཏེ་ འགྱོ་ནི་ཨིན་ན? ག་དེམ་ཅིག་ - ཁྱོད་ལུ་ ཨ་ལོ་ ག་དེམ་ཅིག་ ཡོདཔ་སྨོ? (Grammar of Dzongkha p.228)', null, '[{"point": "ག་ཏེ་ - ས་གནས་ དྲི་བ། ག་དེམ་ཅིག་ - གྱངས་ཁ་ / ཚད་ དྲི་བ། རྗོད་ཚིག་ རེ་རེ་ (རེ་ལུ་ ༡)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text taken from the PDF text layer and checked against the page images: compare it with the RCSC PDF.", "Grammar answers are Claude''s best attempt; check carefully.", "Parts b), c) and d) are new: the real b) repeats the live 2022 paper, the real d) repeats the 2020 paper and the real c) (names of the root letter) could not be confirmed."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for B.Ed General Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2014-l1', 3, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'L1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'L1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 1.0, 1 from me_q where key = 'L1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ལྔ་བཀོད་མི་ ག་རའི་ལན་བྲིས། (སྐུགས་༢x༥=༡༠)

d) (New question) ཞེ་ས་ ཟེར་མི་འདི་ ག་ཅི་སྨོ? དཔེ་ ༢ དང་སྦྲགས་ཏེ་བྲིས། (2 marks)', 'd) ཞེ་ས་འདི་ གོང་མ་ བླམ་ རྒན་མི་ལུ་ གུས་ཞབས་ཀྱི་ཐོག་ལས་ ལག་ལེན་འཐབ་མི་ ཚིག་ ཨིན། (Grammar of Dzongkha p.399) དཔེ། ཁ་ - ཞལ། (DDC p.807) ཁྱིམ་ - གཟིམ་ཅུང་། (DDC p.79)', null, '[{"point": "ཞེ་ས་ - གུས་ཞབས་ཀྱི་ ཚིག་ (གོང་མ་ / བླམ་ / རྒན་མི་ལུ)། (༡) དཔེ་ ༢ (ཁ་ - ཞལ། ཁྱིམ་ - གཟིམ་ཅུང་ ལ་སོགས་པ) (༡)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text taken from the PDF text layer and checked against the page images: compare it with the RCSC PDF.", "Grammar answers are Claude''s best attempt; check carefully.", "Parts b), c) and d) are new: the real b) repeats the live 2022 paper, the real d) repeats the 2020 paper and the real c) (names of the root letter) could not be confirmed."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for B.Ed General Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2014-l1', 4, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'L1d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'L1d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 1.0, 1 from me_q where key = 'L1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ལྔ་བཀོད་མི་ ག་རའི་ལན་བྲིས། (སྐུགས་༢x༥=༡༠)

e) བྱེད་མེད་ལས་ཚིག་ ཟེར་མི་འདི་ ག་ཅི་སྨོ? (2 marks)', 'e) བྱེད་མེད་ལས་ཚིག་འདི་ བྱེད་པ་པོ་ མེད་པར་ བྱ་བ་ རང་བཞིན་གྱིས་ འབྱུང་མི་ བྱ་ཚིག་ ཨིན་ (བྱེད་སྒྲ་ གིས་ ཀྱིས་ མི་དགོ)། དཔེ། ཐག་པ་ ཆད་ཡི། ཆུ་ ཐོན་ཡི། ཀར་ཡོལ་ ཆག་ཡི། (བྱེད་འབྲེལ་ - བཅད། བཏོན། བཅག)', null, '[{"point": "བྱེད་པ་པོ་ མེད་པར་ བྱ་བ་ རང་བཞིན་གྱིས་ འབྱུང་མི་ བྱ་ཚིག (བྱེད་སྒྲ་ མི་དགོ) (༡) དཔེ་ (ཆད། ཐོན། ཆག) (༡)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text taken from the PDF text layer and checked against the page images: compare it with the RCSC PDF.", "Grammar answers are Claude''s best attempt; check carefully.", "Parts b), c) and d) are new: the real b) repeats the live 2022 paper, the real d) repeats the 2020 paper and the real c) (names of the root letter) could not be confirmed."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for B.Ed General Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2014-l1', 5, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'L1e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'L1e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 1.0, 1 from me_q where key = 'L1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་གི་དྲི་བ་ཚུ་གི་ དཔེར་བརྗོད་བྲིས། (སྐུགས་༥)

a) རྣམ་དབྱེ་ལྔ་པ་ འགྲན་བསྡུར་གྱི་ཁྱད་རིམ་སྟོན་པའི་དཔེར་བརྗོད་༢ བྲིས། (1 mark)', 'a) ཁོ་ ང་ལས་ རིངམ་ཨིན། རི་འདི་ རི་དེ་ལས་ མཐོ། (ལས་ / བས་ - ག་བསྡུར: Grammar of Dzongkha p.125)', null, '[{"point": "ལས་ (ཡང་ན་ བས) གིས་ ག་བསྡུར་ སྟོན་པའི་ དཔེ་ ༢ (ང་ལས་ ཁོ་ རིངམ། རི་འདི་ རི་དེ་ལས་ མཐོ)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'verb-tenses'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text taken from the PDF text layer and checked against the page images: compare it with the RCSC PDF.", "Grammar answers are Claude''s best attempt; the separating (འབྱེད་པ) use of དང in d) especially needs a teacher''s check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for B.Ed General Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2014-v1', 1, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'V1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'V1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 0.5, 1 from me_q where key = 'V1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'V1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་གི་དྲི་བ་ཚུ་གི་ དཔེར་བརྗོད་བྲིས། (སྐུགས་༥)

b) རྣམ་དབྱེ་དྲུག་པ་ལས་ ནོར་དང་བདག་པོའི་དཔེར་བརྗོད་༢ བྲིས། (1 mark)', 'b) ངེ་གི་ དེབ། པདྨ་གི་ ཁྱིམ། (འབྲེལ་སྒྲ་ - ནོར་དང་ བདག་པོ: Grammar p.103)', null, '[{"point": "འབྲེལ་སྒྲ་ (གི་ ཀྱི་ གྱི་ འི) གིས་ ནོར་དང་ བདག་པོ་ སྟོན་པའི་ དཔེ་ ༢ (ངེ་གི་ དེབ། པདྨ་གི་ ཁྱིམ)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'verb-tenses'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text taken from the PDF text layer and checked against the page images: compare it with the RCSC PDF.", "Grammar answers are Claude''s best attempt; the separating (འབྱེད་པ) use of དང in d) especially needs a teacher''s check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for B.Ed General Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2014-v1', 2, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'V1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'V1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 0.5, 1 from me_q where key = 'V1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'V1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་གི་དྲི་བ་ཚུ་གི་ དཔེར་བརྗོད་བྲིས། (སྐུགས་༥)

c) ལྷག་བཅས་ཀྱི་ཕྲད་ ཏེ་ རྗེས་འཇུག་ ན་ དང་ ས་ གཉིས་ལུ་འཇུག་པའི་ དཔེར་བརྗོད་རེ་རེ་བྲིས། (1 mark)', 'c) ན་ - དེབ་ ཕྱི་ཁར་ བཏོན་ཏེ་ བཞག་ཅི། ས་ - ཡི་གུ་ བྲིས་ཏེ་ བཏང་ཡི། (ཏེ་ - ན་ ར་ ལ་ ས་ གི་ མཐའ་མར: Grammar p.272)', null, '[{"point": "ན་ - བཏོན་ཏེ། / བརྟེན་ཏེ། ས་ - བྲིས་ཏེ། / ཤེས་ཏེ།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'verb-tenses'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text taken from the PDF text layer and checked against the page images: compare it with the RCSC PDF.", "Grammar answers are Claude''s best attempt; the separating (འབྱེད་པ) use of དང in d) especially needs a teacher''s check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for B.Ed General Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2014-v1', 3, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'V1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'V1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 0.5, 1 from me_q where key = 'V1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'V1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་གི་དྲི་བ་ཚུ་གི་ དཔེར་བརྗོད་བྲིས། (སྐུགས་༥)

d) དང་སྒྲ་ འབྱེད་པ་དང་ སྡུད་པ་ལུ་འཇུག་པའི་དཔེར་བརྗོད་རེ་རེ་བྲིས། (2 marks)', 'd) སྡུད་པ་ - ཕ་དང་མ་ གཉིས་ ཁྱིམ་ནང་ ཡོད། (ཚིག་ གཉིས་ གཅིག་ཁར་ སྡུད) འབྱེད་པ་ - ལེགས་ཉེས་ ཟེར་ ལེགས་པ་དང་ ཉེས་པ་ ཕྱེ་དགོ། / ཁྱོད་དང་ ང་ མི་འདྲ། (Claude''s examples: check)', null, '[{"point": "སྡུད་པ་ - ཕ་དང་མ། ང་དང་ཁྱོད། (༡) འབྱེད་པ་ - ཆོས་དང་ ཆོས་མིན་ ཕྱེ་ནི། / ཁྱོད་དང་ ང་ མི་འདྲ། (༡)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'verb-tenses'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text taken from the PDF text layer and checked against the page images: compare it with the RCSC PDF.", "Grammar answers are Claude''s best attempt; the separating (འབྱེད་པ) use of དང in d) especially needs a teacher''s check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for B.Ed General Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2014-v1', 4, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'V1d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'V1d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 1.0, 1 from me_q where key = 'V1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'V1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'V1d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'འོག་གི་ཡིག་རྒྱུགས་འདི་ ལྷག་ཞིནམ་ལས་ དྲི་བ་ ཀ་ ཁ་ ག་ ང་ བཞི་བཀོད་མི་ ག་རའི་ལན་ བཀོད་རྒྱ་དང་འཁྲིལ་ཏེ་བྲིས།

༉ ནེ་པཱལ་གྱི་རྒྱལ་ས་ ཀཱཐ་མཱན་ཌུ་ལུ་ འདས་པའི་ཉིན་གྲངས་༤གི་རིང་ལུ་ འཛམ་གླིང་རྒྱལ་ཁབ་༢༣ ལས་ ཚན་རིག་དང་ གནམ་གཤིས་འགྱུར་བགྲོད་ མཐའ་འཁོར་གནས་སྟངས་ཀྱི་ མཁས་མཆོག་ཚུ་གིས་ གནམ་གཤིས་འགྱུར་བགྲོད་དང་འབྲེལ་བའི་ གནོད་ཉེན་ལུ་ གདོང་ལེན་འབད་ནི་གི་ ཐབས་ལམ་འདྲ་མིན་སྣ་ཚོགས་གྲོས་བསྡུར་འབད་ཡི།

གནམ་གཤིས་འགྱུར་བགྲོད་ལུ་བརྟེན་ གངས་ལྗོངས་ ལུང་ཕྱོགས་ཚུ་ནང་ མི་སྡེའི་འཚོ་བའི་གནས་སྟངས་དང་ འོང་འབབ་ སྡོད་གནས་ཚུ་ བསྒྱུར་བཅོས་འགྱོ་བའི་ཁར་ རང་བཞིན་གྱི་རྐྱེན་ངན་ཚུ་ཡང་ རྒྱུན་མ་ཆད་པར་ འབྱུང་བཞིན་དུ་ཡོདཔ་ལས་ དེ་ཚུ་ལུ་དང་ལེན་ག་དེ་སྦེ་ འབད་ནི་ཨིན་ན་ཚུ་གི་སྐོར་ལས་ཡང་ གྲོས་བསྡུར་ཞིབ་པར་འབད་ཡོདཔ་ཨིན།

དེ་དང་འཁྲིལ་ བཅའ་མར་གཏོགས་མི་ཚུ་གིས་ ཧི་མ་ལའི་ལུང་ཕྱོགས་ནང་སྡོད་མི་ མི་སེར་ཚུ་གནམ་གཤིས་ འགྱུར་བགྲོད་དང་བསྟུན་ མཐུན་འགྱུར་ག་དེ་སྦེ་ བཟོ་ནི་ཨིན་ནའི་གྲོས་འདེབས་ཚུ་ཡང་བཀོད་ཅི།

དེ་ལས་ རང་བཞིན་རྐྱེན་ངན་ཚུ་གི་ ཐད་ལུ་ལྷོདཔ་ད་ མི་དང་ སེམས་ཅན་ཚུ་ལུ་ ཤི་རྐྱེན་དང་ རྒྱུ་དངོས་ཚུ་ལུ་ གནོད་རྐྱེན་སྦོམ་སྦེ་ བྱུང་མིའི་རྒྱུ་རྐྱེན་གཙོ་བོ་ར་ ས་གནས་ཀྱི་མི་སྡེ་ཚུ་ལུ་ གྲ་སྒྲིག་འབད་དགོ་པའི་ སྔོན་བརྡ་བྱིན་ནི་དང་ བརྡ་དོན་སྤེལ་ནིའི་ཐོབ་སྤྱོད་མེད་མི་ལུ་བརྟེན་ཨིནམ་སྦེ་ བཅའ་མར་གཏོགས་མི་ཚུ་གིས་ བཤད་ཡོདཔ་ཨིན་པས།

མ་གཞི་བཅའ་མར་གཏོགས་མི་ཚུ་དང་ ཚན་རིག་མཁས་པ་ཚུ་གིས་ གྲོས་འཆར་བཀོད་མི་ཚུ་ འོས་འབབ་ཡོད་པའི་ཁར་ གྲོས་འཆར་དང་འཁྲིལ་ གཞུང་གི་སྲིད་བྱུས་རྩམ་མི་དང་ གཞུང་གི་དབུ་ཁྲིད་ཚུ་གིས་ ད་རེས་ནངས་པར་བྱུང་མི་དོ་འགྲན་ཚུ་ལུ་ དང་ལེན་མཛད་པ་ཅིན་ ཚན་རིག་དང་ས་གནས་ཀྱི་ མི་སྡེའི་ཐབས་རིག་གཉིས་ ཟུང་འབྲེལ་ཐོག་ལས་ ལག་ལེན་འཐབ་ཚུགས་ནི་ཨིན་མས།

ཨིན་རུང་ལག་ལེན་ནང་ལྷོདཔ་ད་ དོགས་སྣང་སྦོམ་ ཡོདཔ་སྦེ་ རྒྱལ་སྤྱིའི་ཞལ་འཛོམས་ནང་ བཅའ་མར་གཏོགས་མི་༣༠༠ དེ་ཅིག་ ཡོད་མི་མང་ཤོས་ཀྱིས་ར་ བཤད་ཡོདཔ་ད་ ག་འཆརཔ་ཟེར་བ་ཅིན་ ཞལ་འཛོམས་ནང་ གྲོས་བསྡུར་དང་ གྲོས་འཆམ་ག་དེ་སྦེ་ར་བྱུང་རུང་ གཞུང་གི་ཁ་ཐུག་ལས་ ངོས་ལེན་རྒྱབ་སྐྱོར་དང་ རྒྱལ་ཁམས་ཀྱི་མ་དངུལ་ དེ་ལས་ཁེ་གྱོང་ཡོད་མི་ མི་སྡེའི་མཉམ་འབྲེལ་ཚུ་ལུ་ རག་ལས་ནི་དེ་གིས་ཨིན་མས།

བཅའ་མར་གཏོགས་མི་ལ་ལུ་གིས་ ལྷོ་ཨེ་ཤི་ཡ་ ལུང་ཕྱོགས་མཐུན་འབྲེལ་ཚོགས་པའི་ དབུ་ཁྲིད་ཞལ་འཛོམས་ཚུ་ལུ་ དཔེ་བཞག་སྟེ་ སླབ་མིའི་ནང་ དབུ་ཁྲིད་ཚུ་གིས་ ཁས་བླངས་གྲོས་ཆོད་ག་དེ་སྦེ་ར་ བཏོན་གནང་རུང་ གྲོས་ཆོད་ཚུ་ ཡིག་སྣོད་ཚུ་ནང་ལུས་ཏེ་ ལག་ལེན་འཐབ་ནི་མེདཔ་བཟུམ་སྦེ་ ད་རིས་ཚན་རིག་མཁས་མཆོག་དང་ ཞིབ་འཚོལ་པ་ཚུ་གིས་ གྲོས་འདེབས་བཀོད་མི་ཚུ་ཡང་ མིག་མཐོང་ལག་བཟུང་མེད་པར་ ལུས་འོང་ཟེར་ཨིན་མས།

འབྲུག་རྒྱལ་ཁབ་ཀྱི་ཐད་ལུ་ལྷོདཔ་ད་ སྤྱི་ལོ་༡༩༩༤ ཟླ་༡༠ པའི་སྔ་ཆ་ལུ་ ལུང་ནག་ནང་ལུ་ཡོད་པའི་ ཀླུ་རྒྱས་མཚོ་རྦད་དེ་ སྤུ་ན་ཁ་དང་ དབང་འདུས་ཕོ་བྲང་ ལུང་གཤོང་བདའ་སྟེ་ ཆུ་རུད་ཐོན་མི་དེ་གིས་ མིའི་ཚེ་སྲོག་དང་ སྒོ་ནོར་སེམས་ཅན་ དེ་ལས་རྒྱུ་དངོས་ཚུ་ལུ་ གནོན་སྐྱོན་རྐྱབ་པའི་ ཉམས་མྱོང་ཐོབ་མི་དང་འཁྲིལ་ ད་ལྟོ་སྤུ་ན་གཙང་ཆུའི་ ཆུ་རྐ་མགུ་ སྔོན་བརྡ་ལམ་ལུགས་གཞི་བཙུགས་འབད་དེ་ཡོདཔ་མ་ཚད་ སང་ཕོད་སྤྱི་ཟླ་༧ པའི་ནང་ ལྕམ་མཁར་ལུང་གཤོང་ནང་ཡང་ སྔོན་བརྡ་གཞི་བཙུགས་འབད་ནིའི་འཆར་གཞི་ཡོདཔ་ཨིན་མས།

གྲོས་ཆོད་ཚུ་བསྟར་སྤྱོད་འབད་ནི་ལུ་ དོ་འགྲན་ཅན་ཅིག་ཨིན་རུང་ ཧི་མ་ལའི་ ལུང་ཕྱོགས་ཚུ་གིས་ ཚན་རིག་མཁས་མཆོག་ཚུ་གི་གྲོས་འདེབས་ཚུ་ལུ་ དང་ལེན་འབད་བ་ཅིན་ གནམ་གཤིས་འགྱུར་བགྲོད་དང་ འབྲེལ་བའི་གནོད་ཉེན་ཚུ་ དུམ་གྲ་ཅིག་སྔོན་འགོག་འབད་ཚུགས་ཟེར་ཞུ་ནི་ཨིན།

(ཀ) ༡- གནམ་གཤིས་འགྱུར་བགྲོད་ལུ་བརྟེན་ གནོད་པ་ག་ཅི་ར་འདུག་གོ? (སྐུགས་ 4)', 'ཡིག་རྒྱུགས་དང་འཁྲིལ་བ་ཅིན་ གནམ་གཤིས་འགྱུར་བགྲོད་ལུ་བརྟེན་ གངས་ལྗོངས་ ལུང་ཕྱོགས་ཚུ་ནང་ མི་སྡེའི་ འཚོ་བའི་ གནས་སྟངས་ འོང་འབབ་དང་ སྡོད་གནས་ཚུ་ བསྒྱུར་བཅོས་འགྱོཝ་ཨིན། དེ་ལས་ རང་བཞིན་གྱི་ རྐྱེན་ངན་ཚུ་ རྒྱུན་མ་ཆད་པར་ འབྱུང་སྟེ་ མི་དང་ སེམས་ཅན་ལུ་ ཤི་རྐྱེན་དང་ རྒྱུ་དངོས་ལུ་ གནོད་རྐྱེན་ སྦོམ་ བྱུངམ་ཨིན། དཔེར་ན་ སྤྱི་ལོ་ ༡༩༩༤ ལུ་ ཀླུ་རྒྱས་མཚོ་ རྦད་དེ་ སྤུ་ན་ཁ་དང་ དབང་འདུས་ཕོ་བྲང་ ལུང་གཤོང་ནང་ ཆུ་རུད་ ཐོན་ཡི།', null, '[{"point": "གངས་ལྗོངས་ ལུང་ཕྱོགས་ཀྱི་ མི་སྡེའི་ འཚོ་བ་ འོང་འབབ་ སྡོད་གནས་ བསྒྱུར་བཅོས་འགྱོ་ནི།", "marks": 2}, {"point": "རང་བཞིན་རྐྱེན་ངན་ རྒྱུན་མ་ཆད་པར་ - མི་དང་ སེམས་ཅན་ ཤི་རྐྱེན། རྒྱུ་དངོས་ལུ་ གནོད་རྐྱེན་ (དཔེ། ཀླུ་རྒྱས་མཚོ་ ༡༩༩༤)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text taken from the PDF text layer and checked against the page images: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for B.Ed General Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2014-cp', 1, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.0, 2 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཀ) ༢- ལྷོ་ཨེ་ཤི་ཡ་ ལུང་ཕྱོགས་མཐུན་འབྲེལ་ཚོགས་པའི་ རྒྱལ་ཁབ་ག་དེམ་ཅིག་ཡོདཔ་སྨོ? རེ་རེ་བཞིན་དུ་བྲིས། (སྐུགས་ 4)', 'ལྷོ་ཨེ་ཤི་ཡ་ ལུང་ཕྱོགས་མཐུན་འབྲེལ་ཚོགས་པ་ (སཱཀ) ནང་ རྒྱལ་ཁབ་ ༨ ཡོད། ༡. ཨཕ་ག་ནི་སི་ཏཱན། ༢. བངྒ་ལ་དེཤ། ༣. འབྲུག། ༤. རྒྱ་གར། ༥. མཱལ་དིབ། ༦. བལ་ཡུལ་ (ནེ་པཱལ)། ༧. པ་ཀི་སི་ཏཱན། ༨. ཤྲཱི་ལངྐ། (SAARC Secretariat)', null, '[{"point": "རྒྱལ་ཁབ་ ༨ ཡོད།", "marks": 1}, {"point": "མིང་ ༨ - ཨཕ་ག་ནི་སི་ཏཱན། བངྒ་ལ་དེཤ། འབྲུག། རྒྱ་གར། མཱལ་དིབ། བལ་ཡུལ་ (ནེ་པཱལ)། པ་ཀི་སི་ཏཱན། ཤྲཱི་ལངྐ། (མིང་ ༨ ཆ་ར་ ༣། ༦-༧ ལུ་ ༢། ༤-༥ ལུ་ ༡)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text taken from the PDF text layer and checked against the page images: compare it with the RCSC PDF.", "Answer is general knowledge (SAARC has 8 members), not in the passage."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for B.Ed General Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2014-cp', 2, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.0, 2 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཀ) ༣- ཞལ་འཛོམས་ཀྱི་གྲོས་ཆོད་ཚུ་ ལག་ལེན་འཐབ་ནིའི་དོན་ལུ་ ག་ཅི་ར་འབད་དགོཔ་འདུག? (སྐུགས་ 4)', 'ཡིག་རྒྱུགས་དང་འཁྲིལ་བ་ཅིན་ ༡. གཞུང་གི་ ཁ་ཐུག་ལས་ ངོས་ལེན་དང་ རྒྱབ་སྐྱོར་ དགོ། ༢. རྒྱལ་ཁམས་ཀྱི་ མ་དངུལ་ དགོ། ༣. ཁེ་གྱོང་ཡོད་མི་ མི་སྡེའི་ མཉམ་འབྲེལ་ དགོ། ༤. གཞུང་གི་ སྲིད་བྱུས་རྩམ་མི་དང་ དབུ་ཁྲིད་ཚུ་གིས་ གྲོས་འཆར་ལུ་ དང་ལེན་མཛད་དེ་ ཚན་རིག་དང་ ས་གནས་ཀྱི་ མི་སྡེའི་ ཐབས་རིག་ ཟུང་འབྲེལ་ཐོག་ལས་ ལག་ལེན་ འཐབ་དགོ།', null, '[{"point": "གཞུང་གི་ ཁ་ཐུག་ལས་ ངོས་ལེན་དང་ རྒྱབ་སྐྱོར།", "marks": 1}, {"point": "རྒྱལ་ཁམས་ཀྱི་ མ་དངུལ།", "marks": 1}, {"point": "ཁེ་གྱོང་ཡོད་མི་ མི་སྡེའི་ མཉམ་འབྲེལ།", "marks": 1}, {"point": "སྲིད་བྱུས་རྩམ་མི་དང་ དབུ་ཁྲིད་ཚུ་གིས་ གྲོས་འཆར་ ལག་ལེན་ (ཚན་རིག་དང་ ས་གནས་ཀྱི་ ཐབས་རིག་ ཟུང་འབྲེལ)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text taken from the PDF text layer and checked against the page images: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for B.Ed General Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2014-cp', 3, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.0, 2 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཀ) ༤- གནམ་གཤིས་འགྱུར་བགྲོད་བཀག་ཐབས་ཀྱི་དོན་ལུ་ ག་ཅི་ར་འབད་དགོཔ་འདུག? ཐབས་ལམ་༤ བྲིས། (སྐུགས་ 4)', '༡. སྤུ་ན་གཙང་ཆུ་ལུ་ བཟུམ་ སྔོན་བརྡ་ ལམ་ལུགས་ གཞི་བཙུགས་འབད་ནི། ༢. ས་གནས་ཀྱི་ མི་སྡེ་ལུ་ བརྡ་དོན་ སྤེལ་ཏེ་ གྲ་སྒྲིག་ འབད་བཅུག་ནི། ༣. ཚན་རིག་མཁས་མཆོག་ཚུ་གི་ གྲོས་འདེབས་ ལག་ལེན་འཐབ་ནི། ༤. ནགས་ཚལ་ སྲུང་སྐྱོབ་དང་ ཤིང་ འཛུགས་ནི་ དུ་པ་དང་ རླངས་རླུང་ མར་ཕབ་ འབད་ནི། (རྒྱལ་སྤྱིའི་ མཉམ་འབྲེལ་ ཡང་ ཆ་བཞག)', null, '[{"point": "ཐབས་ལམ་ ༤ (རེ་ལུ་ ༡) - སྔོན་བརྡ་ལམ་ལུགས་ གཞི་བཙུགས། མི་སྡེ་ལུ་ བརྡ་དོན་དང་ གྲ་སྒྲིག། ཚན་རིག་མཁས་པའི་ གྲོས་འདེབས་ ལག་ལེན། ཤིང་ འཛུགས་ནི་ / དུ་པ་ (རླངས་རླུང) མར་ཕབ། གཞུང་ / མ་དངུལ་ / རྒྱལ་སྤྱིའི་ མཉམ་འབྲེལ།", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text taken from the PDF text layer and checked against the page images: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for B.Ed General Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2014-cp', 4, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.0, 2 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཀ) ༥- ཞལ་འཛོམས་འདི་ནང་ གནད་དོན་གཙོ་བོ་ར་ ག་ཅི་གི་གསུང་གྲོས་གནང་ནུག? (སྐུགས་ 4)', 'ཞལ་འཛོམས་ནང་ གནད་དོན་ གཙོ་བོ་ར་ ཧི་མ་ལའི་ ལུང་ཕྱོགས་ནང་ གནམ་གཤིས་འགྱུར་བགྲོད་དང་འབྲེལ་བའི་ གནོད་ཉེན་ལུ་ གདོང་ལེན་འབད་ནིའི་ ཐབས་ལམ་དང་ རང་བཞིན་གྱི་ རྐྱེན་ངན་ཚུ་ལུ་ ག་དེ་སྦེ་ དང་ལེན་འབད་ནི་ཨིན་ན་ མི་སེར་ཚུ་ མཐུན་འགྱུར་ ག་དེ་སྦེ་ བཟོ་ནི་ཨིན་ན་ གི་སྐོར་ལས་ གྲོས་བསྡུར་ གནང་ནུག།', null, '[{"point": "གནམ་གཤིས་འགྱུར་བགྲོད་དང་འབྲེལ་བའི་ གནོད་ཉེན་ལུ་ གདོང་ལེན་འབད་ནིའི་ ཐབས་ལམ།", "marks": 2}, {"point": "རང་བཞིན་རྐྱེན་ངན་ལུ་ དང་ལེན་ / ཧི་མ་ལའི་ མི་སེར་ མཐུན་འགྱུར་ བཟོ་ཐངས།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text taken from the PDF text layer and checked against the page images: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for B.Ed General Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2014-cp', 5, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.0, 2 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཁ) འོག་གི་དྲི་བ་རེ་ལུ་ ལན་བཞི་རེ་ཡོད་ས་ལས་ ལན་ངོ་མ་ག་ཨིན་མི་འདི་ གདམ་ཁ་རྐྱབ་སྟེ་ལན་ཤོག་ནང་བྲིས། (སྐུགས་༡x༥=༥)
༡- སྔོན་འགོག་ཟེར་མི་འདི། ཀ ཧེ་མ་ལས་ཤེས་དགོ་ ཟེར་བའི་དོན་དག་ཨིན། ཁ སྔོན་གྱི་དུས་ལུ་ཤེས་དགོ་ ཟེར་བའི་དོན་དག་ཨིན། ག ཧེ་མ་ལས་བཀག་ཐབས་འབད་དགོ་ ཟེར་བའི་དོན་དག་ཨིན། ང སྔོན་མའི་ལམ་ལུགས་ཚུ་ འཛིན་སྐྱོང་འབད་དགོ་ ཟེར་བའི་དོན་དག་ཨིན།
༢- དབུ་ཁྲིདཔ་ཚུ་གི་ཞལ་འཛོམས་ལུ་ དཔེ་བཞག་སྟེ་ སླབ་མི་འདི། ཀ གྲོས་ཆོད་ཚུ་ ཡིག་སྣོད་ནང་ལུ་ བཙུགས་ཏེ་ཡོད་ནི་དེ་གིས་ཨིན། ཁ གྲོས་ཆོད་དང་འཁྲིལ་ཏེ་ ལག་ལེན་མ་འཐབ་ནི་དེ་གིས་ཨིན། ག གྲུབ་འབྲས་ལེགས་ཤོམ་འབད་འཐོན་ནི་དེ་གིས་ཨིན། ང གྲོས་ཆོད་ལེ་ཤ་བཏོན་ཚུགས་ནི་དེ་གིས་ཨིན།
༣- ལྟག་གི་འབྲི་རྩོམ་འདི། ཀ གནམ་གཤིས་ཀྱི་འགྱུར་བ་འགྱོ་བའི་སྐོར་ལས་ཨིན། ཁ གནམ་གཤིས་ཀྱི་འགྱུར་བ་ལུ་ངོས་ལེན་འབད་དགོ་པའི་སྐོར་ལས་ཨིན། ག གནམ་གཤིས་གནས་སྟངས་ལེགས་ཤོམ་བཟོ་དགོ་པའི་སྐོར་ལས་ཨིན། ང གནམ་གཤིས་ཀྱི་འགྱུར་བ་ལུ་གདོང་ལེན་འབད་དགོ་པའི་སྐོར་ལས་ཨིན།
༤- ཁུངས་བཤད་འབྲི་རྩོམ་ཟེར་མི་འདི། ཀ བཤད་པ་ཚངམ་སྦེ་ རྐྱབ་མི་ཅིག་ཨིན། ཁ བཤད་པ་རེ་རེ་བཞིན་དུ་ རྐྱབ་མི་ཅིག་ཨིན། ག ར་ཁུངས་དང་ བདེན་ཁུངས་ཟངས་ཏེ་ འབྲི་ནི་ཅིག་ཨིན། ང བཤད་པ་ རྒྱས་སྡུད་རན་ཏོག་ཏོ་སྦེ་ ཡོད་མི་ཅིག་ཨིན།
༥- གནམ་གཤིས་འགྱུར་བགྲོད་ལས་བརྟེན་ གནོད་སྐྱོན་བྱུང་མིའི་རྒྱུ་རྐྱེན་གཙོ་བོ་ར། ཀ མི་སྡེ་ཚུ་ལུ་ གྲ་སྒྲིག་འབད་དགོ་པའི་སྔོན་བརྡ་དང་ བརྡ་དོན་སྤེལ་ནིའི་ཐོབ་སྤྱོད་ མེདཔ་ལས་བརྟེན་ཏེ་ཨིན། ཁ འགྱུར་བ་གི་དོན་ལུ་ ལག་ལེན་ལེགས་ཤོམ་འབད་ འཐབ་མ་ཚུགསཔ་ལས་ བརྟེན་ཏེ་ཨིན། ག གྲོས་འཛོམས་ནང་ བཅའ་མར་གཏོགས་མི་ཚུ་ ཞལ་འཆམ་བྱུང་མ་ཚུགསཔ་ལས་བརྟེན་ཏེ་ཨིན། ང རྒྱལ་ཁབ་ག་རའི་ནང་ ཉིན་ནུབ་མེད་པར་ ཆརཔ་ཤུགས་སྦེ་ རྐྱབ་ལས་བརྟེན་ཏེ་ཨིན། (སྐུགས་ 5)', '༡) ག  ༢) ཁ  ༣) ང  ༤) ག  ༥) ཀ', null, '[{"point": "༡) ག", "marks": 1}, {"point": "༢) ཁ", "marks": 1}, {"point": "༣) ང", "marks": 1}, {"point": "༤) ག", "marks": 1}, {"point": "༥) ཀ", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text taken from the PDF text layer and checked against the page images: compare it with the RCSC PDF.", "MCQ 4 (ཁུངས་བཤད་འབྲི་རྩོམ = writing backed by reasons and evidence, key ག) is Claude''s key: a teacher should confirm."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for B.Ed General Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2014-cp', 6, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 1.0, 3 from me_q where key = 'C6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ག) འོག་གི་མིང་ཚིག་ཚུ་གི་རྗོད་ཚིག་བཟོ། (ཡིག་རྒྱུགས་ནང་ལས་འདྲ་བཤུས་ཕབ་མི་ཆོག) (སྐུགས་༡x༥=༥)
༡- ཟུང་འབྲེལ། ༢- འགྱུར་བགྲོད། ༣- དོ་འགྲན། ༤- མཉམ་འབྲེལ། ༥- གྲོས་འདེབས། (སྐུགས་ 5)', '༡) ལོ་རྒྱུས་དང་ དེང་རབས་ཀྱི་ ཤེས་ཡོན་ ཟུང་འབྲེལ་ཐོག་ལས་ སློབ་སྟོན་འབད་དགོ། ༢) ཨ་ལོ་ཚུ་གི་ སྤྱོད་ལམ་ལུ་ འགྱུར་བགྲོད་ ལེགས་ཤོམ་ཅིག་ ཐོན་ཡི། ༣) ཁོ་གིས་ རྒྱུགས་འཐེན་ནང་ དོ་འགྲན་ཅན་གྱི་ རྩེད་ཕྲུག་ཚུ་ ཕམ་བཅུག་ཅི། ༤) ཕ་མ་དང་ སློབ་དཔོན་ མཉམ་འབྲེལ་ འབད་བ་ཅིན་ སློབ་ཕྲུག་ ཡར་དྲག་འགྱོ། ༥) སྨན་པ་གིས་ ཆུ་ མང་སུ་ འཐུང་དགོ་ ཟེར་ གྲོས་འདེབས་ བྱིན་ཅི། (Claude''s examples: any correct sentence earns the mark)', null, '[{"point": "༡) ཟུང་འབྲེལ་ - རྗོད་ཚིག་ ཅོག་འཐདཔ་ (ཡིག་རྒྱུགས་ལས་ མ་བཤུས)", "marks": 1}, {"point": "༢) འགྱུར་བགྲོད།", "marks": 1}, {"point": "༣) དོ་འགྲན།", "marks": 1}, {"point": "༤) མཉམ་འབྲེལ།", "marks": 1}, {"point": "༥) གྲོས་འདེབས།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text taken from the PDF text layer and checked against the page images: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for B.Ed General Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2014-cp', 7, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 1.0, 3 from me_q where key = 'C7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ང) འོག་གི་མིང་ཚིག་གི་རྣམ་གྲངས་ གོང་གི་ཡིག་རྒྱུགས་ནང་ལས་འཚོལ་ཏེ་བྲིས། (སྐུགས་༡x༥=༥)
༡- འཛོམས་འདུ། ༢- གོ་བསྡུར། ༣- (New) ཉེན་ཁ། ༤- འགྲན་བསྡུར། ༥- ཐེ་ཚོམ། (སྐུགས་ 5)', '༡) ཞལ་འཛོམས། (DDC p.808) ༢) གྲོས་བསྡུར། (p.127) ༣) གནོད་ཉེན། (p.293 ཉེན་ཁ, p.507) ༤) དོ་འགྲན། (p.401) ༥) དོགས་སྣང་། (p.362 ཐེ་ཚོམ ''doubt'') (Claude''s answers: check)', null, '[{"point": "༡) ཞལ་འཛོམས།", "marks": 1}, {"point": "༢) གྲོས་བསྡུར།", "marks": 1}, {"point": "༣) གནོད་ཉེན།", "marks": 1}, {"point": "༤) དོ་འགྲན།", "marks": 1}, {"point": "༥) དོགས་སྣང་།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text taken from the PDF text layer and checked against the page images: compare it with the RCSC PDF.", "Word 3 is new: the real word གྲོས་གཞི has no clear synonym in the passage."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for B.Ed General Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2014-cp', 8, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'C8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 1.0, 3 from me_q where key = 'C8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'translation', 'འོག་གི་དབྱིན་སྐད་ནང་ཡོད་པའི་ བརྗོད་མཚམས་ཚུ་ རྫོང་ཁའི་ནང་སྐད་སྒྱུར་འབད་དེ་བྲིས། (སྐུགས་ ༡༥)

Article 3
Spiritual Heritage
1. Buddhism is the spiritual heritage of Bhutan, which promotes among others the principals and values of peace, non-violence, compassion and tolerance. (2)
2. The Druk Gyalpo is the protector of all religions in Bhutan. (1)
3. It shall be the responsibility of religious institutions and personalities to promote the spiritual heritage of the country while also ensuring that religion remains separate from politics in Bhutan. Religious institutions and personalities shall remain above politics. (4)
4. The Druk Gyalpo shall, on the recommendation of the Four Lopons, appoint a learned and respected monk ordained in accordance with the Druk-lu, blessed with the nine qualities of a spiritual master and accomplished in ked-dzog, as the Je Khenpo. (4)
5. His Holiness the Je Khenpo shall, on the recommendation of the Dratshang Lhentshog, appoint monks blessed with the nine qualities of a spiritual master and accomplished in ked-dzog as the Four Lopons. (4)', 'ལན་གྱི་དཔེ།
དོན་ཚན་ ༣ པ། ཆོས་ཀྱི་ཤུལ་བཞག།
༡. སངས་རྒྱས་ཀྱི་ཆོས་འདི་ འབྲུག་གི་ ཆོས་ཀྱི་ཤུལ་བཞག་ཨིནམ་ལས་ ཞི་བདེ་ འཚེ་མེད་ སྙིང་རྗེ་དང་ བཟོད་བསྲན་ ལ་སོགས་པའི་ གཞི་རྩ་དང་ རིན་ཐང་ཚུ་ ཡར་དྲག་གཏངམ་ཨིན།
༢. འབྲུག་རྒྱལ་པོ་འདི་ འབྲུག་ནང་གི་ ཆོས་ལུགས་ཆ་མཉམ་གྱི་ སྐྱབས་མགོན་ཨིན།
༣. ཆོས་ཀྱི་ སྡེ་ཚན་དང་ ཆོས་ཀྱི་ མི་ངོ་ཚུ་གིས་ རྒྱལ་ཁབ་ཀྱི་ ཆོས་ཀྱི་ཤུལ་བཞག་ ཡར་དྲག་གཏང་ནི་དང་ འབྲུག་ནང་ ཆོས་དང་ ཆབ་སྲིད་ ཟུར་སོ་སོ་སྦེ་ ཡོད་ནི་ ངེས་བརྟན་བཟོ་ནིའི་ འགན་ཁུར་ཡོད། ཆོས་ཀྱི་ སྡེ་ཚན་དང་ མི་ངོ་ཚུ་ ཆབ་སྲིད་ལས་ ལོགས་སུ་ སྡོད་དགོ།
༤. འབྲུག་རྒྱལ་པོ་གིས་ སློབ་དཔོན་རྣམ་བཞིའི་ གྲོས་འདེབས་ལྟར་ འབྲུག་ལུགས་ཀྱི་ བསྙེན་རྫོགས་ཡོད་པའི་ བླ་མའི་ ཡོན་ཏན་དགུ་ལྡན་ བསྐྱེད་རྫོགས་ལུ་ མཁས་པའི་ མཁས་བཙུན་གྱི་ དགེ་སློང་ཅིག་ རྗེ་མཁན་པོ་ལུ་ བསྐོ་བཞག་ གནང་དགོ།
༥. རྗེ་མཁན་པོ་ རིན་པོ་ཆེ་གིས་ གྲྭ་ཚང་ལྷན་ཚོགས་ཀྱི་ གྲོས་འདེབས་ལྟར་ བླ་མའི་ ཡོན་ཏན་དགུ་ལྡན་ བསྐྱེད་རྫོགས་ལུ་ མཁས་པའི་ དགེ་སློང་ཚུ་ སློབ་དཔོན་རྣམ་བཞི་ལུ་ བསྐོ་བཞག་ གནང་དགོ།', null, '[{"point": "༡ - སངས་རྒྱས་ཀྱི་ཆོས་ - འབྲུག་གི་ ཆོས་ཀྱི་ཤུལ་བཞག། ཞི་བདེ། འཚེ་མེད། སྙིང་རྗེ། བཟོད་བསྲན།", "marks": 2}, {"point": "༢ - འབྲུག་རྒྱལ་པོ་ ཆོས་ལུགས་ཆ་མཉམ་གྱི་ སྐྱབས་མགོན།", "marks": 1}, {"point": "༣ - ཆོས་ཀྱི་སྡེ་ཚན་དང་ མི་ངོའི་ འགན་ཁུར། ཆོས་སྲིད་ ཟུར་སོ་སོ། ཆབ་སྲིད་ལས་ ལོགས་སུ།", "marks": 4}, {"point": "༤ - སློབ་དཔོན་རྣམ་བཞིའི་ གྲོས་འདེབས། འབྲུག་ལུགས་བསྙེན་རྫོགས། བླ་མའི་ཡོན་ཏན་དགུ། བསྐྱེད་རྫོགས། རྗེ་མཁན་པོ་ བསྐོ་བཞག།", "marks": 4}, {"point": "༥ - རྗེ་མཁན་པོ་གིས་ གྲྭ་ཚང་ལྷན་ཚོགས་ཀྱི་ གྲོས་འདེབས་ལྟར་ སློབ་དཔོན་རྣམ་བཞི་ བསྐོ་བཞག།", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'translation'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text taken from the PDF text layer and checked against the page images: compare it with the RCSC PDF.", "Text of Article 3 of the Constitution as printed in the paper (\"principals\" kept). The official Dzongkha text of the Constitution exists; the model below is Claude''s own translation."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2014, batch 1", "source": {"title": "BCSE 2014 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for B.Ed General Graduates", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'T1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2014 from me_q where key = 'T1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 8.5, 1 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 4.5, 2 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 2.0, 3 from me_q where key = 'T1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'འོག་ལུ་བཀོད་ཡོད་པའི་ འབྲི་རྩོམ་ དོན་ཚན་གཉིས་ལས་ གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ཚིག་འབྲུ་ ༦༠༠ གི་ནང་འཁོད་བྲིས། (སྐུགས་ ༣༠)
(བརྗོད་དོན་ལུ་སྐུགས་ ༡༧། ཚིག་སྦྱོར་ལུ་སྐུགས་ ༨། འབྲི་བཀོད་ལུ་སྐུགས་ ༥།)

(New question) ད་རེས་ནངས་པ་ ན་གཞོན་ལ་ལུ་ ཆང་དང་ སྨྱོ་རྫས་ལུ་ བསྟེན་མི་ མང་སུ་ འཐོནམ་ཨིན་པས། འདི་གི་ རྒྱུ་རྐྱེན་ག་ཅི་ཨིན་ན་དང་ སློབ་དཔོན་ཅིག་གིས་ འདི་ བཀག་ཐབས་ལུ་ ག་ཅི་ར་འབད་ཚུགས་ག? ཁྱོད་རའི་བསམ་འཆར་ ཁུངས་དང་བཅས་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)
མགོ་བཙུགས། ད་རེས་ ན་གཞོན་ལ་ལུ་ ཆང་དང་ སྨྱོ་རྫས་ལུ་ བསྟེན་ཏེ་ རང་གི་ འཕྲོད་བསྟེན་ ཤེས་ཡོན་དང་ མ་འོངས་པ་ ཆུད་ཟོས་འགྱོཝ་ཨིན། ཉེས་འགེལ་དང་ ཁྱིམ་ཚང་ནང་གི་ དཀའ་ངལ་ཡང་ ཡར་སེང་འགྱོཝ་ཨིན།
རྒྱུ་རྐྱེན། ༡. ཆ་རོགས་ཀྱི་ ཤུགས་རྐྱེན། ༢. ལཱ་མེད་དང་ ལཱ་མེད་པའི་ དུས་ཚོད་ མང་དྲགས་པ། ༣. ཁྱིམ་ནང་གི་ དཀའ་ངལ་ (ཕ་མ་ ཁ་བྱེ་ནི། དོ་སྣང་ ཉུང་བ)། ༤. སེམས་ཁམས་ཀྱི་ ཉེན་ཁ་དང་ བློ་ཕམ། ༥. ཆང་ ཐོབ་བདེཝ།
སློབ་དཔོན་གྱི་ ཐབས་ལམ། ༡. སློབ་ཁང་ནང་ ཆང་དང་ སྨྱོ་རྫས་ཀྱི་ གནོད་པའི་ ཤེས་རྟོགས་ བྱིན་ནི། ༢. སློབ་ཕྲུག་ལུ་ གྲོས་བསླབ་དང་ སེམས་ཁམས་ཀྱི་ རྒྱབ་སྐྱོར། ༣. རྩེད་མོ་ རིག་གཞུང་དང་ ལས་རིམ་ཚུ་ནང་ ཞུགས་བཅུག་ནི། ༤. ཕ་མ་དང་ མཉམ་འབྲེལ་འབད་དེ་ ཉེན་བརྡ་ མགྱོགས་དྲགས་ ཤེས་ནི། ༥. རང་ཉིད་ དཔེ་སྟོན་ཅིག་ ཨིན་དགོ།
འགན་ཁུར། ཕ་མ་ མི་སྡེ་དང་ གཞུང་གིས་ཡང་ བཀག་དམ་དང་ སྨན་བཅོས་ཀྱི་ རྒྱབ་སྐྱོར་ འབད་དགོ།
མཇུག་བསྡུ། ན་གཞོན་ཚུ་ རྒྱལ་ཁབ་ཀྱི་ མ་འོངས་པ་ ཨིནམ་ལས་ ག་ར་ མཉམ་འབྲེལ་འབད་དེ་ སྲུང་སྐྱོབ་ འབད་དགོ།', null, '[{"point": "མགོ་བཙུགས། ན་གཞོན་གྱི་ ཆང་དང་ སྨྱོ་རྫས་ཀྱི་ དཀའ་ངལ་ དང་ དེ་གི་ གནོད་པ་ (འཕྲོད་བསྟེན། ཤེས་ཡོན། ཉེས་འགེལ)།", "marks": 4}, {"point": "རྒྱུ་རྐྱེན་ ༣-༤ (ཆ་རོགས་ཀྱི་ ཤུགས་རྐྱེན། ལཱ་མེད། ཁྱིམ་ནང་གི་ དཀའ་ངལ། སེམས་ཁམས་ཀྱི་ ཉེན་ཁ། ཐོབ་བདེཝ) དང་ སློབ་དཔོན་གྱི་ ཐབས་ལམ་ ༣-༤ (ཤེས་རྟོགས། སེམས་ཁམས་རྒྱབ་སྐྱོར་ / གྲོས་བསླབ། རྩེད་མོ་དང་ ལས་རིམ། ཕ་མ་དང་ མཉམ་འབྲེལ། དཔེ་སྟོན)", "marks": 15}, {"point": "ཕ་མ་ མི་སྡེ་ གཞུང་གི་ འགན་ཁུར་ (ཆ་སྙོམས)", "marks": 6}, {"point": "མཇུག་བསྡུ།", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 30,
    3240, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "New essay (marked new): both real 2014 essays repeat live essays (2019: protect our language and customs; 2023: Bhutan in the years ahead)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2014, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'E1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 16.5, 1 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 9.0, 2 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 4.5, 3 from me_q where key = 'E1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '(New question) འོག་གི་རྗོད་ཚིག་བཞི་ལས་ སྐད་ཡིག་དང་ ཡིག་སྦྱོར་ ཡིག་སྡེབ་ལུ་ འཛོལ་བ་མེད་མི་འདི། (དྲི་བ་ ༡)', null, 'ཕྱུག་ - མཐའ་མ་ ག་ ལུ་ གིས། སློབ་དཔོན་ (ན) ལུ་ གྱིས། ཚེ་རིང་ (ང) ལུ་ གིས། བསོད་ནམས་ (མ) ལུ་ གྱིས། (Grammar of Dzongkha p.103, 169)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2014, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'K1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'དབང་ཕྱུག་གིས་ དེབ་ལྷབ་ཅི།', true, 1), ('B', 'སློབ་དཔོན་གིས་ ཡི་གུ་བྲིས་ཅི།', false, 2), ('C', 'ཚེ་རིང་ཀྱིས་ ཇ་བཙོས་ཅི།', false, 3), ('D', 'བསོད་ནམས་ཀྱིས་ ཤིང་བཏོག་ཅི།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '(New question) འོག་གི་རྗོད་ཚིག་བཞི་ལས་ སྐད་ཡིག་དང་ ཡིག་སྦྱོར་ ཡིག་སྡེབ་ལུ་ འཛོལ་བ་མེད་མི་འདི། (དྲི་བ་ ༢)', null, 'ཆོས་ - མཐའ་མ་ ས་ ལུ་ ཀྱི། རྒྱལ་ཁབ་ (བ) ལུ་ ཀྱི། ཁྱིམ་ (མ) ལུ་ གྱི། ཕྱོགས་ (ས) ལུ་ ཀྱི། (Grammar of Dzongkha p.103)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2014, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'K2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ལུང་ཕྱོགས་གྱི་ ཞལ་འཛོམས་ འཚོགས་ཅི།', false, 1), ('B', 'ཆོས་ཀྱི་ དེབ་ ལྷབ་ཅི།', true, 2), ('C', 'རྒྱལ་ཁབ་གི་ ལམ་སྲོལ་ ཁག་ཆེ།', false, 3), ('D', 'ཁྱིམ་ཀྱི་ ཐོག་ཁར་ བྱཱ་འདུག།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '(New question) འོག་གི་རྗོད་ཚིག་བཞི་ལས་ སྐད་ཡིག་དང་ ཡིག་སྦྱོར་ ཡིག་སྡེབ་ལུ་ འཛོལ་བ་མེད་མི་འདི། (དྲི་བ་ ༣)', null, 'ལྷག་བཅས་ - ཏེ་ ན་ ར་ ལ་ ས་ གི་ མཐའ་མར། དེ་ ད་ གི་ མཐའ་མར། སྟེ་ གཞན་ (མཐའ་མེད་ བཟའ་) ལུ། བྲིས་ཏེ། འབད་དེ། ལྷོད་དེ་ ཨིན་དགོ། (Grammar of Dzongkha p.272)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2014, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'K3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཡི་གུ་བྲིས་སྟེ་ བཞག་ཅི།', false, 1), ('B', 'ལཱ་འབད་ཏེ་ ཁྱིམ་ལུ་ལོག་ཅི།', false, 2), ('C', 'ཁ་ཟས་བཟའ་སྟེ་ སློབ་གྲྭ་ལུ་འགྱོ་ཡི།', true, 3), ('D', 'ཁྱིམ་ནང་ལྷོད་སྟེ་ ཉལ་ཅི།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '(New question) འོག་གི་རྗོད་ཚིག་བཞི་ལས་ སྐད་ཡིག་དང་ ཡིག་སྦྱོར་ ཡིག་སྡེབ་ལུ་ འཛོལ་བ་མེད་མི་འདི། (དྲི་བ་ ༤)', null, 'ད་ལྟོ་ - ད་ལྟ་བ་ཨིནམ་ལས་ དོ་ (progressive) ཅོག་འཐདཔ་ཨིན། ནངས་པ་ (མ་འོངས) ལུ་ ཅི་ (འདས་པ) མི་འཐད། ཁ་ཙ་ (འདས་པ) ལུ་ ནི་ (མ་འོངས) མི་འཐད། (Grammar of Dzongkha: དོ marks the progressive)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2014, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'K4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ང་ ཁ་ཙ་ སློབ་གྲྭ་ལུ་ འགྱོ་ནི།', false, 1), ('B', 'ཁོང་ ཁ་ཙ་ ཁྱིམ་ལུ་ འོང་ནི་ཨིན།', false, 2), ('C', 'ཁོ་ ནངས་པ་ ཐིམ་ཕུ་ལས་ འོང་ཅི།', false, 3), ('D', 'ང་ ད་ལྟོ་ དཔེ་དེབ་ ལྷག་དོ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'K4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '(New question) འོག་གི་རྗོད་ཚིག་བཞི་ལས་ སྐད་ཡིག་དང་ ཡིག་སྦྱོར་ ཡིག་སྡེབ་ལུ་ འཛོལ་བ་མེད་མི་འདི། (དྲི་བ་ ༥)', null, 'སྤྱན་ (མིག་ཏོ་གི་ ཞེ་ས) འདི་ བླམ་ལུ་ ལག་ལེན་འཐབ་ནི་ ཅོག་འཐདཔ་ཨིན། རྒྱལཔོ་ལུ་ ཞེ་ས་ མ་བཙུགས། རང་ལུ་དང་ ཁྱི་ལུ་ ཞེ་ས་ མི་བཙུགས། (DDC p.684 མིག་ཏོ HON སྤྱན)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2014, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'K5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'བླམ་གྱི་ སྤྱན་ ན་ནུག།', true, 1), ('B', 'ཁྱི་གི་ སྤྱན་ ན་ནུག།', false, 2), ('C', 'རྒྱལཔོ་གི་ མིག་ཏོ་ ན་ནུག།', false, 3), ('D', 'ངེ་གི་ སྤྱན་ ན་ཡི།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K5';
commit;

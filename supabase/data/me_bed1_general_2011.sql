-- ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2011, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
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

ཁྱོད་ཀྱིས་ སློབ་དཔོན་གྱི་ལཱ་གཡོག་འདི་ ག་ཅི་འབད་གདམ་ཁ་རྐྱབ་ཅི་ག་ རྒྱུ་མཚན་ཁ་གསལ་བཀོད་དེ་ འབྲི་རྩོམ་ཅིག་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)
མགོ་བཙུགས། སློབ་དཔོན་གྱི་ ལཱ་གཡོག་འདི་ མི་སེར་ ལེགས་ཤོམ་ བཟོ་མི་ ལཱ་ཨིན། ང་གིས་ ལཱ་གཡོག་ མང་རབས་ཅིག་ནང་ལས་ སློབ་དཔོན་གྱི་ ལཱ་ གདམ་ཁ་ རྐྱབ་ཅི།
རྒྱུ་མཚན། ༡. ང་ ཨ་ལོ་ཚུ་དང་ ལཱ་འབད་ནི་ལུ་ དགའཝ་ཨིན། ༢. ང་ལུ་ ཤེས་ཡོན་ཡོད་མི་ གཞན་ལུ་ སྤེལ་ཏེ་ ཕན་ཐོགས་ བཏོན་ནི། ༣. ང་བཅས་ཀྱི་ རྒྱལ་ཁབ་ཀྱི་ མ་འོངས་པ་ ན་གཞོན་ཚུ་ཨིནམ་ལས་ ཁོང་ མི་ ལེགས་ཤོམ་ བཟོ་ནི་འདི་ རྒྱལ་ཁབ་ལུ་ ཞབས་ཏོག་ ཆེ་ཤོས་ཨིན། ༤. སློབ་དཔོན་གྱིས་ ཁྱིམ་ཚང་དང་ མི་སྡེ་ལུ་ དཔེ་སྟོན་ འབདཝ་ཨིན།
དཀའ་ངལ། སློབ་དཔོན་གྱི་ ལཱ་ ལྕི་ཞིང་ ས་གནས་ ཐག་རིང་ལུ་ སྡོད་དགོཔ་ཡོད་རུང་ ཨ་ལོ་ཚུ་ ཡར་རྒྱས་ འགྱོཝ་ མཐོང་པའི་ སེམས་ཀྱི་ དགའ་ཚོར་འདི་ ལཱ་གཡོག་ གཞན་ནང་ མེད།
མཇུག་བསྡུ། དེ་འབདཝ་ལས་ ང་གིས་ སློབ་དཔོན་གྱི་ ལཱ་ གདམ་ཁ་ རྐྱབ་ཅི། ང་ ཨ་ལོ་ཚུ་གི་ དཔེ་སྟོན་ སློབ་དཔོན་ ལེགས་ཤོམ་ཅིག་ འབད་ནི་ཨིན།', null, '[{"point": "མགོ་བཙུགས། སློབ་དཔོན་གྱི་ ལཱ་གཡོག་འདི་ ག་ཅི་ཨིན་ན་ དང་ ཁྱོད་ཀྱིས་ གདམ་ཁ་ རྐྱབ་མི་ ངོས་འཛིན།", "marks": 5}, {"point": "རང་གི་ རྒྱུ་མཚན་ (ཨ་ལོ་ཚུ་ལུ་ དགའ་ཚོར། ཤེས་ཡོན་ སྤེལ་ནིའི་ སྤྲོ་བ། མི་སེར་ ལེགས་ཤོམ་ བཟོ་ནི། རྒྱལ་ཁབ་ལུ་ ཞབས་ཏོག) དཔེ་དང་བཅས།", "marks": 10}, {"point": "སློབ་དཔོན་གྱི་ ལཱ་ལུ་ དཀའ་ངལ་ཡོད་རུང་ (ལཱ་ ལྕི། ས་གནས་ ཐག་རིང) གདམ་ཁ་ རྐྱབ་མི་ རྒྱུ་མཚན་ དང་ ཁྱོད་ཀྱི་ ཐག་བཅད།", "marks": 8}, {"point": "མཇུག་བསྡུ། སློབ་དཔོན་ ལེགས་ཤོམ་ཅིག་ འབད་ནིའི་ དམིགས་ཡུལ།", "marks": 7}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Text taken from the RCSC PDF text layer and checked against the page images (stray spaces removed)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for General B.Ed Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'E1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'E1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 16.5, 1 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 9.0, 2 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 4.5, 3 from me_q where key = 'E1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'འོག་ལུ་བཀོད་ཡོད་པའི་ འབྲི་རྩོམ་ དོན་ཚན་གཉིས་ལས་ གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ཚིག་འབྲུ་ ༦༠༠ གི་ནང་འཁོད་བྲིས། (སྐུགས་ ༣༠)
(བརྗོད་དོན་ལུ་སྐུགས་ ༡༧། ཚིག་སྦྱོར་ལུ་སྐུགས་ ༨། འབྲི་བཀོད་ལུ་སྐུགས་ ༥།)

སློབ་ཕྲུག་ཚུ་ལུ་ སྤུས་ཚད་ལྡན་པའི་ ཤེས་ཡོན་བྱིན་དགོ་པ་ཅིན་ ཐབས་ཤེས་ག་ཅི་ར་ལག་ལེན་འཐབ་སྟེ་ སློབ་སྟོན་འབད་དགོཔ་སྨོ?', 'ལན་གྱི་དཔེ་ (outline)
མགོ་བཙུགས། སྤུས་ཚད་ལྡན་པའི་ ཤེས་ཡོན་ཟེར་མི་འདི་ སློབ་ཕྲུག་ཚུ་གིས་ ལྷབ་མི་འདི་ གོ་བ་ ལེགས་ཤོམ་ལེན་ཏེ་ མི་ཚེ་ནང་ ལག་ལེན་ འཐབ་ཚུགས་པའི་ ཤེས་ཡོན་ཨིན།
ཐབས་ཤེས། ༡. སློབ་ཕྲུག་ གཙོ་བོར་ བཏོན་པའི་ སློབ་སྟོན་ - དྲི་བ་ བཀོད་ གྲོས་བསྡུར་ སྡེ་ཚན་གྱི་ ལཱ། ༢. ལག་ལེན་ དང་ དཔེ་ཚད་ཀྱི་ ཐོག་ལས་ སློབ་སྟོན། ༣. ཨ་ལོ་ རེ་རེ་གི་ ཤེས་ཚད་ ལུ་ བལྟ་སྟེ་ ཐབས་ཤེས་ མི་འདྲཝ་ ལག་ལེན། ༤. ཅ་ཆས་ དང་ བརྒྱུད་འཕྲིན་ (ICT) ལག་ལེན། ༥. རྒྱུན་ཆད་མེད་པར་ བརྟག་དཔྱད་ འབད་དེ་ ལོག་ ལམ་སྟོན་ བྱིན་ནི།
སློབ་དཔོན། སློབ་དཔོན་ཚུ་གིས་ རང་གི་ ཤེས་ཡོན་ ཡར་དྲག་ གཏང་ནི། སྤྱོད་ལམ་ཐོག་ལས་ དཔེ་སྟོན། ཕམ་དང་ མཐུན་འབྲེལ་ ལེགས་ཤོམ།
མཇུག་བསྡུ། ཐབས་ཤེས་ འདི་ཚུ་ ལག་ལེན་ འཐབ་པ་ཅིན་ སློབ་ཕྲུག་ཚུ་ལུ་ སྤུས་ཚད་ལྡན་པའི་ ཤེས་ཡོན་ ཐོབ་འོང་།', null, '[{"point": "མགོ་བཙུགས། སྤུས་ཚད་ལྡན་པའི་ ཤེས་ཡོན་གྱི་ གོ་དོན།", "marks": 5}, {"point": "ཐབས་ཤེས་ ༣-༤ (སློབ་ཕྲུག་ གཙོ་བོར་ བཏོན་པའི་ སློབ་སྟོན། ལག་ལེན་ / ལཱ་ཡུན། སྡེ་ཚན་ནང་ ལཱ། ཅ་ཆས་ / བརྒྱུད་འཕྲིན་ ལག་ལེན། ཨ་ལོ་ རེ་རེ་གི་ ཁྱད་པར་ལུ་ བལྟ་སྟེ་ སློབ་སྟོན། བརྟག་དཔྱད་ དང་ བསྐྱར་ཞིབ)", "marks": 14}, {"point": "སློབ་དཔོན་གྱི་ ཤེས་ཡོན་ ཡར་དྲག། ཕམ་དང་ མཐུན་འབྲེལ། སྤྱོད་ལམ་ དཔེ་སྟོན།", "marks": 6}, {"point": "མཇུག་བསྡུ།", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Text taken from the RCSC PDF text layer and checked against the page images (stray spaces removed)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for General B.Ed Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'E2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'E2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 16.5, 1 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 9.0, 2 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 4.5, 3 from me_q where key = 'E2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ ག་རའི་ལན་བྲིས། (སྐུགས་ ༢x༥=༡༠)

a) འབྲུག་གི་མགྱོགས་ཡིག་འདི་ མཁས་པ་ག་གིས་ དུས་རབས་ག་ཅིའི་ནང་ བརྩམས་ནུག་གོ? (2 marks)', 'a) འབྲུག་གི་ མགྱོགས་ཡིག་ (ཇོ་ཡིག) འདི་ ལྡན་མ་རྩེ་མང་གིས་ དུས་རབས་ ༨ པའི་ནང་ (བུམ་ཐང་ལུ) བརྩམས་ཡི་ཟེར་ ལོ་རྒྱུས་ནང་ ཡོད། (མཁས་པ་ ལ་ལུ་གིས་ ཡོད་པའི་ ཡི་གུ་ སྤེལ་ཡི་ཟེར་ ཡང་ སླབ་ཨིན།) (Wikipedia ''Joyig script''; Karma Phuntsho, Mandala; Grammar of Dzongkha p.18)', null, '[{"point": "ལྡན་མ་རྩེ་མང་ (༡) - དུས་རབས་ ༨ པ (བུམ་ཐང) (༡)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Text taken from the RCSC PDF text layer and checked against the page images (stray spaces removed).", "Grammar answers are Claude''s best attempt; check carefully.", "Parts b), c) and d) are new: b) and d) of the real paper repeat live items (2023, 2018); c) (the five root letters no prefix can take) could not be confirmed. c) needs a teacher''s check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for General B.Ed Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2011-l1', 1, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'L1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'L1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 1.0, 1 from me_q where key = 'L1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ ག་རའི་ལན་བྲིས། (སྐུགས་ ༢x༥=༡༠)

b) (New question) མགོ་ཅན་གྱི་ཡི་གུ་ གསུམ་ ག་ཅི་ར་ཨིན་ན་ བྲིས་ཏེ་ རེ་རེ་ལུ་ དཔེ་ ཅིག་རེ་ བྲིས། (2 marks)', 'b) མགོ་ཅན་ གསུམ་ - ར་མགོ་ (དཔེ། རྐ་ རྟ)། ལ་མགོ་ (དཔེ། ལྒ་ ལྷ)། ས་མགོ་ (དཔེ། སྐ་ སྟ)། (Grammar of Dzongkha p.76)', null, '[{"point": "ར་མགོ་ ལ་མགོ་ ས་མགོ (༡) དཔེ་ (རྐ། ལྒ། སྐ) (༡)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Text taken from the RCSC PDF text layer and checked against the page images (stray spaces removed).", "Grammar answers are Claude''s best attempt; check carefully.", "Parts b), c) and d) are new: b) and d) of the real paper repeat live items (2023, 2018); c) (the five root letters no prefix can take) could not be confirmed. c) needs a teacher''s check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for General B.Ed Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2011-l1', 2, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'L1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'L1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 1.0, 1 from me_q where key = 'L1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ ག་རའི་ལན་བྲིས། (སྐུགས་ ༢x༥=༡༠)

c) (New question) ཚེག་ (་) དང་ ཤད་ (།) གི་ བར་ན་ ཚེག་ བྲི་དགོཔ་ རྗེས་འཇུག་ ག་ཅིའི་ཤུལ་ལུ་ཨིན་ན་ དཔེ་དང་བཅས་ བྲིས། (2 marks)', 'c) ཚེག་ དང་ ཤད་ བར་ན་ ཚེག་ བྲིཝ་ འདི་ རྗེས་འཇུག་ ང་ གི་ ཤུལ་ལུ་ རྐྱངམ་གཅིག་ཨིན། དཔེ། ཁང་། ཨིན་རུང་། ང་ ལས་ གཞན་ ཡི་གུ་ ཚུ་ལུ་ ཚེག་ མ་བྲི་བར་ ཤད་ ཐད་ཀར་ བྲིཝ་ཨིན་ (དཔེ། ཡོད། ཨིན།)། (Claude''s answer: check)', null, '[{"point": "རྗེས་འཇུག་ ང་ གི་ཤུལ་ལུ་ (༡) དཔེ་ ཁང་། / ཨིན་རུང་། (༡)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Text taken from the RCSC PDF text layer and checked against the page images (stray spaces removed).", "Grammar answers are Claude''s best attempt; check carefully.", "Parts b), c) and d) are new: b) and d) of the real paper repeat live items (2023, 2018); c) (the five root letters no prefix can take) could not be confirmed. c) needs a teacher''s check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for General B.Ed Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2011-l1', 3, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'L1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'L1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 1.0, 1 from me_q where key = 'L1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ ག་རའི་ལན་བྲིས། (སྐུགས་ ༢x༥=༡༠)

d) (New question) ཉལ་ དང་ སླབ་ ཟེར་བའི་ བྱ་ཚིག་ གཉིས་ཀྱི་ ཞེ་ས་ བྲིས་ཏེ་ བརྗོད་ཚིག་ནང་ བཙུགས། (2 marks)', 'd) ཉལ་ - གཟིམ། (ཨམ་ ཆུ་ཚོད་ ༩ ལུ་ གཟིམ་ཅི།) སླབ་ - གསུང་། (བླམ་གྱིས་ ཆོས་ གསུང་ཡི།) (DDC p.286, p.1035)', null, '[{"point": "ཉལ་ - གཟིམ། སླབ་ - གསུང་། (༡) བརྗོད་ཚིག་ ཅོག་འཐདཔ་ (༡)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Text taken from the RCSC PDF text layer and checked against the page images (stray spaces removed).", "Grammar answers are Claude''s best attempt; check carefully.", "Parts b), c) and d) are new: b) and d) of the real paper repeat live items (2023, 2018); c) (the five root letters no prefix can take) could not be confirmed. c) needs a teacher''s check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for General B.Ed Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2011-l1', 4, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'L1d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'L1d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 1.0, 1 from me_q where key = 'L1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ ག་རའི་ལན་བྲིས། (སྐུགས་ ༢x༥=༡༠)

e) མིང་གཞིའི་ཡི་གུ་ ཟེར་མི་འདི་ ག་དེམ་ཅིག་ལུ་ ངོས་འཛིན་འབད་ནི་སྨོ? (2 marks)', 'e) མིང་གཞི་འདི་ ཚིག་འབྲུ་ནང་ དབྱངས་ ཕོགཔ་ ཡང་ན་ མགོ་ཅན་ འདོགས་ཅན་ སྦྱར་ཡོད་པའི་ ཡི་གུ་ (ཚིག་འབྲུའི་ རྩ་བ་) འདི་ལུ་ ངོས་འཛིན་ འབདཝ་ཨིན། དཔེ། བསྒྲུབས་ ནང་ ག། རྟ་ ནང་ ཏ། (Claude''s answer: check)', null, '[{"point": "དབྱངས་ཕོག་ས / ཡི་གུ་ གཞན་ ཚུ་ སྦྱར་ས་ (མགོ་ཅན་ འདོགས་ཅན་ ཞབས་ཀྱུ) ཡི་གུ་ (༡) དཔེ་ (བསྒྲུབས་ནང་ ག) (༡)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Text taken from the RCSC PDF text layer and checked against the page images (stray spaces removed).", "Grammar answers are Claude''s best attempt; check carefully.", "Parts b), c) and d) are new: b) and d) of the real paper repeat live items (2023, 2018); c) (the five root letters no prefix can take) could not be confirmed. c) needs a teacher''s check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for General B.Ed Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2011-l1', 5, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'L1e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'L1e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 1.0, 1 from me_q where key = 'L1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཡང་འཇུག་ཟེར་མི་འདི ......།', null, 'ཡང་འཇུག་ (ས་ ཡང་ན་ ད) འདི་ རྗེས་འཇུག་གི་ ཤུལ་ལུ་ ཡང་བསྐྱར་ འཇུགཔ་ཨིན། དཔེ། བསྒྲུབས་ (བ་ གི་ཤུལ་ལུ་ ས)།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Text taken from the RCSC PDF text layer and checked against the page images (stray spaces removed)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for General B.Ed Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'K1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'K1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རྗེས་འཇུག་གི་ ཤུལ་མར་ འཇུགཔ་ཨིན།', true, 1), ('B', 'མིང་གཞི་གི་ ཤུལ་མར་འཇུགཔ་ཨིན།', false, 2), ('C', 'སྔོན་འཇུག་གི་ ཤུལ་མར་འཇུགཔ་ཨིན།', false, 3), ('D', 'མིང་མཐའི་སྔོན་མར་འཇུགཔ་ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'དཔལ་འབྱོར་གྱི་བུ་རྡོ་རྗེ་གི་སྣུམ་འཁོར་གྱིས་ མ་འབག་པས། ཟེར་བའི་སྐབས་ བྱེད་པ་པོ་འདི ......།', null, 'བྱེད་སྒྲ་ (གྱིས) འདི་ སྣུམ་འཁོར་ལུ་ སྦྱར་ཡོདཔ་ལས་ བྱ་བ་ (མ་འབག) འབད་མི་ བྱེད་པ་པོ་ སྣུམ་འཁོར་ཨིན། དཔལ་འབྱོར་གྱི་ / རྡོ་རྗེ་གི་ - འབྲེལ་སྒྲ་ཨིན།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Text taken from the RCSC PDF text layer and checked against the page images (stray spaces removed)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for General B.Ed Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'K2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'K2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རྡོ་རྗེ་ཨིན།', false, 1), ('B', 'དཔལ་འབྱོར་ཨིན།', false, 2), ('C', 'སྣུམ་འཁོར་ཨིན།', true, 3), ('D', 'བུ་ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལྷག་བཅས་ཀྱི་ཕྲད་ ཏེ་ ཟེར་མི་འདི་ རྗེས་འཇུག ......།', null, 'ཏེ་ - ན་ ར་ ལ་ ས་ དང་ ད་དྲག་ གི་མཐའ་མར། དེ་ - ད་ གི་མཐའ་མར། སྟེ་ - ག་ ང་ བ་ མ་ འ་ དང་ མཐའ་མེད་ ལུ། (Grammar of Dzongkha p.272)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Text taken from the RCSC PDF text layer and checked against the page images (stray spaces removed)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for General B.Ed Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'K3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'K3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ག་ང་བ་མ་འ་ ལྔ་གི་མཐའ་མར་ འཐོབ་ཨིན།', false, 1), ('B', 'ད་བ་ས་ གསུམ་གྱི་མཐའ་མར་ འཐོབ་ཨིན།', false, 2), ('C', 'རྗེས་འཇུག་ ད་ གི་མཐའ་མར་ འཐོབ་ཨིན།', false, 3), ('D', 'ན་ར་ལ་ས་ ད་དྲག་ཅན་གྱི་མཐའ་མར་ འཐོབ་ཨིན།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'K3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བརྡ་གཞུང་ནང་ བྱེད་སྒྲའི་ཕྲད་ གིས་ ཟེར་མི་འདི་ རྗེས་འཇུག ......།', null, 'བྱེད་སྒྲ་ - གིས་ ག་ ང་ གི་མཐའ་མར། ཀྱིས་ ད་ བ་ ས་ གི་མཐའ་མར། གྱིས་ ན་ མ་ ར་ ལ་ གི་མཐའ་མར། ཡིས་ / ས་ འ་ དང་ མཐའ་མེད་ ལུ། (Grammar of Dzongkha p.103, p.169)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Text taken from the RCSC PDF text layer and checked against the page images (stray spaces removed)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for General B.Ed Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'K4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'K4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ག་ང་ གཉིས་ཀྱི་མཐའ་མར་ འཐོབ་ཨིན།', true, 1), ('B', 'ན་མ་ར་ལ་ ཚུ་གི་མཐའ་མར་ འཐོབ་ཨིན།', false, 2), ('C', 'ག་ང་འ་དང་ མཐའ་མེད་ཀྱི་མཐའ་མར་ འཐོབ་ཨིན།', false, 3), ('D', 'ད་བ་ས་ གསུམ་གྱི་མཐའ་མར་ འཐོབ་ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་གི་ དཔེར་བརྗོད་ཀྱི་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ ག་རའི་ལན་བྲིས། (སྐུགས་ ༡x༥=༥)

a) (New question) རྗེས་འཇུག་ འ་ དང་ མཐའ་མེད་ཀྱི་ མཐའ་མར་ འབྲེལ་སྒྲ་ འི་ འཇུག་པའི་ དཔེར་བརྗོད་ ༢ བྲིས། (1 mark)', 'a) ངའི་ དེབ། ཨ་ལོའི་ ཀོ་ཊ། (འབྲེལ་སྒྲ་ འི་ - རྗེས་འཇུག་ འ་ དང་ མཐའ་མེད་ ལུ: Grammar of Dzongkha p.103)', null, '[{"point": "ངའི་ / ཨ་ལོའི་ / སློབ་གྲྭའི་ - དཔེ་ ༢ ཅོག་འཐདཔ", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'verb-tenses'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Text taken from the RCSC PDF text layer and checked against the page images (stray spaces removed).", "Grammar answers are Claude''s best attempt; check carefully.", "Parts a) and e) are new: the real a) asked for the genitive གི after འ (the form there is འི); the real e) (བྱི་ལི་ལུ་ རྟས་ཐག་དྲངས as a purpose example) was unclear. e) needs a teacher''s check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for General B.Ed Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2011-v1', 1, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'V1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'V1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 0.5, 1 from me_q where key = 'V1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'V1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་གི་ དཔེར་བརྗོད་ཀྱི་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ ག་རའི་ལན་བྲིས། (སྐུགས་ ༡x༥=༥)

b) རྣམ་དབྱེ་ལྔ་པའི་ དཔེར་བརྗོད་ ༢ བྲིས། (1 mark)', 'b) ཐིམ་ཕུ་ལས་ སྤ་རོ་ ལུ་ འགྱོཝ་ཨིན། ཆུ་ ཁ་རོ་ལས་ འབབ་ཨིན། (ལས་ - རྣམ་དབྱེ་ ལྔ་པ་ འབྱུང་ཁུངས)', null, '[{"point": "ལས་ - འབྱུང་ཁུངས་ (ཐིམ་ཕུ་ལས་ འོང་ཡི / ཤིང་ལས་ མེ་ཏོག་ ཤོར) - དཔེ་ ༢", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'verb-tenses'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Text taken from the RCSC PDF text layer and checked against the page images (stray spaces removed).", "Grammar answers are Claude''s best attempt; check carefully.", "Parts a) and e) are new: the real a) asked for the genitive གི after འ (the form there is འི); the real e) (བྱི་ལི་ལུ་ རྟས་ཐག་དྲངས as a purpose example) was unclear. e) needs a teacher''s check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for General B.Ed Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2011-v1', 2, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'V1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'V1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 0.5, 1 from me_q where key = 'V1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'V1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་གི་ དཔེར་བརྗོད་ཀྱི་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ ག་རའི་ལན་བྲིས། (སྐུགས་ ༡x༥=༥)

c) ཆུ་ནང་ལུ་ཉ་འདུག། ཟེར་མི་འདི་ ག་ཅིའི་དཔེར་བརྗོད་སྨོ? (1 mark)', 'c) རྣམ་དབྱེ་ བདུན་པ་ - རྟེན་གནས་ (ས་གནས) ཀྱི་ དཔེར་བརྗོད་ ཨིན། ཉ་ ག་ཏེ་ འདུག་ན་ སྟོན་མི་ ''ནང་'' ཨིན། (Grammar of Dzongkha p.104)', null, '[{"point": "རྣམ་དབྱེ་ བདུན་པ་ - རྟེན་གནས་ (ས་གནས) ཀྱི་ དཔེ་ - ནང་", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'verb-tenses'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Text taken from the RCSC PDF text layer and checked against the page images (stray spaces removed).", "Grammar answers are Claude''s best attempt; check carefully.", "Parts a) and e) are new: the real a) asked for the genitive གི after འ (the form there is འི); the real e) (བྱི་ལི་ལུ་ རྟས་ཐག་དྲངས as a purpose example) was unclear. e) needs a teacher''s check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for General B.Ed Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2011-v1', 3, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'V1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'V1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 0.5, 1 from me_q where key = 'V1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'V1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་གི་ དཔེར་བརྗོད་ཀྱི་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ ག་རའི་ལན་བྲིས། (སྐུགས་ ༡x༥=༥)

d) མིང་གཞི་ལུ་ སྔོན་འཇུག་ཞུགསཔ་ད་ མིང་གཞིའི་རྗོད་སྒྲ་གྱུར་འགྱོ་མི་ དཔེར་བརྗོད་ ༢ བྲིས། (1 mark)', 'd) བལ་ (b''ä ''wool'', སྒྲ་ འཇམ) - འབལ་ (bä ''pull out'', སྒྲ་ དྲག)། ཟ་ (z''a) - གཟའ་ (za ''planet'')། སྔོན་འཇུག་ ཞུགསཔ་ད་ ག ཇ ད བ ཞ ཟ ཚུ་གི་ རྗོད་སྒྲ་ དྲག་ (hard / voiced) སྦེ་ འགྱུརཝ་ཨིན། (Grammar of Dzongkha p.45, p.87)', null, '[{"point": "སྔོན་འཇུག་ ཞུགསཔ་ད་ རྗོད་སྒྲ་ འགྱུར་བའི་ དཔེ་ ༢ (དཔེ། བལ་ (b''ä) - འབལ་ (bä)། ཟ་ (z''a) - གཟའ་ (za)། ½ རེ)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'verb-tenses'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Text taken from the RCSC PDF text layer and checked against the page images (stray spaces removed).", "Grammar answers are Claude''s best attempt; check carefully.", "Parts a) and e) are new: the real a) asked for the genitive གི after འ (the form there is འི); the real e) (བྱི་ལི་ལུ་ རྟས་ཐག་དྲངས as a purpose example) was unclear. e) needs a teacher''s check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for General B.Ed Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2011-v1', 4, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'V1d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'V1d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 0.5, 1 from me_q where key = 'V1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'V1d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་གི་ དཔེར་བརྗོད་ཀྱི་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ ག་རའི་ལན་བྲིས། (སྐུགས་ ༡x༥=༥)

e) (New question) ང་ ཡི་གུ་ བྲི་ ______ པར་ཆས་ ཉོ་ཡི། ཟེར་མི་འདི་ནང་ དགོས་ཆེད་ (ག་ཅིའི་དོན་ལུ) སྟོན་པའི་ ཚིག་ བཙུགས་ཏེ་ བྲིས། (1 mark)', 'e) ང་ ཡི་གུ་ བྲི་ནིའི་དོན་ལུ་ པར་ཆས་ ཉོ་ཡི། (Claude''s answer: check)', null, '[{"point": "བྲི་ནིའི་དོན་ལུ (ཡང་ན་ བྲི་ནི་ལུ)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'verb-tenses'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Text taken from the RCSC PDF text layer and checked against the page images (stray spaces removed).", "Grammar answers are Claude''s best attempt; check carefully.", "Parts a) and e) are new: the real a) asked for the genitive གི after འ (the form there is འི); the real e) (བྱི་ལི་ལུ་ རྟས་ཐག་དྲངས as a purpose example) was unclear. e) needs a teacher''s check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for General B.Ed Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2011-v1', 5, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'V1e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'V1e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 0.5, 1 from me_q where key = 'V1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'V1e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'འོག་གི་ འབྲི་རྩོམ་འདི་ ལྷག་ཞིནམ་ལས་ དྲི་བ་ ཀ་ཁ་ག་ང་ བཞི་བཀོད་ཡོད་མི་ ག་རའི་ལན་ བཀོད་རྒྱ་དང་འཁྲིལ་ཏེ་བྲིས།

༉ ང་བཅས་འབྲུག་གི་ ན་གཞོན་ཚུ་གིས་ ཤེས་རིག་ཡོན་ཏན་ལུ་ བརྩི་མཐོང་སྦོམ་ར་བསྐྱེད་དེ་ ལོ་གཅིག་བ་ལོ་གཅིག་དྲགཔ་འབད་ ཡོན་ཏན་འཐོབ་ནི་ལུ་ བརྩོན་ཤུགས་བསྐྱེདཔ་ཨིན་རུང་ མི་སེར་ལ་ལུ་ཅིག་གི་ཚོར་སྣང་ལུ་ འབྲུག་གི་ན་གཞོན་ཚུ་ ཡོན་ཏན་ལུ་ དགའ་ཚོར་སྦོམ་ཅིག་ ག་ནི་ཡང་ མི་སྐྱེད་དོ་བཟུམ་སྦེ་ ཤེས་རིག་གི་སྤུས་ཚད་འདི་ ལོ་གཅིག་བ་ལོ་གཅིག་ མར་ཉམས་འགྱོ་དོ་ཡོད་པའི་སྐོར་ལས་ བསམ་འཆར་ཁག་མ་འདྲཝ་ ལེ་ཤ་ཅིག་བཀོད་མི་ལུ་ ང་གིས་འབད་བ་ཅིན་ བདེན་ཁུངས་ཅིག་རྩ་ལས་ར་ མི་མཐོང་པས་ཟེར་ཞུ་ནི་ཨིན།

དེ་ཡང་ ལ་ལུ་ཅིག་གིས་ ལོ་ངོ་བཅུ་ཕྲག་གཉིས་དེ་ཅིག་གི་ ཧེ་མ་གི་སློབ་ཕྲུག་ཚུ་ སློབ་རིམ་ལྔ་དྲུག་ཅིག་ལས་མ་ལྷབ་རུང་ གཞུང་དོན་དང་སྒེར་དོན་ལུ་མཁོ་བའི་ ཡིག་ཐོག་དང་ ངག་ཐོག་གི་ལཱ་ ག་ཅི་ར་འབད་དགོ་རུང་ ཐོགས་ཆག་གང་ཡང་མེད་པར་ ཕྱག་ཞུ་ཚུགས་མི་ཙང་ཙང་ཨིན་རུང་ ད་རེས་ནངས་པར་ མགུ་འཁྱུ་བ་ གདོང་མ་དག། ཟེར་བའི་དཔེ་བཟུམ་ སློབ་རིམ་ ༡༥ ར་ མཐར་འཁྱོལ་ཏེ་འབད་རུང་ སླབ་བཅུག་པ་ཅིན་ རྗོད་སྒྲ་མ་དག། འབྲི་བཅུག་པ་ཅིན་ ཡིག་སྡེབ་དང་སྦྱོར་བ་ཚུ་ ཚུལ་དང་ལྡན་ཏོག་ཏོ་འབད་འབྲི་ཚུགས་མི་ ག་ནི་བ་དཀོན་པས་ཟེར་སླབ་ཨིན་པས།

ང་གིས་འབད་བ་ཅིན་ ཧེ་མར་ འབྲུག་རྒྱལ་ཁབ་ནང་ ཡོན་ཏན་ཤེས་མི་ཉུངམ་ལས་ ཡི་གུའི་སྦྱོར་བ་ཚུ་ ཚུལ་མཐུན་ཨིན་ན་མེན་ན་ ཤེས་མི་མེདཔ་ལས་ རྫོང་ཁ་དང་དབྱིན་སྐད་ཀྱི་ འབྲི་ལྷག་དུམ་གྲ་རེ་ཤེས་མི་ལུ་ ཧ་ལས་ཏེ་ སློབ་རིམ་ཆུང་བ་ནང་ལས་རང་ག་ཅི་ཡང་ཤེས་པས་ཟེར་ གཡོག་གི་གོ་སྐབས་བྱིན་ཏེ་བཞག་བཞགཔ་མ་གཏོགས་ ན་འཐན་ར་འབད་བ་ཅིན་ འབྲི་ལྷག་གིས་མ་ཚད་པར་ འཇིག་རྟེན་འདི་ནང་མཁོ་བའི་ ཀུན་ཚང་ཤེས་ཡོན་དང་བཅསཔ་འབད་ ད་རེས་ནངས་པའི་ན་གཞོན་ཚུ་ དྲག་འོང་ཟེར་ཞུ་ནི་ཨིན།

ད་རེས་ནངས་པར་ འབྲུག་མི་མང་ཤོས་ར་ ཤེས་ཡོན་ཅན་ལུ་གྱུར་ཡོདཔ་མ་ཚད་ སློབ་རིམ་བཅོ་ལྔ་ལྷབ་ཚར་མི་ལུ་ སྐྱོན་བཏགས་ཚུགས་པའི་ ཤེས་ཡོན་ཅན་ཡང་ འབྲུག་ལུ་ཡོདཔ་ལས་ འཐུས་ཤོར་མི་རེ་རེ་གཉིས་གཉིས་རེ་འཐོནམ་ད་ མང་ཤོས་ཀྱིས་ར་ དེ་ལུ་སྐྱོན་བཏགས་ཏེ་ ལེགས་བཅོས་འབད་ཚུགས་མི་དེ་ཡང་ ཤེས་རིག་ཡར་རྒྱས་འགྱོ་བའི་ རྟགས་མཚན་ཨིནམ་ལས་ ཤེས་རིག་སྤུས་ཚད་འདི་ མར་ཉམས་སོ་ནུག་ཟེར་བའི་ བརྗོད་དོན་འདི་ལུ་ བདེན་པ་གཟུང་དགོཔ་ཅིག་མིན་འདུག་ཟེར་ཞུ་ནི་ཨིན།

རྫོང་ཁའི་ཤེས་ཚད་ཀྱི་ཐད་ལུ་ཡང་ ལ་ལུ་ཅིག་གིས་འབད་བ་ཅིན་ ཧེ་མ་གི་སློབ་ཕྲུག་ཚུ་ར་དྲག་པའི་ ཁུངས་བཀལཝ་ཨིན་པས། ང་གིས་འབད་བ་ཅིན་ ཧེ་མ་གི་སློབ་ཕྲུག་ཚུ་གིས་ ཁ་ལས་རྫོང་ཁ་སླབ་ཨིན་རུང་ ཡིག་ཐོག་ལུ་འབྲིཝ་ད་ ཆོས་སྐད་ནང་འབྲིཝ་མ་གཏོགས་ རྫོང་ཁ་ནང་འབྲི་མ་ཤེསཔ་ཨིན་རུང་ ད་རེས་ནངས་པར་ ཁ་ལས་ག་སླབ་མི་འདི་ར་ ཡིག་ཐོག་ལུ་འབྲི་ཤེསཔ་སོང་ཡོད་ཟེར་ཞུ་ནི་ཨིན།

ཨིང་ལིཤི་གི་ཐད་ལུ་ཡང་ མར་ཉམས་སོ་ནུག་ཟེར་སླབ་མི་ལུ་ ཆ་གནས་འབད་དགོཔ་ཅིག་མེད་མི་དེ་ཡང་ ད་རེས་ནངས་པར་ མི་གནགཔ་ཕལ་པ་ཅིག་གིས་ཡང་ ཨིང་ལིཤི་གི་ བཟའ་ཁ་འཐུང་ཁ་རེ་ ཤེས་ཡོདཔ་མ་ཚད་ ན་གཞོན་སྐྱེས་ལོ་ ལྔ་དྲུག་ལས་ར་ ཨིང་ལིཤི་གི་ཁ་སླབ་ཚུགས་མི་དང་། འབྲུག་པའི་སློབ་ཕྲུག་ཚུ་གིས་ འཛམ་གླིང་རྒྱལ་ཡོངས་ནང་ ཤེས་རིག་དང་འབྲེལ་བའི་ལས་རིམ་ཚུ་ནང་ གསོལ་རས་ལེ་ཤ་ཐོབ་བཞིན་དུ་ཡོད་མི་ལུ་བལྟ་བ་ཅིན་ འབྲུག་གི་ན་གཞོན་ཚུ་གི་རྒྱུད་ལུ་ ཤེས་རིག་འདི་ ཡར་ཚེས་ཀྱི་ཟླཝ་བཟུམ་ར་ གོང་འཕེལ་སོང་ཡོདཔ་ལས་ སྤུས་ཚད་མར་ཉམས་སོང་ཡོད་པའི་ ལོ་རྒྱུས་འདི་ བྱ་ཨོ་ལ་གི་ཨ་སྐད་བཟུམ་ཅིག་མ་གཏོགས་ ཆ་གནས་བཞག་དགོཔ་ཅིག་མེདཔ་འབད་ ཚོརཝ་མས་ཟེར་ཞུ་ནི་ཨིན།

(ཀ) ༡- གོང་གི་འབྲི་རྩོམ་ནང་ལུ་ བསམ་འཆར་ཁག་གཉིས་ཡོད་མི་དེ་ ག་ཅི་ཨིན་ན་ ངོས་འཛིན་འབད་དེ་བྲིས། (སྐུགས་ 4)', 'བསམ་འཆར་ ཁག་ གཉིས་ - ༡. མི་སེར་ ལ་ལུ་ཅིག་གིས་ ཧེ་མ་གི་ སློབ་ཕྲུག་ཚུ་ སློབ་རིམ་ ལྔ་དྲུག་ལས་ མ་ལྷབ་རུང་ ཡིག་ཐོག་ ངག་ཐོག་ གི་ ལཱ་ ཚུགས། ད་རེས་ སློབ་རིམ་ ༡༥ ལྷབ་རུང་ མ་ཚུགས་ཟེར་ ཤེས་རིག་གི་ སྤུས་ཚད་ མར་ཉམས་འགྱོ་དོ་ ཟེར་ཨིན། ༢. རྩོམ་པ་པོ་གིས་ སྤུས་ཚད་ མར་ མ་ཉམས་པར་ ཤེས་རིག་ ཡར་རྒྱས་ སོང་ཡོད་ (སྐྱོན་ བཏགས་ཚུགས་མི་ མང་། རྫོང་ཁ་ ཁ་སླབ་ ལྟར་ འབྲི་ཚུགས། ཨིང་ལིཤི་ ཡར་དྲག) ཟེར་ཨིན།', null, '[{"point": "བསམ་འཆར་ ༡ - མི་ ལ་ལུ་ཅིག་གི་ - ཤེས་རིག་གི་ སྤུས་ཚད་ མར་ཉམས་འགྱོ་དོ (ཧེ་མ་གི་ སློབ་ཕྲུག་ དྲག)", "marks": 2}, {"point": "བསམ་འཆར་ ༢ - རྩོམ་པ་པོའི་ - སྤུས་ཚད་ མར་ མ་ཉམས། ཤེས་རིག་ ཡར་རྒྱས་ སོང་ (རྫོང་ཁ་དང་ ཨིང་ལིཤི་ ཡར་དྲག)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Text taken from the RCSC PDF text layer and checked against the page images (stray spaces removed)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for General B.Ed Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2011-cp', 1, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.0, 2 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཀ) ༢- སློབ་རིམ་ ༡༥ མཐར་འཁྱོལ་མི་ལུ་ ཡི་གུའི་སྦྱོར་བ་མ་ཤེས་པའི་ སྐྱོན་འོང་ཟེར་མནོཝ་མས་ག? ག་ཅི་འབད? (སྐུགས་ 4)', 'ཨིན། ལ་ལུ་ལུ་ སྐྱོན་ འོང་ཟེར་ མནོཝ་ཨིན། རྒྱུ་མཚན། ༡. ལྷབ་ནི་ མང་ཤོས་ ཨིང་ལིཤི་ཐོག་ལས་ཨིནམ་ལས་ རྫོང་ཁ་ ལག་ལེན་ ཉུང་། ༢. སློབ་གྲྭ་ ཕྱི་ཁར་ རྫོང་ཁ་ ཡིག་ཐོག་ལུ་ འབྲི་ནི་ ཉུང་། ༣. ཡིག་སྡེབ་ཀྱི་ ལམ་ལུགས་ (སྔོན་འཇུག་ རྗེས་འཇུག) ལུ་ དོ་སྣང་ མ་བཏང་། ཨིན་རུང་ ག་ར་ལུ་ མེན། (Claude''s model: a reasoned ''no'' also earns marks)', null, '[{"point": "ཕྱོགས་ ཅིག་ གསལ་སྟོན་ (ལ་ལུ་ལུ་ སྐྱོན་ ཡོད་ / མང་ཤོས་ལུ་ མེད)", "marks": 1}, {"point": "རྒྱུ་མཚན་ ༢-༣ (རྫོང་ཁ་ ལག་ལེན་ ཉུང། ཡིག་སྡེབ་ ལུ་ དོ་སྣང་ མེད། ཨིང་ལིཤི་ ལུ་ གཙོ་བོར་ བཏོན / ཡང་ན་ - སྐྱོན་ བཏགས་ཚུགས་མི་ ཡོདཔ་ལས་ མཐོང་ཚུགས)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Text taken from the RCSC PDF text layer and checked against the page images (stray spaces removed)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for General B.Ed Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2011-cp', 2, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.0, 2 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཀ) ༣- ཤེས་རིག་གི་སྤུས་ཚད་ ཡར་དྲག་བཟོ་ཐབས་ལུ་ གཞུང་གི་ཁ་ཐུག་ལས་ ག་ཅི་ར་མཛད་ནི་འདུག་གོ? (སྐུགས་ 4)', 'གཞུང་གིས་ ༡. སློབ་དཔོན་ཚུ་ལུ་ ལཱ་ནང་ སྦྱོང་བརྡར་ བྱིན་ཏེ་ ཤེས་ཚད་ ཡར་དྲག་ གཏངམ་ཨིན། ༢. སློབ་ཚན་ དང་ དཔེ་དེབ་ བསྐྱར་བཟོ་ འབད་དེ་ དུས་དང་ འཁྲིལ་བའི་ སློབ་ཚན་ བཟོཝ་ཨིན། ༣. སློབ་གྲྭ་ནང་ ཅ་ཆས་ དཔེ་མཛོད་ གློག་རིག་ བྱིནམ་ཨིན། ༤. སློབ་གྲྭ་ཚུ་ བལྟ་རྟོག་ དང་ བརྟག་དཔྱད་ (སྤུས་ཚད་ ཞིབ་དཔྱད) འབདཝ་ཨིན། ༥. རྫོང་ཁ་ གོང་འཕེལ་ ལྷན་ཚོགས་ཀྱིས་ རྫོང་ཁ་ ཡར་དྲག་ གཏངམ་ཨིན། (Claude''s model: general knowledge, any four correct points)', null, '[{"point": "ལཱ་ ༤ (སློབ་དཔོན་ཚུ་ལུ་ སྦྱོང་བརྡར། སློབ་ཚན་ བསྐྱར་བཟོ། ཅ་ཆས་ / སློབ་ཁང་ / བརྒྱུད་འཕྲིན། སློབ་གྲྭ་ བལྟ་རྟོག / བརྟག་དཔྱད། རྫོང་ཁ་ ཡར་དྲག་ (DDC). སྒྲིག་གཞི) - རེ་ལུ་ ༡", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Text taken from the RCSC PDF text layer and checked against the page images (stray spaces removed)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for General B.Ed Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2011-cp', 3, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.0, 2 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཀ) ༤- གོང་གི་རྩོད་དོན་འདི་ལུ་ ཁྱོད་ཀྱིས་ཁ་ཐུག་ལས་འབད་བ་ཅིན་ བསམ་འཆར་ག་དེ་སྦེ་ཡོདཔ་སྨོ? (སྐུགས་ 4)', 'ང་ རྩོམ་པ་པོ་དང་ ཆ་ཤས་ཅིག་ མཐུན། ད་རེས་ ཤེས་ཡོན་ཅན་ མང་སུ་ འཐོན་ཏེ་ ཨིང་ལིཤི་ ཡར་དྲག་ སོང་ཡོདཔ་ བདེན། ཨིན་རུང་ རྫོང་ཁའི་ ཡིག་སྡེབ་ཀྱི་ སྐྱོན་ ཡོད་མི་ ལེ་ཤ་ ཡོདཔ་ལས་ ཤེས་རིག་ ཡར་རྒྱས་ སོང་ཡོད་རུང་ སྤུས་ཚད་ ཡར་དྲག་ གཏང་ནི་ད་ལྟོ་ཡང་ དགོ། (Claude''s model: either side with reasons earns marks)', null, '[{"point": "ཕྱོགས་ ཅིག་ གསལ་སྟོན་ (རྩོམ་པ་པོ་དང་ མཐུན / མི་མཐུན)", "marks": 1}, {"point": "རྒྱུ་མཚན་ ༢-༣ དཔེ་དང་བཅས།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Text taken from the RCSC PDF text layer and checked against the page images (stray spaces removed)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for General B.Ed Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2011-cp', 4, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.0, 2 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཀ) ༥- འབྲི་རྩོམ་ཚུ་ ལྷག་གོ་བདེ་ཏོག་ཏོ་དང་ གོ་བ་ལེན་གོ་བདེཝ་འབད་ འབྲི་དགོ་པ་ཅིན་ ག་དེ་སྦེ་ར་ འབྲི་དགོཔ་ཨིན་ན? (སྐུགས་ 4)', '༡. ཚིག་ སྟབས་བདེ་ དང་ ཡིག་སྡེབ་ ཅོག་འཐདཔ་འབད་ འབྲི་དགོ། ༢. མགོ་བཙུགས་ གཞུང་ མཇུག་བསྡུ་ རིམ་པ་ བཞིན་ ཚིག་དུམ་ རེ་ནང་ བསམ་འཆར་ ཅིག་རེ་ བཀོད་དགོ། ༣. བརྗོད་ཚིག་ རིངམ་ མ་བཟོ་བར་ ཚེག་ ཤད་ ཅོག་འཐདཔ་ བཙུགས་དགོ། ༤. དཔེ་ དང་ ཁུངས་ བཀོད་དེ་ ལྷག་མི་ ག་ཨིན་ན་ ལུ་ བལྟ་སྟེ་ འབྲི་དགོ།', null, '[{"point": "ཚིག་ སྟབས་བདེ་ / ཡིག་སྡེབ་ ཅོག་འཐདཔ", "marks": 1}, {"point": "རིམ་པ་ (མགོ་བཙུགས་ - གཞུང་ - མཇུག་བསྡུ) / ཚིག་དུམ་ རེ་ནང་ བསམ་འཆར་ ཅིག", "marks": 1}, {"point": "བརྗོད་ཚིག་ ཐུང་ཀུ་ / ཚེག་ ཤད་ ཅོག་འཐདཔ", "marks": 1}, {"point": "དཔེ་ དང་ ཁུངས་ བཀོད་ / ལྷག་མི་ལུ་ བལྟ་སྟེ་ འབྲི", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Text taken from the RCSC PDF text layer and checked against the page images (stray spaces removed)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for General B.Ed Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2011-cp', 5, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.0, 2 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཁ) འོག་གི་དྲི་བ་རེ་ལུ་ ལན་བཞི་རེ་ཡོད་མི་ལས་ ལན་ངོ་མ་འདི་ གདམ་ཁ་རྐྱབ་སྟེ་ ལན་ཤོག་ནང་ བྲིས། (སྐུགས་ ༡x༥=༥)
༡- འབྲི་རྩོམ་འདི ......། ཀ ཤེས་རིག་གི་སྤུས་ཚད་ མར་ཉམས་འགྱོ་བའི་སྐོར་ལས་ཨིན་པས། ཁ འབྲུག་གི་སློབ་གྲྭའི་ གནས་སྟངས་ཀྱི་སྐོར་ལས་ཨིན་པས། ག ཤེས་རིག་སྤུས་ཚད་ཀྱི་ རྩོད་སྡུར་ཅིག་ཨིན་པས། ང སྤུས་ཚད་ལྡན་པའི་ ཤེས་ཡོན་བྱིན་དགོ་པའི་སྐོར་ལས་ཨིན་པས།
༢- ལོ་ངོ་བཅུ་ཕྲག་གཉིས་ཟེར་མི་འདི ......། ཀ ལོ་བཅུ་གཉིས་ཨིན། ཁ ལོ་བཅུ་ཐམ་ཨིན། ག ལོ་སྟོང་ཕྲག་བཅུ་ཐམ་ཨིན། ང ལོ་ཁལ་གཅིག་ཨིན།
༣- ཧེ་མ་གི་ འབྲི་ལྷག་ཤེས་མི་ཚུ་ལུ་ སྐྱོན་མ་མཐོང་མི་འདི ......། ཀ མི་ག་ར་ ཤེས་ཡོན་ཅན་འབད་ནི་དེ་གིས་ཨིན། ཁ སྐྱོན་མེདཔ་འབད་འབྲི་ནི་དེ་གིས་ཨིན་པས། ག སྐྱོན་བཏགས་པ་ཅིན་ ངོ་ཚ་འོང་ཟེར་མནོ་སྟེ་ཨིན་པས། ང སྐྱོན་བཏགས་ཚུགས་པའི་ ཤེས་ཡོན་མེད་ནི་དེ་གིས་ཨིན་པས།
༤- ཁ་ལས་རྫོང་ཁ་སླབ་རུང་ ཡིག་ཐོག་ལུ་འབྲིཝ་ད་ ཆོས་སྐད་ནང་འབྲིཝ་མས། ཟེར་བའི་བརྗོད་ཚིག་འདི ......། ཀ ཤེས་རིག་ཡར་རྒྱས་འགྱོ་བའི་རྒྱབ་སྐྱོར་ལུ་བྲིས་ནུག། ཁ སྤུས་ཚད་ཅན་གྱི་ཤེས་ཡོན་མེད་པའི་ རྒྱབ་སྐྱོར་ལུ་བྲིས་ནུག། ག ཆོས་སྐད་ཡར་རྒྱས་འགྱོ་དོ་ཟེར་བའི་ རྒྱབ་སྐྱོར་ལུ་བྲིས་ནུག། ང མི་ཚུ་གིས་ རྫོང་ཁ་ལུ་སྤྲོ་བ་མིན་འདུག་ ཟེར་བའི་རྒྱབ་སྐྱོར་ལུ་བྲིས་ནུག།
༥- འབྲི་རྩོམ་འདི་ འབྲི་རྩོམ་གྱི་དབྱེ་བ་ཚུ་ནང་ལས ......། ཀ འགྲེལ་བཤད་འབྲི་རྩོམ་ནང་ཚུད་ནི་ཨིན་པས། ཁ རྩོད་གླེང་འབྲི་རྩོམ་ནང་ཚུད་ནི་ཨིན་པས། ག རྒྱུད་སྐུལ་འབྲི་རྩོམ་ནང་ཚུད་ནི་ཨིན་པས། ང རྒྱས་བཤད་འབྲི་རྩོམ་ནང་ཚུད་ནི་ཨིན་པས། (སྐུགས་ 5)', '༡) ག  ༢) ང (DDC p.68: ཁལ་གཅིག = 20)  ༣) ང  ༤) ཀ  ༥) ཁ', null, '[{"point": "༡) ག", "marks": 1}, {"point": "༢) ང", "marks": 1}, {"point": "༣) ང", "marks": 1}, {"point": "༤) ཀ", "marks": 1}, {"point": "༥) ཁ", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Text taken from the RCSC PDF text layer and checked against the page images (stray spaces removed).", "MCQ keys are Claude''s: 1 ག (the writer answers the claim that quality is falling, so it is a debate on quality, not ''about the decline''), 5 ཁ (argumentative essay). A teacher should confirm."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for General B.Ed Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2011-cp', 6, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 1.0, 3 from me_q where key = 'C6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ག) འོག་གི་མིང་ཚིག་ཚུ་ གོང་གི་འབྲི་རྩོམ་ནང་ཡོད་མི་ལུ་ བལྟ་སྟེ་ དེ་གི་རྣམ་གྲངས་ (མིང་གཞན) བྲིས། (སྐུགས་ ༡x༥=༥)
༡- དཀོན་པས། ༢- ཧ་ལས། ༣- མཁོ་བའི། ༤- ཡར་ཚེས། ༥- ཆ་གནས། (སྐུགས་ 5)', '༡) ཉུང་བས (DDC p.11 དཀོན་པ ''rare, scarce'') ༢) ངོ་མཚར་སྐྱེས / ཡ་མཚན (DDC p.1063 ཧ་ལས ''astonished'') ༣) དགོས་པའི ༤) ཡར་ངོ (DDC p.874 ཡར་ཚེས ''waxing moon'') ༥) ཡིད་ཆེས / ངོས་ལེན (DDC p.241) (Claude''s answers: check)', null, '[{"point": "༡) ཉུང་བས / ཉུངམ་ཨིན", "marks": 1}, {"point": "༢) ངོ་མཚར་སྐྱེས / ཡ་མཚན", "marks": 1}, {"point": "༣) དགོས་པའི / དགོ་པའི", "marks": 1}, {"point": "༤) ཡར་ངོ", "marks": 1}, {"point": "༥) ཡིད་ཆེས / ངོས་ལེན", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Text taken from the RCSC PDF text layer and checked against the page images (stray spaces removed).", "The paper''s instruction says ''find in the passage'', but the five words are themselves in the passage; the stem now asks for a synonym of each as used there."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for General B.Ed Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2011-cp', 7, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 1.0, 3 from me_q where key = 'C7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ང) འོག་གི་མིང་ཚིག་ཚུ་གི་བརྗོད་ཚིག་བཟོ། འབྲི་རྩོམ་ནང་ལས་ འདྲ་བཤུས་རྐྱབ་མི་ཆོག། (སྐུགས་ ༡x༥=༥)
༡- བདེན་ཁུངས། ༢- ཚོར་སྣང་། ༣- ཚུལ་མཐུན། ༤- ཡིག་ཐོག། ༥- བདེན་པ་བཟུང་། (སྐུགས་ 5)', '༡) ཁྲིམས་ཁང་གིས་ བདེན་ཁུངས་ མེད་པར་ ཐག་ མི་བཅད། ༢) ཁོ་ལུ་ སློབ་གྲྭ་ ཁྱིམ་བཟུམ་ ཚོར་སྣང་ བྱུང་ཡི། ༣) ཁོ་གིས་ བྲིས་མི་ ཡི་གུ་ ཚུལ་མཐུན་ ཨིན། ༤) ཞུ་ཡིག་འདི་ ཡིག་ཐོག་ལུ་ ཕུལ་དགོ། ༥) ང་གིས་ ཁོ་གི་ གཏམ་ལུ་ བདེན་པ་ བཟུང་ཡི། (Claude''s examples: any correct sentence earns the mark)', null, '[{"point": "༡) བདེན་ཁུངས་ - རྗོད་ཚིག་ ཅོག་འཐདཔ་ (འབྲི་རྩོམ་ལས་ མ་བཤུས)", "marks": 1}, {"point": "༢) ཚོར་སྣང་།", "marks": 1}, {"point": "༣) ཚུལ་མཐུན།", "marks": 1}, {"point": "༤) ཡིག་ཐོག།", "marks": 1}, {"point": "༥) བདེན་པ་བཟུང་།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Text taken from the RCSC PDF text layer and checked against the page images (stray spaces removed)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for General B.Ed Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2011-cp', 8, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 1.0, 3 from me_q where key = 'C8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'translation', 'འོག་གི་དབྱིན་སྐད་ནང་ཡོད་པའི་ ཀུན་གསལ་གསར་ཤོག་གི་ ཁྱབ་བསྒྲགས་འདི་ རྫོང་ཁའི་ནང་སྐད་སྒྱུར་འབད་དེ་བྲིས། (སྐུགས་ ༡༥)

PUBLIC NOTICE - City Corporation, Post Box 215, Thimphu, Bhutan

Thimphu City Corporation would like to inform the general public that number of stray cattle along the Babesa Expressway is increasing every day causing serious threats to vehicles plying on the road. The lives of animals are also at high risk of being over run by vehicles.

Therefore, all the cattle owners of Babesa, Semtokha, Olakha, Lungtephu and Changjiji are kindly requested not to let their cattle free within the Municipal area. If they are found free within the municipal area TCC will impound the cattle and will be only released upon payment of fine of Nu. 5000/- (Nu. five thousand) per cattle. If the cattle are not claimed within one week they will be publicly auctioned.

Executive Secretary', 'ལན་གྱི་དཔེ།
ཁྱབ་བསྒྲགས།
ཁྲོམ་སྡེ། སྦྲག་སྒྲོམ་ ༢༡༥ ཐིམ་ཕུ། འབྲུག།
ཐིམ་ཕུ་ཁྲོམ་སྡེ་གིས་ མི་མང་ག་ར་ལུ་ བ་བྱས་ས་ མགྱོགས་ལམ་གྱི་ ཐོག་ལུ་ ཕྱུགས་ ཡན་ཡན་ ཉིན་བསྟར་ མང་དུ་འགྱོ་སྟེ་ ལམ་ཐོག་ ལུ་ འགྲུལ་མི་ སྣུམ་འཁོར་ཚུ་ལུ་ ཉེན་ཁ་ ཆེ་ཏོག་ཏོ་ ཡོདཔ་ཨིན་ཟེར་ གསལ་བསྒྲགས་ ཞུ་ནི་ཨིན། ཕྱུགས་ཚུ་ཡང་ སྣུམ་འཁོར་གྱིས་ བསྣུར་ཏེ་ ཚེ་སྲོག་ ཤོར་ནིའི་ ཉེན་ཁ་ཆེ།
དེ་འབདཝ་ལས་ བ་བྱས་ས་ སྲིན་མོ་ཁ་ འོད་ལ་ཁ་ ལུང་ལྟེ་ཕུ་ དང་ ལྕང་སྤྱི་སྤྱི་གི་ ཕྱུགས་བདག་ ག་ར་གིས་ ཁྲོམ་གྱི་ ས་ཁོངས་ནང་ རང་སོའི་ ཕྱུགས་ ཡན་ཡན་ མ་བཞག་ནི་ ཞུ་བ་ཞུ་ནི་ཨིན། ཁྲོམ་གྱི་ ས་ཁོངས་ནང་ ཕྱུགས་ ཡན་ཡན་ ཐོབ་པ་ཅིན་ ཁྲོམ་སྡེ་གིས་ ཕྱུགས་ བཟུང་སྟེ་ ཕྱུགས་ རེ་ལུ་ ཉེས་ཆད་ དངུལ་ཀྲམ་ ༥༠༠༠/- (དངུལ་ཀྲམ་ སྟོང་ཕྲག་ ལྔ) སྤྲོད་ཞིནམ་ལས་ གློད་འོང་། བདུན་ཕྲག་ གཅིག་གི་ནང་ ཕྱུགས་ ལེན་ཁར་ མ་འོང་པ་ཅིན་ མི་མང་གི་ མདུན་ལུ་ རིན་བསྡུར་ འབད་དེ་ ཚོང་འོང་།
ལས་འཛིན་ དྲུང་ཆེན།', null, '[{"point": "ཁྱབ་བསྒྲགས་ / ཐིམ་ཕུ་ ཁྲོམ་སྡེ་ - མཐོང་གུ་ (heading, sender)", "marks": 2}, {"point": "བ་བྱས་ས་ མགྱོགས་ལམ་ཐོག་ ཕྱུགས་ ཡན་ཡན་ (stray cattle) ཉིན་བསྟར་ མང་དུ་ འགྱོ་སྟེ་ སྣུམ་འཁོར་ལུ་ ཉེན་ཁ། ཕྱུགས་ཡང་ སྣུམ་འཁོར་གྱིས་ བསྣུར་ནིའི་ ཉེན་ཁ།", "marks": 4}, {"point": "བ་བྱས་ས་ སྲིན་མོ་ཁ་ འོད་ལ་ཁ་ ལུང་ལྟེ་ཕུ་ ལྕང་སྤྱི་སྤྱི་གི་ ཕྱུགས་བདག་ཚུ་ལུ་ ཁྲོམ་ས་ཁོངས་ནང་ ཕྱུགས་ ཡན་ཡན་ མ་བཞག་ནི་ ཞུ་བ།", "marks": 3}, {"point": "ཕྱུགས་ བཟུང་སྟེ་ ཕྱུགས་ རེ་ལུ་ ཉེས་ཆད་ དངུལ་ཀྲམ་ ༥༠༠༠ སྤྲོད་ཞིནམ་ལས་ གློད། བདུན་ཕྲག་ གཅིག་ནང་ མ་ལེན་པ་ཅིན་ མི་མང་ཁར་ རིན་བསྡུར་ (auction) འབད་ ཚོང་།", "marks": 4}, {"point": "ལས་འཛིན་ དྲུང་ཆེན་ (Executive Secretary) དང་ ཚིག་སྦྱོར་ ཡིག་སྡེབ།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'translation'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Text taken from the RCSC PDF text layer and checked against the page images (stray spaces removed)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for General B.Ed Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'T1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'T1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 8.5, 1 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 4.5, 2 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 2.0, 3 from me_q where key = 'T1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '(New question) ཡང་འཇུག་ ད་ (ད་དྲག) འདི་ རྗེས་འཇུག་ ག་ཅིའི་མཐའ་མར་ འཇུགཔ་སྨོ?', null, 'ཡང་འཇུག་ ད་ (ད་དྲག) འདི་ ན་ ར་ ལ་ གི་ མཐའ་མར་ འཇུགཔ་ཨིན་ (བརྡ་ རྙིང་ ཀུནད། བྱརད། སྐྱེལད) - ད་ལྟོ་ མི་བྲི་རུང་ ཏེ་ ཏོ་ ཕྲད་ཀྱི་ ལམ་ལུགས་ནང་ ཡོད། ཡང་འཇུག་ ས་ ག་ ང་ བ་ མ་ གི་མཐའ་མར་ཨིན།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "New MCQ: the real 2011 item (second suffix ས) repeats BCSE 2012 Q2 (ga) d)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'K5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མ་འ་ གཉིས་ཀྱི་ མཐའ་མར་ འཇུགཔ་ཨིན།', false, 1), ('B', 'ན་ར་ལ་ གསུམ་གྱི་མཐའ་མར་ འཇུགཔ་ཨིན།', true, 2), ('C', 'ག་ང་བ་མ་ བཞི་གི་མཐའ་མར་ འཇུགཔ་ཨིན།', false, 3), ('D', 'ད་བ་ས་ གསུམ་གྱི་ མཐའ་མར་ འཇུགཔ་ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K5';
commit;

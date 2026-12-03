-- ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2018, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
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

འཛམ་གླིང་ནང་ བརྡ་དོན་འཕྲུལ་རིག་གོང་འཕེལ་ལུ་བརྟེན་ཏེ་ ན་གཞོན་མང་ཤོས་ཅིག་གིས་ རང་གི་ལམ་སྲོལ་ལས་ ཕྱི་པའི་ལམ་སྲོལ་ལུ་ སྤྲོ་བ་བསྐྱེདཔ་ཨིན་པས། ཁྱོད་ཀྱིས་འབད་བ་ཅིན་ ན་གཞོན་ཚུ་ རང་གི་ལམ་སྲོལ་ལུ་ སྤྲོ་བ་དང་ དང་འདོད་བསྐྱེད་ཐབས་ལུ་ ཐབས་ལམ་ག་ཅི་ར་བཏོན་པ་ཅིན་ དྲག་ནི་མས་གོ? བསམ་འཆར་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)
མགོ་བཙུགས། ད་ལྟོ་ བརྡ་དོན་འཕྲུལ་རིག་ ཡར་རྒྱས་འགྱོ་སྟེ་ ན་གཞོན་ཚུ་གིས་ ཡོངས་འབྲེལ་དང་ མི་སྡེའི་བརྡ་ལམ་ཐོག་ ཕྱི་པའི་ གྱོན་ཆས་ གླུ་གཞས་ སྤྱོད་ལམ་ཚུ་ མཐོང་སྟེ་ དེ་ལུ་ སྤྲོ་བ་ བསྐྱེད་དོ་ཡོད། དེ་བཟུམ་སྦེ་ འགྱོ་བ་ཅིན་ རང་གི་ ལམ་སྲོལ་ ཉམས་འགྱོ་ནིའི་ ཉེན་ཁ་ཡོད།
ཐབས་ལམ། ༡. འཕྲུལ་རིག་འདི་ར་ ལག་ལེན་འཐབ་སྟེ་ ང་བཅས་རའི་ སྒྲ་གཞས་ ཞབས་བྲོ་ ཚེས་བཅུ་ བཟོ་རིག་ཚུ་གི་ བརྙན་ཐུང་ ཉམས་དགའ་ཏོག་ཏོ་ བཟོ་སྟེ་ སྤེལ་ནི། ༢. སློབ་གྲྭ་ནང་ རིག་གཞུང་ སློབ་ཚན་དང་ སྒྲིག་ལམ་རྣམ་གཞག་ གཙོ་བོར་བཏོན་ཏེ་ སྟོན་ནི། ༣. ཚེས་བཅུ་ ལོ་གསར་ ལ་སོགས་པའི་ དུས་ཆེན་ཚུ་ནང་ ན་གཞོན་ཚུ་ ཞུགས་ཐབས་ སྒྲིག་ནི། ༤. ན་གཞོན་གྱི་ དཔེ་སྟོན་ མི་ངོ་ (གླུ་པ། རྩེད་མོ་པ) ཚུ་གིས་ རང་གི་ ལམ་སྲོལ་ སྟོན་ནི། ༥. ཕ་མ་ཚུ་གིས་ ཁྱིམ་ནང་ལས་ར་ དཔེ་སྟོན་ འབད་ནི།
ཆ་སྙོམས། ཕྱི་པའི་ ཤེས་ཡོན་དང་ ལེགས་ཤོམ་ཚུ་ ལེན་ཆོག་རུང་ རང་གི་ ངོ་རྟགས་ མ་བརླག་པར་ བཞག་དགོ།
མཇུག་བསྡུ། འཕྲུལ་རིག་འདི་ ཉེན་ཁ་ཁོ་ར་ མེན་པར་ རང་གི་ ལམ་སྲོལ་ སྲུང་སྐྱོབ་ཀྱི་ ལག་ཆས་ཅིག་ཡང་ ཨིནམ་ལས་ ལེགས་ཤོམ་སྦེ་ ལག་ལེན་འཐབ་དགོ།', null, '[{"point": "མགོ་བཙུགས། བརྡ་དོན་འཕྲུལ་རིག་ (བརྙན་འཕྲིན། ཡོངས་འབྲེལ། མི་སྡེའི་བརྡ་ལམ) ལས་བརྟེན་ ན་གཞོན་ཚུ་ ཕྱི་པའི་ ལམ་སྲོལ་ལུ་ སྤྲོ་བ་ ཡར་སེང་འགྱོ་མི།", "marks": 4}, {"point": "ཐབས་ལམ་ ༤-༥ (འཕྲུལ་རིག་ ཉིད་ ལག་ལེན་འཐབ་སྟེ་ རང་གི་ ལམ་སྲོལ་ སྤེལ་ནི། སློབ་གྲྭ་ནང་ རིག་གཞུང་། ཚེས་བཅུ་དང་ ལོ་གསར་ནང་ ན་གཞོན་ཞུགས། དཔེ་སྟོན་ མི་ངོ། ཕ་མ་གི་ འགན་ཁུར) ཁུངས་དང་བཅས།", "marks": 15}, {"point": "ཕྱི་པའི་ ལེགས་ཤོམ་ཚུ་ ལེན་ཚུགས་རུང་ རང་གི་ ངོ་རྟགས་ མ་བརླག་ནི། (ཆ་སྙོམས)", "marks": 6}, {"point": "མཇུག་བསྡུ།", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically and against the page images: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'E1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'E1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 16.5, 1 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 9.0, 2 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 4.5, 3 from me_q where key = 'E1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་རའི་ལན་བྲིས། (སྐུགས་ ༥x༢=༡༠)

a) (New question) ཡོད་ དང་ འདུག་ གཉིས་ཀྱི་ ཁྱད་པར་ བྲིས་ཏེ་ དཔེར་བརྗོད་རེ་རེ་བཀོད། (2 marks)', 'a) ཡོད་འདི་ སླབ་མི་ རང་གིས་ ཧེ་མ་ལས་ར་ ཤེས་ཏེ་ ཡིད་ཆེས་ཡོད་མི་ (སྒེར་གྱི་ ཤེས་ཚད) ལུ་ ལག་ལེན་འཐབ་ཨིན། དཔེ། ང་ལུ་ དེབ་ ཡོད། འདུག་འདི་ མཐོང་སྟེ་ ཡང་ན་ ཐོས་ཏེ་ ད་རེས་ ཤེས་མི་ ཤེས་ཚད་ལུ་ ལག་ལེན་འཐབ་ཨིན། དཔེ། ཁོ་ཁྱིམ་ནང་ མི་ ལེ་ཤ་ འདུག (Grammar of Dzongkha p.114)', null, '[{"point": "ཡོད་ - སླབ་མི་ རང་གིས་ ཤེས་ཏེ་ ཡིད་ཆེས་ཡོད་མི་ (སྒེར་གྱི་ ཤེས་ཚད)། འདུག་ - མཐོང་སྟེ་ ཡང་ན་ ཐོས་ཏེ་ ཤེས་མི། (༡) དཔེ་ རེ་རེ་ (༡)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically and against the page images: compare it with the RCSC PDF.", "Grammar answers are Claude''s best attempt; check carefully.", "Parts a) and d) are new: the real a) (བདག་སྒྲུབ / གཞན་སྒྲུབ) repeats the 2020 paper and the real d) (the verse འདས་ལ་འཕུལ...) repeats the live 2022 paper."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2018-l1', 1, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'L1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'L1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 1.0, 1 from me_q where key = 'L1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་རའི་ལན་བྲིས། (སྐུགས་ ༥x༢=༡༠)

b) སྐྱིད་པའི་ཕ་ཡུལ་དགའ་ལྡན་ལྷ་ཡུལ་འདྲ།། བྱམས་བརྩེ་ཅན་གྱི་ཕ་མ་ལྷ་དང་འདྲ།། ཟེར་བའི་རྩོམ་ཚིག་རྐང་གཉིས་ལས་ དཔེ་དང་དཔེ་ཅན་ སོ་སོར་ངོས་འཛིན་འབད། (2 marks)', 'b) དཔེ་ - དགའ་ལྡན་ལྷ་ཡུལ་ (ཚིག་རྐང་དང་པ) ལྷ་ (ཚིག་རྐང་གཉིས་པ)། དཔེ་ཅན་ - སྐྱིད་པའི་ཕ་ཡུལ་ (ཚིག་རྐང་དང་པ) བྱམས་བརྩེ་ཅན་གྱི་ཕ་མ་ (ཚིག་རྐང་གཉིས་པ)། (འདྲ་ - མཚུངས་པ་གསལ་བྱེད)', null, '[{"point": "དཔེ་ - དགའ་ལྡན་ལྷ་ཡུལ་ / ལྷ། དཔེ་ཅན་ - སྐྱིད་པའི་ཕ་ཡུལ་ / བྱམས་བརྩེ་ཅན་གྱི་ཕ་མ།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically and against the page images: compare it with the RCSC PDF.", "Grammar answers are Claude''s best attempt; check carefully.", "Parts a) and d) are new: the real a) (བདག་སྒྲུབ / གཞན་སྒྲུབ) repeats the 2020 paper and the real d) (the verse འདས་ལ་འཕུལ...) repeats the live 2022 paper."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2018-l1', 2, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'L1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'L1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 1.0, 1 from me_q where key = 'L1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་རའི་ལན་བྲིས། (སྐུགས་ ༥x༢=༡༠)

c) ཐེ་ཚོམ་གསལ་བྱེད་ཀྱི་སྒྲ་༥ ལས་ གང་རུང་༤ གདམ་ཁ་རྐྱབ་སྟེ་ དཔེར་བརྗོད་རེ་རྐྱབས། (2 marks)', 'c) ག་ - ཁྱོད་ ག་ཏེ་ འགྱོ་ནི་ག? གོ་ - ཁྱོད་ ལཱ་ཚར་ཡི་གོ? ན་ - འདི་ ག་གི་ཨིན་ན? སྨོ་ - ཁོ་ ནངས་པ་ འོང་ནི་ཨིན་ན་སྨོ? (Grammar of Dzongkha p.113, 119, 125)', null, '[{"point": "ག་ གོ་ ན་ སྨོ་ (ས) ལས་ ༤ དཔེར་བརྗོད་དང་བཅས་ (རེ་ལུ་ ༠.༥)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically and against the page images: compare it with the RCSC PDF.", "Grammar answers are Claude''s best attempt; check carefully.", "Parts a) and d) are new: the real a) (བདག་སྒྲུབ / གཞན་སྒྲུབ) repeats the 2020 paper and the real d) (the verse འདས་ལ་འཕུལ...) repeats the live 2022 paper."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2018-l1', 3, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'L1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'L1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 1.0, 1 from me_q where key = 'L1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་རའི་ལན་བྲིས། (སྐུགས་ ༥x༢=༡༠)

d) (New question) བསྒྲུབས་ ཟེར་བའི་ ཚིག་འབྲུ་ནང་ སྔོན་འཇུག། མགོ་ཅན། མིང་གཞི། འདོགས་ཅན། རྗེས་འཇུག། ཡང་འཇུག་ ཚུ་ སོ་སོར་ ངོས་འཛིན་འབད། (2 marks)', 'd) སྔོན་འཇུག་ - བ། མགོ་ཅན་ - ས། མིང་གཞི་ - ག། འདོགས་ཅན་ - ར། རྗེས་འཇུག་ - བ། ཡང་འཇུག་ - ས།', null, '[{"point": "སྔོན་འཇུག་ - བ། མགོ་ཅན་ - ས། མིང་གཞི་ - ག (༡) འདོགས་ཅན་ - ར། རྗེས་འཇུག་ - བ། ཡང་འཇུག་ - ས། (༡)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically and against the page images: compare it with the RCSC PDF.", "Grammar answers are Claude''s best attempt; check carefully.", "Parts a) and d) are new: the real a) (བདག་སྒྲུབ / གཞན་སྒྲུབ) repeats the 2020 paper and the real d) (the verse འདས་ལ་འཕུལ...) repeats the live 2022 paper."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2018-l1', 4, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'L1d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'L1d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 1.0, 1 from me_q where key = 'L1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་རའི་ལན་བྲིས། (སྐུགས་ ༥x༢=༡༠)

e) རྣམ་དབྱེ་གསུམ་པ་དང་ རྣམ་དབྱེ་དྲུག་པ་གཉིས་ ཁྱད་པར་ཕྱེ་ཞིནམ་ལས་ དཔེར་བརྗོད་རེ་བྲིས། (2 marks)', 'e) རྣམ་དབྱེ་གསུམ་པ་ (བྱེད་སྒྲ) གིས་ བྱ་བ་ འབད་མི་ བྱེད་པ་པོ་ སྟོནམ་ཨིན། དཔེ། སློབ་དཔོན་གྱིས་ ཡི་གུ་ བྲིས་ཅི། རྣམ་དབྱེ་དྲུག་པ་ (འབྲེལ་སྒྲ) གིས་ མིང་ གཉིས་ཀྱི་ བར་ན་ འབྲེལ་བ་ སྟོནམ་ཨིན། དཔེ། རྒྱལ་ཁབ་ཀྱི་ ལམ་སྲོལ།', null, '[{"point": "གསུམ་པ་ - བྱེད་སྒྲ་ (བྱེད་པ་པོ་ སྟོན། གིས་ ཀྱིས་ གྱིས) དྲུག་པ་ - འབྲེལ་སྒྲ་ (འབྲེལ་བ་ སྟོན། གི་ ཀྱི་ གྱི) (༡) དཔེ་ རེ་རེ་ (༡)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically and against the page images: compare it with the RCSC PDF.", "Grammar answers are Claude''s best attempt; check carefully.", "Parts a) and d) are new: the real a) (བདག་སྒྲུབ / གཞན་སྒྲུབ) repeats the 2020 paper and the real d) (the verse འདས་ལ་འཕུལ...) repeats the live 2022 paper."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2018-l1', 5, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'L1e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'L1e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 1.0, 1 from me_q where key = 'L1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལས་སུ་བྱ་བ་ ཟེར་མི་འདི།', null, 'ལས་སུ་བྱ་བ་ (རྣམ་དབྱེ་གཉིས་པ) འདི་ བྱ་བ་ ཐོབ་ས་ (བྱ་བའི་ ཡུལ) གཙོ་བོར་བཏོན་མི་ཨིན། (Claude: check)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically and against the page images: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'K1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'K1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'བྱ་བའི་ཡུལ་གཙོ་བོར་བཏོན་ཏེ་བརྗོད་པའི་ཚིག་ལུ་གོ་ནི་ཨིན།', true, 1), ('B', 'བྱེད་པ་པོ་གཙོ་བོར་བཏོན་ཏེ་བརྗོད་པའི་ཚིག་ལུ་གོ་ནི་ཨིན།', false, 2), ('C', 'བྱེད་པ་པོ་གཙོ་བོར་མ་བཏོན་པར་བརྗོད་པའི་ཚིག་ལུ་གོ་ནི་ཨིན།', false, 3), ('D', 'བྱ་བའི་ཡུལ་གཙོ་བོར་མ་བཏོན་པར་བརྗོད་པའི་ཚིག་ལུ་གོ་ནི་ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྒྱུད་མངས་ ཟེར་བའི་སྐབས་ (མངས་) ཟེར་བའི་ཚིག་འབྲུ་ནང་གི་ ཡི་གུ་ མ་ འདི་ སྔོན་འཇུག་ རྗེས་འཇུག་ མིང་གཞི་ ཚུ་ལས་ ག་ཅི་ལུ་ཆ་བཞག་ནི་སྨོ?', null, 'མངས་ - མ་ (སྔོན་འཇུག) ང་ (མིང་གཞི) ས་ (རྗེས་འཇུག) - སྔོན་འཇུག་ ལྔ་ (ག་ ད་ བ་ མ་ འ) ནང་ལས་ ཨིན།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically and against the page images: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'K2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'K2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'དབྱངས་སྦེ་ཆ་བཞག་ནི་ཨིན།', false, 1), ('B', 'རྗེས་འཇུག་སྦེ་ཆ་བཞག་ནི་ཨིན།', false, 2), ('C', 'སྔོན་འཇུག་སྦེ་ཆ་བཞག་ནི་ཨིན།', true, 3), ('D', 'མིང་གཞི་སྦེ་ཆ་བཞག་ནི་ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འབྲེལ་སྒྲའི་ཕྲད་ ཀྱི་ གི་ གྱི་ འི་ ཡི་ ལྔ་ལས་ རྗེས་འཇུག་ ད་ བ་ ས་ གསུམ་གྱི་མཐའ་མར་འཇུག་མི་འདི།', null, 'ད་ བ་ ས་ གི་ མཐའ་མར་ ཀྱི། ག་ ང་ གི་ མཐའ་མར་ གི། ན་ མ་ ར་ ལ་ གི་ མཐའ་མར་ གྱི། མཐའ་མེད་ལུ་ འི་ / ཡི། (Grammar of Dzongkha p.103)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically and against the page images: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'K3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'K3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གི་ ཨིན།', false, 1), ('B', 'ཀྱི་ ཨིན།', true, 2), ('C', 'གྱི་ ཨིན།', false, 3), ('D', 'ཡི་ ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཚོང་རྐྱབ་པར་སོང་། ཟེར་མི་འདི།', null, 'རྐྱབ་པར་ - ཚོང་ རྐྱབ་ནིའི་ དོན་ལུ་ (དགོས་ཆེད) འགྱོ་ཡི་ ཟེར་ སྟོནམ་ཨིན།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically and against the page images: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'K4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'K4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'དགོས་ཆེད་ཀྱི་དཔེར་བརྗོད་ཨིན།', true, 1), ('B', 'འབྲེལ་སྒྲའི་དཔེར་བརྗོད་ཨིན།', false, 2), ('C', 'འབྱུང་ཁུངས་ཀྱི་དཔེར་བརྗོད་ཨིན།', false, 3), ('D', 'བྱེད་སྒྲའི་དཔེར་བརྗོད་ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ང་ལས་མོ་དྲག ཟེར་མི་འདི་ འབྱུང་ཁུངས།', null, 'ལས་ འདི་ ང་ དང་ མོ་ ག་བསྡུར་ (འགྲན་བསྡུར) འབད་མི་ འབྱུང་ཁུངས་ཨིན། (Claude: check)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically and against the page images: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'K5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'K5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རྒྱུ་མཚན་སྟོན་པ་ཨིན།', false, 1), ('B', 'ཆ་འདྲ་བ་ཨིན།', false, 2), ('C', 'སྡུད་པའི་སྒྲ་ཨིན།', false, 3), ('D', 'འགྲན་བསྡུར་སྟོན་པ་ཨིན།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'K5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་༥ བཀོད་ཡོད་མི་ག་རའི་ལན་བྲིས། (སྐུགས་ ༥x༡=༥)

a) (New question) ཆ་ཁྱབ་ ཟེར་མི་ ཚིག་ ལག་ལེན་འཐབ་སྟེ་ དཔེར་བརྗོད་ ༢ བྲིས། (1 mark)', 'a) ང་བཅས་ཆ་ཁྱབ་ ནངས་པ་ ལ་ཁར་ འགྱོ་ནི། སློབ་ཕྲུག་ཚུ་ཆ་ཁྱབ་ ཁྱམས་ནང་ འཛོམས་ཅི། (Grammar of Dzongkha p.99)', null, '[{"point": "ང་བཅས་ཆ་ཁྱབ་ འགྱོ་ནི། སློབ་ཕྲུག་ཚུ་ཆ་ཁྱབ་ འཛོམས་ཅི། (ཡང་ན་ འདྲ་མཚུངས)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'verb-tenses'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically and against the page images: compare it with the RCSC PDF.", "Parts a) to d) are new: the real a) (vocative particle) and c), d) could not be confirmed and the real b) (ཀྱིས after བ) repeats the 2020 paper."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2018-v1', 1, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'V1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'V1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 0.5, 1 from me_q where key = 'V1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'V1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་༥ བཀོད་ཡོད་མི་ག་རའི་ལན་བྲིས། (སྐུགས་ ༥x༡=༥)

b) (New question) ང་ ཁྱོད་ ཁོ་ གསུམ་གྱི་ མང་ཚིག་ བྲིས། (1 mark)', 'b) ང་ - ང་བཅས། ཁྱོད་ - ཁྱེད། ཁོ་ - ཁོང་། (Grammar of Dzongkha p.98)', null, '[{"point": "ང་བཅས། ཁྱེད། ཁོང་།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'verb-tenses'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically and against the page images: compare it with the RCSC PDF.", "Parts a) to d) are new: the real a) (vocative particle) and c), d) could not be confirmed and the real b) (ཀྱིས after བ) repeats the 2020 paper."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2018-v1', 2, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'V1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'V1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 0.5, 1 from me_q where key = 'V1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'V1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་༥ བཀོད་ཡོད་མི་ག་རའི་ལན་བྲིས། (སྐུགས་ ༥x༡=༥)

c) (New question) ཚིག་གི་ ལྡོག་ཟླ་ (ཟློག་ཚིག) བྲིས། མཁས་པ། མགོ། (1 mark)', 'c) མཁས་པ་ - བླུན་པོ། མགོ་ - མཇུག (DDC p.92, p.149)', null, '[{"point": "མཁས་པ་ - བླུན་པོ། མགོ་ - མཇུག", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'verb-tenses'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically and against the page images: compare it with the RCSC PDF.", "Parts a) to d) are new: the real a) (vocative particle) and c), d) could not be confirmed and the real b) (ཀྱིས after བ) repeats the 2020 paper."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2018-v1', 3, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'V1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'V1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 0.5, 1 from me_q where key = 'V1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'V1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་༥ བཀོད་ཡོད་མི་ག་རའི་ལན་བྲིས། (སྐུགས་ ༥x༡=༥)

d) (New question) ཞེ་ས་བྲིས། ཆུ། ཁྱིམ། (1 mark)', 'd) ཆུ་ - ཆབ། ཁྱིམ་ - གཟིམ་ཅུང་། (DDC p.249, p.79)', null, '[{"point": "ཆུ་ - ཆབ། ཁྱིམ་ - གཟིམ་ཅུང་།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'verb-tenses'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically and against the page images: compare it with the RCSC PDF.", "Parts a) to d) are new: the real a) (vocative particle) and c), d) could not be confirmed and the real b) (ཀྱིས after བ) repeats the 2020 paper."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2018-v1', 4, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'V1d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'V1d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 0.5, 1 from me_q where key = 'V1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'V1d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་༥ བཀོད་ཡོད་མི་ག་རའི་ལན་བྲིས། (སྐུགས་ ༥x༡=༥)

e) མཚུངས་པ་གསལ་བྱེད་ཀྱི་སྒྲ་ བཟུམ་ དང་ འདྲ་ གཉིས་བཙུགས་ཏེ་ རྒྱལ་ཁབ་དང་རྒྱལཔོ་ལུ་ བསྟོད་རྩོམ་ཚིག་རྐང་༢བྲིས། (1 mark)', 'e) དཔེ། འབྲུག་གི་ རྒྱལ་ཁབ་ ལྷ་ཡུལ་བཟུམ་ ཞི་བདེ་ཅན། མི་དབང་ རྒྱལཔོ་ ཕ་མ་དང་འདྲ་ བཀའ་དྲིན་ཆེ། (Claude''s example: check)', null, '[{"point": "ཚིག་རྐང་ ༢ - བཟུམ་ དང་ འདྲ་ ལག་ལེན། རྒྱལ་ཁབ་དང་ རྒྱལཔོ་ལུ་ བསྟོད་པ།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'verb-tenses'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically and against the page images: compare it with the RCSC PDF.", "Parts a) to d) are new: the real a) (vocative particle) and c), d) could not be confirmed and the real b) (ཀྱིས after བ) repeats the 2020 paper."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2018-v1', 5, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'V1e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'V1e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 0.5, 1 from me_q where key = 'V1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'V1e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'འོག་གི་ཡིག་རྒྱུགས་འདི་ ལེགས་ཤོམ་འབད་ ལྷག་ཞིནམ་ལས་ དྲི་བ་ ཀ་ ཁ་ ག་ ང་ གི་ལན་བྲི་དགོཔ་ཨིན།

༉ དེ་ཡང་ དུས་ནི་མི་འགྱུར་མི་རྣམས་འགྱུར་བ་ཡིན།། སྤྱོད་ངན་རང་གིས་བྱས་ནས་དུས་ངན་ཟེར།། ཟེར་གསུངས་དོ་བཟུམ་སྦེ་ ནམ་ཟླ་དུས་བཞིཔོ་འདི་ལུ་ འགྱུར་བ་གང་ཡང་མེདཔ་ཨིན་རུང་ མི་ངན་ཚུ་གིས་ མགུ་རུལཝ་ཧང་གིས་མ་ཚོར།། ཟེར་བའི་དཔེ་བཟུམ་སྦེ་ རང་གི་སེམས་ཁར་ འདྲེ་འཛུལཝ་ཨིནམ་རང་གིས་མ་ཚོར་བར་ གོངམ་དཔོན་དང་ བླམ་མཁནམ་ ཕམ་སྤུན་ཆ་གི་གདོང་ཁར་ ངོ་ཚ་མེད་པའི་ལཱ་ ལེ་ཤ་འབད་མི་ལུ་ མ་འོངས་པའི་གནས་སྟངས་ ཧ་མ་གོ་མི་ རང་གི་སེམས་རང་གིས་ བདག་འཛིན་འབད་མ་ཚུགས་མི་ མི་ཚུ་གིས་ཡང་དཔེ་ལྟ་སྟེ་ བྱ་སྤྱོད་ངན་པ་ལེ་ཤ་འབདཝ་ལས་ དུས་ངན་ཟེར་ སླབ་དགོ་མི་འདི་ དེ་ལས་བརྟེན་ཏེ་ཨིན་པས།

ད་རེས་ནངས་པར་ རྒྱལ་ཁབ་གོང་འཕེལ་གྱི་འགྱུར་བ་དང་འཁྲིལ་ཏེ་ འཕྲུལ་རིག་དང་ བརྡ་བརྒྱུད་ཚུ་ ཡར་རྒྱས་འགྱོ་བའི་དུས་ལུ་ དྲནམ་ཐེབས་ཅིག་བཏོན་ཏེ་ ལེགས་ཉེས་དབྱེ་བ་དཔྱད་དགོཔ་འདི་ ཁག་ཆེ། གལ་སྲིད་ རང་གིས་རང་ལུ་ ཤ་མ་ཚ་བར་ སྣང་མེད་ཀྱི་ལཱ་འབད་བ་ཅིན་ མཇུག་ལུ་ཕམ་ཤོས་ར་ རང་ཨིན།

ཕམ་དང་ སློབ་དཔོན་ལུ་འཚེར་བ་མེད་མི་ ན་གཞོན་ལ་ལུ་ཅིག་གིས་ ཁྲོམ་ཁར་ལས་ཕར་ དོན་ད་ག་ནི་ཡང་མེད་པར་ དོརམ་དང་ཁེན་འཇར་རྔམ་སི་སི་སྦེ་གྱོན་ མགུ་ཏོ་ཁའི་སྐྲ་ཚུ་ ཚོས་གཞི་མ་འདྲཝ་སྦེ་བཏང་སྟེ་ཡར་ལྷོང་ ཁ་ལས་བློའོ་ ག་རྔམ་སི་སི་སྦེ་སླབ་ ལཱ་ག་ནི་ཡང་མེད་པར་ སྤྱང་བཤལ་རྐྱབ་སྟེ་ འཐོབ་པ་ཅིན་ཨརཝ་རེ་རྐུ་ མ་ཐོབ་པ་ཅིན་ མགུ་སྐོར་དང་གཡོ་སྒྱུའི་ཐོག་ལས་ མི་བཅོམ་སྟེ་ དགའ་ལྡན་ལྷ་ཡུལ་དང་འདྲ་བའི་ རྒྱལ་ཁབ་ནང་ དགའ་སྐྱིད་སྐྱོང་སྟེ་སྡོད་མི་ མི་སེར་ཚུ་འདྲོག་བྱེལ་ལང་བཅུགཔ་ཨིན་པས།

དེ་བཟུམ་གྱི་སྤྱོད་ངན་འབད་མི་ མང་སུ་མང་སུ་འཐོན་པའི་བསྒང་ལས་ ལྷ་ཆོས་སྐྱོང་སྲུང་མ་ཚུ་ཡང་ཁྲོས་ཏེ་ རྒྱལ་ཁབ་ནང་ ལོ་ཕྱུགས་རྟག་ཏུ་མ་ལེགས་ ཆར་ཆུ་དུས་སུ་མ་འབབ་པར་ ནད་ཡམས་མུ་གེ་ལ་སོགས་པ་བྱུང་སྟེ་ མི་སེར་ཚུ་ལུ་དཀའ་ངལ་བྱུང་བཅུགཔ་མ་ཚད་ ལྷག་པར་དུ་ མི་སེར་སོ་ནམ་གྱི་ལཱ་ལུ་བརྟེན་སྡོད་མི་ཚུ་ དཀའ་སྡུག་མྱོང་བཅུགཔ་ཨིནམ་ལས་ དུས་ངན་ཟེར་མི་ཡང་ དེ་ལས་བརྟེན་ཏེ་ཨིན་པས།

དེ་འབདཝ་ལས་ རང་གིས་རང་ལུ་ཤ་ཚ་བསྐྱེད་དེ་ གོང་མ་ལུ་གོངམ་ཨིནམ་ཤེས་པའི་གུས་ཞབས་དང་ ཕམ་ལུ་ཞབས་ཏོག་ སྤུན་སྤུན་ཆ་ལུ་ བརྩེ་གདུང་དང་ ཆ་རོགས་ནང་དོག་ལུ་ བྱམས་བརྩེ་བསྐྱེད་དེ་ ཡ་རབས་བཟང་པོའི་ལཱ་ལུ་ བརྩོནམ་འདྲཝ་ཅིག་འབད་བ་ཅིན་ མི་ཀུན་གྱིས་དགའ་ནི་དང་ གོང་མའི་ཐུགས་ཁར་ཚུད་དེ་ ལཱ་ག་ཅི་འབད་རུང་ བྱ་བ་ལམ་འགྲོས་ལེགས་ཤོམ་འོང་ནི་ཨིན།

འཛམ་གླིང་ནང་ མི་རིགས་མ་འདྲཝ་ལེ་ཤ་ཡོད་པའི་ནང་ལས་ ང་བཅས་འབྲུག་ལུ་སྐྱེས་མི་ཚུ་ ཁ་རྗེ་གནམ་མེད་ས་མེད་བཟང་ཤོས་ཀྱི་གྱལ་ཁར་ ཆ་བཞག་དགོ། དེ་ཡང་ག་འཆརཔ་ཟེར་བ་ཅིན་ རྒྱལ་ཁབ་འདི་ འཛམ་གླིང་རྒྱལ་ཁབ་གཞན་དང་འཕྱདཔ་ད་ སའི་རྒྱ་ཚད་དང་ མི་སྟོབས་ འཕྲུལ་རིག་ལ་སོགས་པ་ ག་ཅིའི་ཐད་ལས་ཡང་ ཆུང་ཤོས་ཅིག་ཨིན་རུང་ རང་དབང་རང་བཙན་སྦེ་ཡོད་མི་འདི་ དང་པ་ལྷ་ཆོས་སྐྱོང་སྲུང་མའི་མཐུ་སྟོབས་དང་ གཉིས་པ་གདུང་བརྒྱུད་ལྷ་ལས་བྱོན་པའི་ མི་དབང་ཡབ་སྲས་ཚུ་གི་ སྐུ་བསོད་དབང་ཐང་ལུ་བརྟེན་ཏེ་ཨིནམ་ ང་བཅས་རང་འབྲུག་མི་ག་ར་གིས་ ཤེས་དགོཔ་ཁག་ཆེ།

འདི་བཟུམ་གྱི་རྒྱལ་ཁབ་ནང་སྐྱེས་རུང་ གཞན་ལུ་ཕན་བཏགས་ནི་ཕར་རང་བཞག་ རང་གིས་རང་ལུ་ཡང་ གོ་མ་ཆོད་པའི་ལཱ་འབད་བ་ཅིན་ ཕྱི་གཟུགས་འདི་མི་སྦེ་སྐྱེས་རུང་ ནང་གི་སེམས་འདི་ དུད་འགྲོ་དང་དབྱེ་བ་མེདཔ་ཨིནམ་ཤེས་དགོ། དེ་འབདཝ་ལས་ ང་བཅས་རང་ ག་ར་ཨིན་རུང་ མནོ་བསམ་ཐེབས་ཅིག་བཏང་སྟེ་ སྒྲིག་དང་མ་མཐུན་པའི་ལཱ་ཟེར་མི་འདི་ ར་ལས་མ་འབད་བར་བཞག་དགོཔ་དང་ གལ་སྲིད་གཞན་གྱིས་ ལཱ་ངན་གྱི་སྐོར་ལས་ སྐུལ་མ་འབད་རུང་ དེ་འཕྲོད་ལས་དྲན་པ་ནང་ན་བཀུག་སྟེ་ ལཱ་ངན་ཚུ་ནང་ ར་ལས་འབྲེལ་གཏོགས་འབད་ནི་མི་འོང་ ཟེར་ཞུ་ནི་ཨིན། (བྲིས་རྩོམ་འདི་གསར་རྩོམ་ཨིན་)

(ཀ) ༡) སྤྱོད་ངན་རང་གིས་བྱས་ནས་དུས་ངན་ཟེར།། ཟེར་མིའི་ཚིག་རྐང་ནང་ལས་ དུས་ངན་ཟེར་མི་འདི་ ག་ཅི་བཟུམ་ཅིག་ལུ་གོ་ནི་སྨོ? (སྐུགས་ 4)', 'ཡིག་རྒྱུགས་དང་འཁྲིལ་བ་ཅིན་ ནམ་ཟླ་ དུས་བཞི་ལུ་ འགྱུར་བ་ མེདཔ་ལས་ དུས་ངན་ཟེར་མི་འདི་ དུས་ཚོད་ ངན་པ་ མེན་པར་ མི་ཚུ་གིས་ རང་གིས་ སྤྱོད་ངན་ འབད་མི་ལས་ བརྟེན་ཏེ་ འབྱུང་བའི་ རྐྱེན་ངན་ཚུ་ལུ་ གོ་ནི་ཨིན། དཔེར་ན་ ལྷ་ཆོས་སྐྱོང་སྲུང་མ་ ཁྲོས་ཏེ་ ལོ་ཕྱུགས་ མ་ལེགས་ནི། ཆར་ཆུ་ དུས་སུ་ མ་འབབ་ནི། ནད་ཡམས་ མུ་གེ་ བྱུང་ནི་ ལ་སོགས་པའི་ དཀའ་ངལ་ཚུ་ཨིན།', null, '[{"point": "དུས་ངན་ - ནམ་ཟླ་དུས་ཚོད་ ངན་པ་ མེན་པར་ མི་ཚུ་གི་ སྤྱོད་ངན་ལས་ བརྟེན་ཏེ་ འབྱུང་བའི་ རྐྱེན་ངན།", "marks": 2}, {"point": "ཡིག་རྒྱུགས་ལས་ དཔེ་ - ལོ་ཕྱུགས་ མ་ལེགས། ཆར་ཆུ་ དུས་སུ་ མ་འབབ། ནད་ཡམས་མུ་གེ། མི་སེར་ལུ་ དཀའ་ངལ།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically and against the page images: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2018-cp', 1, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.0, 2 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཀ) ༢) དུས་བཞི་ རེ་རེ་བཞིན་དུ་ཐོ་བཀོད་དེ་ ནམ་ཟླ་དུས་བཞིཔོ་འདི་ མ་འགྱུརཝ་ཨིནམ་ ག་དེ་སྦེ་ ཤེས་ཚུགས་པས? ཁུངས་སྐྱེལ་ཏེ་བྲིས། (སྐུགས་ 4)', 'དུས་བཞི་ - དཔྱིད་ཀ། དབྱར་ཀ། སྟོན་ཀ། དགུན་ཀ། ལོ་ རེ་རེ་བཞིན་དུ་ དཔྱིད་ཀ་ལུ་ མེ་ཏོག་ བཞད་ནི། དབྱར་ཀ་ལུ་ ཆརཔ་ རྐྱབ་ནི། སྟོན་ཀ་ལུ་ ལོ་ཐོག་ སྨིན་ནི། དགུན་ཀ་ལུ་ གྲང་ནི་ ཟེར་ དུས་བཞི་ འདི་ རིམ་པ་བཞིན་ ཧེ་མ་བཟུམ་ ལོག་ ལོག་ འོངམ་ཨིན། དེ་ལས་ ནམ་ཟླ་ དུས་བཞི་ མ་འགྱུརཝ་ཨིནམ་ ཤེས་ཚུགས། འགྱུར་མི་འདི་ མི་ཚུ་གི་ བྱ་སྤྱོད་ཨིན། (དུས་ནི་མི་འགྱུར་མི་རྣམས་འགྱུར་བ་ཡིན།།)', null, '[{"point": "དུས་བཞི་ - དཔྱིད་ དབྱར་ སྟོན་ དགུན། (རེ་ལུ་ ༠.༥)", "marks": 2}, {"point": "ཁུངས་ - ལོ་ལྟར་ དུས་བཞི་ རིམ་བཞིན་ ལོག་ ལོག་ འོངམ་ཨིན། (དུས་ནི་མི་འགྱུར་ མི་རྣམས་འགྱུར) ཁ་གསལ།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically and against the page images: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2018-cp', 2, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.0, 2 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཀ) ༣) ང་བཅས་རའི་རྒྱལ་ཁབ་འདི་ རང་དབང་རང་བཙན་སྦེ་ཡོད་མི་འདི་ ག་ཅི་ལས་བརྟེན་ཏེ་ འོང་ནི་ཨིན་པས? (སྐུགས་ 4)', 'ཡིག་རྒྱུགས་དང་འཁྲིལ་བ་ཅིན་ འབྲུག་འདི་ སའི་རྒྱ་ཚད་ མི་སྟོབས་ འཕྲུལ་རིག་ ག་ཅིའི་ཐད་ལས་ཡང་ ཆུང་ཤོས་ཅིག་ཨིན་རུང་ རང་དབང་རང་བཙན་སྦེ་ ཡོད་མི་འདི་ དང་པ་ ལྷ་ཆོས་སྐྱོང་སྲུང་མའི་ མཐུ་སྟོབས་དང་ གཉིས་པ་ གདུང་བརྒྱུད་ ལྷ་ལས་ བྱོན་པའི་ མི་དབང་ཡབ་སྲས་ཚུ་གི་ སྐུ་བསོད་ དབང་ཐང་ལུ་ བརྟེན་ཏེ་ཨིན།', null, '[{"point": "ལྷ་ཆོས་སྐྱོང་སྲུང་མའི་ མཐུ་སྟོབས།", "marks": 2}, {"point": "གདུང་བརྒྱུད་ལྷ་ལས་བྱོན་པའི་ མི་དབང་ཡབ་སྲས་ཚུ་གི་ སྐུ་བསོད་དབང་ཐང་། (རྒྱལ་ཁབ་ ཆུང་རུང)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically and against the page images: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2018-cp', 3, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.0, 2 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཀ) ༤) ཡ་རབས་བཟང་པོའི་ལཱ་ཟེར་མི་འདི་ ལཱ་ག་ཅི་བཟུམ་འབད་མི་ལུ་སླབ་ནི་སྨོ? ༤ ཐོ་བཀོད་འབད། (སྐུགས་ 4)', '༡. གོང་མ་ལུ་ གུས་ཞབས་ འབད་ནི། ༢. ཕམ་ལུ་ ཞབས་ཏོག་ ཞུ་ནི། ༣. སྤུན་ཆ་ལུ་ བརྩེ་གདུང་ བསྐྱེད་ནི། ༤. ཆ་རོགས་ ནང་དོག་ལུ་ བྱམས་བརྩེ་ བསྐྱེད་ནི། (སྒྲིག་དང་ མཐུན་པའི་ ལཱ་ འབད་ནི་ ཡང་ ཆ་བཞག)', null, '[{"point": "ལཱ་ ༤ (རེ་ལུ་ ༡) - གོང་མ་ལུ་ གུས་ཞབས། ཕམ་ལུ་ ཞབས་ཏོག། སྤུན་ཆ་ལུ་ བརྩེ་གདུང་། ཆ་རོགས་ལུ་ བྱམས་བརྩེ། (ཡང་ན་ འདྲ་མཚུངས)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically and against the page images: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2018-cp', 4, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.0, 2 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཀ) ༥) འབྲུག་རྒྱལ་ཁབ་འདི་ནང་སྐྱེས་ཞིནམ་ལས་ མནོ་བསམ་ག་དེ་སྦེ་བཏང་སྟེ་ ལཱ་འབད་དགོཔ་ཨིན་ན? བསམ་འཆར་གྱལ་ཐིག་ ༤ ནང་བཅུད་བསྡུ་སྟེ་བྲིས། (སྐུགས་ 4)', '༡. འབྲུག་ནང་ སྐྱེས་མི་འདི་ བསོད་ནམས་ཨིནམ་ ཤེས་ཏེ་ རང་ལུ་ ཤ་ཚ་ བསྐྱེད་དགོ། ༢. སྒྲིག་དང་ མ་མཐུན་པའི་ ལཱ་ ར་ལས་ མ་འབད་བར་ བཞག་དགོ། ༣. གཞན་གྱིས་ ལཱ་ངན་ལུ་ སྐུལ་མ་ འབད་རུང་ དྲན་པ་ནང་ན་ བཀུག་སྟེ་ མ་ཞུགས་དགོ། ༤. གཞན་ལུ་ ཕན་པའི་ ལཱ་ འབད་དེ་ རྒྱལ་ཁབ་ལུ་ ཞབས་ཏོག་ ཞུ་དགོ།', null, '[{"point": "བསམ་འཆར་ ༤ (རེ་ལུ་ ༡) - རང་ལུ་ ཤ་ཚ། སྒྲིག་དང་ མ་མཐུན་པའི་ ལཱ་ མ་འབད། ལཱ་ངན་ལུ་ སྐུལ་མ་ འབད་རུང་ མ་ཞུགས། གཞན་ལུ་ ཕན་པ། (ཡང་ན་ འདྲ་མཚུངས) གྱལ་ཐིག་ ༤ ནང་", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically and against the page images: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2018-cp', 5, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.0, 2 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཁ) འོག་གི་དྲི་བ་རེ་ལུ་ ལན་བཞི་རེ་ཡོད་མི་ལས་ ལན་ངོ་མ་ག་ཨིན་མི་འདི་ གདམ་ཁ་རྐྱབ་སྟེ་ ལན་ཤོག་ནང་བྲིས། (སྐུགས་ ༥x༡=༥)
༡) འབྲུག་རྒྱལ་ཁབ་འདི་ ག་དེ་སྦེ་ཡོདཔ་སྨོ? ཀ འབྲས་ལྗོངས་དང་འདྲཝ་སྦེ་ཡོདཔ་ཨིན། ཁ རང་དབང་རང་བཙན་སྦེ་ཡོདཔ་ཨིན། ག རྔ་ཡབ་གླིང་དང་འདྲཝ་སྦེ་ཡོདཔ་ཨིན། ང རྡོ་རྗེ་གདན་དང་འདྲཝ་སྦེ་ཡོདཔ་ཨིན།
༢) ནད་གཞི་དང་ བཟའ་འཐུང་མ་ལང་པའི་དཀའ་ངལ་ཐོན་མི་ལུ། ཀ སྤྱང་ཀ་ཟེར་སླབ་ཨིན། ཁ དབུལ་ཕོངས་ཟེར་སླབ་ཨིན། ག ནད་ཡམས་མུ་གེ་ཟེར་སླབ་ཨིན། ང ནད་གཞི་གདུག་དྲག་ཟེར་སླབ་ཨིན།
༣) འོག་གི་ཚུ་ལས་ རྒྱལ་ཁབ་ནང་ སྟབས་མ་བདེཝ་བྱུང་བཅུག་མི་འདི་ག་ཨིན་པས? ཀ བྱ་སྤྱོད་ངན་པ་འབད་མི་ཚུ་ཨིན་པས། ཁ ཆང་དང་ཏམ་ཁུ་འཐུང་མི་ཚུ་ཨིན་པས། ག སྨྱོ་རྫས་ལག་ལེན་འཐབ་མི་ཚུ་ཨིན་པས། ང དཔེ་ཆ་ལེགས་ཤོམ་སྦེ་མ་ལྷབ་མི་ཚུ་ཨིན་པས།
༤) ཆོས་སྐྱོང་སྲུང་མ་ཁྲོས་ཟེར་མི་འདི། ཀ ཆོས་སྐྱོང་སྲུང་མ་ཁྲིད་ཞུ་ནི། ཁ ཆོས་སྐྱོང་སྲུང་མ་ཁྲུས་གནང་ནི། ག ཆོས་སྐྱོང་སྲུང་མ་ཐུགས་དགྱེས་ནི། ང ཆོས་སྐྱོང་སྲུང་མ་དགོངསམ་ཁྲེལ་ནི།
༥) རྒྱལ་ཁབ་ནང་ལོ་ཕྱུགས་རྟག་ཏུ་མ་ལེགས་མི་འདི། ཀ ལཱ་ལེགས་ཤོམ་མ་འབདཝ་ལས་བརྟེན་ཏེ་ཨིན། ཁ སའི་བཅུད་མེདཔ་ལས་བརྟེན་ཏེ་ཨིན། ག མི་ངན་གྱི་བྱ་སྤྱོད་ལས་བརྟེན་ཏེ་ཨིན། ང རྩྭ་ཆུ་མེདཔ་ལས་བརྟེན་ཏེ་ཨིན། (སྐུགས་ 5)', '༡) ཁ  ༢) ག  ༣) ཀ  ༤) ང  ༥) ག', null, '[{"point": "༡) ཁ", "marks": 1}, {"point": "༢) ག", "marks": 1}, {"point": "༣) ཀ", "marks": 1}, {"point": "༤) ང", "marks": 1}, {"point": "༥) ག", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically and against the page images: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2018-cp', 6, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 1.0, 3 from me_q where key = 'C6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ག) འོག་གི་མིང་ཚིག་ཚུ་གི་ དོན་དག་ཆ་འདྲཝ་ གོང་གི་ཡིག་རྒྱུགས་ནང་ལས་ འཚོལ་ཏེ་བྲིས། (སྐུགས་ ༥x༡=༥)
༡) མི་བཟང་། ༢) ཤུལ་ལས། ༣) འཇིགས་སྣང་། ༤) མནོ་མེད་སེམས་ཅན། ༥) ག་དེམ་ཅིག་སྦེ། (སྐུགས་ 5)', '༡) ཡ་རབས། (DDC p.870) ༢) མཇུག་ལུ། (p.988, 270) ༣) འདྲོག་བྱེལ། ༤) དུད་འགྲོ། ༥) གལ་སྲིད། (p.107) (Claude''s answers: check)', null, '[{"point": "༡) ཡ་རབས།", "marks": 1}, {"point": "༢) མཇུག་ལུ།", "marks": 1}, {"point": "༣) འདྲོག་བྱེལ།", "marks": 1}, {"point": "༤) དུད་འགྲོ།", "marks": 1}, {"point": "༥) གལ་སྲིད།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically and against the page images: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2018-cp', 7, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 1.0, 3 from me_q where key = 'C7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ང) འོག་གི་ མིང་ཚིག་ཚུ་གི་ གོ་དོན་བྲིས། (སྐུགས་ ༡x༥=༥)
༡) སྤྱོད་ངན། ༢) སྣང་མེད། ༣) སྤྱང་བཤལ། ༤) མགུ་སྐོར། ༥) སྐུལ་མ། (སྐུགས་ 5)', '༡) སྤྱོད་ངན་ - བྱ་སྤྱོད་ ངན་པ། (DDC p.547) ༢) སྣང་མེད་ - དོ་སྣང་ མེད་པ། (p.519) ༣) སྤྱང་བཤལ་ - ལཱ་ མེད་པར་ འཁྱམ་ནི། (p.543) ༤) མགུ་སྐོར་ - མི་ བསླུ་ནི། (p.147) ༥) སྐུལ་མ་ - འབད་ཟེར་ སྐུལ་ནི། (p.36)', null, '[{"point": "༡) སྤྱོད་ངན་ - སྤྱོད་ལམ་ / བྱ་སྤྱོད་ ངན་པ།", "marks": 1}, {"point": "༢) སྣང་མེད་ - དོ་སྣང་ / ཤ་ཚ་ མེད་པ།", "marks": 1}, {"point": "༣) སྤྱང་བཤལ་ - ལཱ་ མེད་པར་ ག་ཏེ་སྦེ་ འཁྱམ་ནི།", "marks": 1}, {"point": "༤) མགུ་སྐོར་ - མི་ བསླུ་ནི་ / མགོ་ སྐོར་ནི།", "marks": 1}, {"point": "༥) སྐུལ་མ་ - ལཱ་ཅིག་ འབད་ཟེར་ སྐུལ་ནི། (encourage, urge)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically and against the page images: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2018-cp', 8, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 1.0, 3 from me_q where key = 'C8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'translation', 'འོག་གི་དབྱིན་སྐད་ནང་ཡོད་མི་དོན་ཚན་འདི་ རྫོང་ཁའི་ནང་ སྐད་སྒྱུར་འབད་དགོཔ་ཨིན། (གནད་དོན་ཕོག་མ་ཕོག་དང་ གོ་རིམ་ སྡེབ་སྦྱོར་ལུ་བལྟ་སྟེ་ སྐུགས་བྱིན་ནི་) (སྐུགས་ ༡༥)

Free Education

The government provides free education to all children from pre-primary to class 10. Besides tuition, even stationery, textbooks, sports items, boarding facilities and meals are provided free based on needs. To ensure access to school within one hour walking distance, the government has established community primary schools in remote areas with the help of communities using locally available materials. Government support is provided in terms of building materials not available locally. Where it is not feasible to build community primary schools due to lack of a critical mass of students, the government has introduced extended classrooms, which are a branch of a school located closer to communities. Given the mountainous terrain and dispersed settlements, providing schools within walking distance is not always possible. Therefore, provision of free hostel facilities and school feeding programs continues to be a key incentive to encourage enrollment and retention, especially of girls in remote and difficult locations.

Non-Formal Education (NFE)

The Non-Formal Education program was introduced in the early 1990s with the objective of eradication of illiteracy. Currently, there are 13,160 learners taught by 756 instructors in 688 NFE centers. This program has had a positive impact, especially on rural women, who constitute two-third of the beneficiaries, in enabling them to read, write and participate effectively in development activities and the democratization process. The national literacy rate is currently assessed at 59.5% and the target is to achieve 70% by the end of the 10th FYP.', 'ལན་གྱི་དཔེ།
རིན་མེད་ཤེས་ཡོན།
གཞུང་གིས་ ཨ་ལོ་ཆ་མཉམ་ལུ་ སྔོན་འགྲོ་སློབ་རིམ་ལས་ སློབ་རིམ་ ༡༠ ཚུན་ཚོད་ རིན་མེད་ཤེས་ཡོན་ བྱིནམ་ཨིན། སློབ་སྟོན་ཁོ་ར་མེན་པར་ ཡིག་ཆས། སློབ་དེབ། རྩེད་ཆས། སྡོད་ཁྱིམ་གྱི་ མཐུན་རྐྱེན་དང་ ཁ་ཟས་ཚུ་ཡང་ དགོས་མཁོ་དང་འཁྲིལ་ཏེ་ རིན་མེད་སྦེ་ བྱིནམ་ཨིན། ཆུ་ཚོད་གཅིག་གི་ ཕྱེད་ལམ་ནང་ སློབ་གྲྭ་ཐོབ་ཐབས་ལུ་ གཞུང་གིས་ ཐག་རིང་སའི་ ས་གནས་ཚུ་ནང་ མི་སྡེ་ཚུ་གི་ རོགས་རམ་དང་ ས་གནས་ཀྱི་ ཅ་ཆས་ ལག་ལེན་འཐབ་སྟེ་ མི་སྡེ་ གཞི་རིམ་སློབ་གྲྭ་ཚུ་ བཙུགས་ཏེ་ཡོད། ས་གནས་ནང་ མ་ཐོབ་པའི་ བཟོ་སྐྲུན་ཅ་ཆས་ཚུ་ གཞུང་གིས་ རྒྱབ་སྐྱོར་འབདཝ་ཨིན། སློབ་ཕྲུག་ གྱངས་ཁ་ མ་ལངམ་ལས་ མི་སྡེ་ གཞི་རིམ་སློབ་གྲྭ་ བཙུགས་མ་ཚུགས་སར་ གཞུང་གིས་ རྒྱ་སྐྱེད་སློབ་ཁང་ ཟེར་ མི་སྡེ་དང་ ཉེ་བའི་སར་ སློབ་གྲྭ་ཅིག་གི་ ཡན་ལག་ཚུ་ བཙུགས་ཏེ་ཡོད། རི་ཁ་ཅན་གྱི་ ས་ཁོངས་དང་ ཁྱིམ་ཚང་ ཐག་རིང་སར་ ཡོདཔ་ལས་ ཕྱེད་ལམ་ནང་ སློབ་གྲྭ་ བཙུགས་ནི་འདི་ ཨ་རྟག་ར་ འབད་མ་ཚུགས། དེ་འབདཝ་ལས་ རིན་མེད་སྡོད་ཁྱིམ་དང་ སློབ་གྲྭའི་ ཟས་ཀྱི་ ལས་རིམ་ཚུ་ ཐོ་བཀོད་དང་ སློབ་གྲྭ་ནང་ སྡོད་ཐབས་ལུ་ ཁྱད་པར་དུ་ ཐག་རིང་དང་ དཀའ་ངལ་ཅན་གྱི་ ས་ཁོངས་ཀྱི་ བུམོ་ཚུ་ལུ་ སྐུལ་ཤུགས་ གལ་ཅན་ཅིག་སྦེ་ འཕྲོ་མཐུད་དེ་ཡོད།
སྲོལ་ལུགས་མིན་པའི་ཤེས་ཡོན།
སྲོལ་ལུགས་མིན་པའི་ཤེས་ཡོན་གྱི་ ལས་རིམ་འདི་ ཡི་གེ་མ་ཤེས་པ་ མེདཔ་བཟོ་ནིའི་ དམིགས་དོན་གྱི་ཐོག་ལས་ ༡༩༩༠ ཅན་གྱི་ འགོ་ལུ་ འགོ་བཙུགས་ཅི། ད་ལྟོ་ སྲོལ་ལུགས་མིན་པའི་ཤེས་ཡོན་ ལྟེ་བ་ ༦༨༨ ནང་ སློབ་སྟོན་པ་ ༧༥༦ གིས་ སློབ་མི་ ༡༣,༡༦༠ ལུ་ སློབ་སྟོན་འབད་དོ་ཡོད། ལས་རིམ་འདི་གིས་ ཁྱད་པར་དུ་ ཕན་ཐོབ་པ་ཚུ་ནང་ ཆ་ ༣ ལས་ ཆ་ ༢ ཡོད་མི་ གཡུས་ཀྱི་ ཨམ་སྲུ་ཚུ་ལུ་ ལྷག་ནི་ བྲི་ནི་དང་ གོང་འཕེལ་གྱི་ ལཱ་དང་ མང་གཙོའི་ བྱ་རིམ་ནང་ ནུས་ཅན་སྦེ་ བཅའ་མར་གཏོགས་ཚུགསཔ་བཟོ་སྟེ་ ཕན་ནུས་ལེགས་ཤོམ་ཅིག་ བྱུང་ཡོད། ད་ལྟོ་ རྒྱལ་ཡོངས་ཀྱི་ ཡི་གེ་ཤེས་ཚད་ བརྒྱ་ཆ་ ༥༩.༥ ཡོདཔ་དང་ ལོ་ལྔའི་འཆར་གཞི་ བཅུ་པའི་ མཇུག་ཚུན་ བརྒྱ་ཆ་ ༧༠ ལུ་ལྷོད་ནིའི་ དམིགས་ཚད་ཡོད།', null, '[{"point": "རིན་མེད་ཤེས་ཡོན་ - སྔོན་འགྲོ་ལས་ ༡༠ ཚུན། ཅ་ཆས་ (ཡིག་ཆས། སློབ་དེབ། རྩེད་ཆས། སྡོད་ཁྱིམ། ཟས) རིན་མེད། ཆུ་ཚོད་གཅིག་གི་ ཕྱེད་ལམ་ནང་ མི་སྡེ་ སློབ་གྲྭ། ས་གནས་ཅ་ཆས།", "marks": 5}, {"point": "རྒྱ་སྐྱེད་ སློབ་ཁང་ (extended classroom)། རི་ཁ་ དང་ ཁྱིམ་ཚང་ ཐག་རིང་། སྡོད་ཁྱིམ་དང་ སློབ་གྲྭའི་ ཟས་ཀྱི་ ལས་རིམ། བུམོ་ཚུ་ ཁྱད་པར།", "marks": 4}, {"point": "སྲོལ་ལུགས་མིན་པའི་ ཤེས་ཡོན་ - ༡༩༩༠ ཀྱི་ འགོ། ཡི་གེ་མ་ཤེས་པ་ མེད་པ་བཟོ་ནི། གྱངས་ཁ་ (༡༣༡༦༠ / ༧༥༦ / ༦༨༨)། གཡུས་ཀྱི་ ཨམ་སྲུ། བརྒྱ་ཆ་ ༥༩.༥ དང་ ༧༠།", "marks": 4}, {"point": "ཚིག་སྦྱོར་དང་ ཡིག་སྡེབ་ ངེས་བདེན།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'translation'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically and against the page images: compare it with the RCSC PDF.", "The figures (learners, centres, literacy rate, 10th FYP) are as printed in 2018: they are part of the text to translate, not current facts."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'T1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'T1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 8.5, 1 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 4.5, 2 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 2.0, 3 from me_q where key = 'T1';
commit;

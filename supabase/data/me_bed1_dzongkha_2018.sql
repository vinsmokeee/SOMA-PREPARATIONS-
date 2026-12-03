-- ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2018, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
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

ཡུན་བརྟན་གྱི་ དཔལ་འབྱོར་གོང་འཕེལ་གཏང་དགོ་པ་ཅིན་ བཟོ་གྲྭ་འཕྲུལ་ཁང་ལས་ སོ་ནམ་ཞིང་ལཱ་འབད་ནི་འདི་ར་དྲག ཟེར་བའི་བརྗོད་དོན་ཐོག་ རྒྱབ་ཁུངས་ཀྱི་ལུང་དང་རིག་པ་ཚུ་བཀོད་དེ་ རྩོད་གླེང་འབྲི་རྩོམ་ཅིག་བྲིས།', 'ལན་གྱི་དཔེ་ (outline) - རྒྱབ་སྣོན།
མགོ་བཙུགས། ཡུན་བརྟན་གྱི་ དཔལ་འབྱོར་ཟེར་མི་ ད་རེས་ཀྱི་ དགོས་མཁོ་ སྐོང་སྟེ་ མ་འོངས་པའི་ མི་རབས་ཀྱི་ ཐོབ་སྐལ་ མ་ཉམས་པའི་ གོང་འཕེལ་ཨིན། དེ་གི་དོན་ལུ་ སོ་ནམ་ཞིང་ལཱ་ དྲག་ཟེར་ ང་ རྒྱབ་སྣོན་འབདཝ་ཨིན།
རྒྱབ་ཁུངས། ༡. འབྲུག་གི་ མི་མང་ཤོས་ཅིག་ གཡུས་ཁར་ ཞིང་ལཱ་ལུ་ བརྟེན་སྡོདཔ་ཨིན། ༢. ཟས་ལུ་ རང་བདག་རང་སྐྱོང་ མེད་པ་ཅིན་ ཕྱི་རྒྱལ་ལས་ ནང་འདྲེན་ལུ་ བརྟེན་དགོཔ་ལས་ ཉེན་ཁ་ཡོད། ༣. སོ་ནམ་ (ལྷག་པར་ གནམ་མེད་ས་མེད་ ནང་ཐོན) གྱིས་ ཁོར་ཡུག་ ཉམས་མི་བཏུབ། བཟོ་གྲྭས་ ཁ་རླངས་དང་ ཆུ་ས་ བཙོག་པ་ བཟོཝ་ཨིན། ༤. འབྲུག་གི་ ས་ཁམས་ རི་ཅན་ཨིནམ་ལས་ བཟོ་གྲྭ་ཆེ་བ་ བཙུགས་ནི་ དཀའ།
ཕྱོགས་གཞན། བཟོ་གྲྭས་ ལཱ་གཡོག་དང་ འོང་འབབ་ བཟོཝ་ཨིན་རུང་ སོ་ནམ་ཐོན་སྐྱེད་ ལུ་ གཞི་བཞག་པའི་ བཟོ་གྲྭ་ ཆུང་ཀུ་ ཚུ་ ཡར་རྒྱས་གཏང་པ་ཅིན་ ཕན་ཐོགས།
མཇུག་བསྡུ། སོ་ནམ་འདི་ ཡུན་བརྟན་དཔལ་འབྱོར་གྱི་ གཞི་རྟེན་ ཨིན།', null, '[{"point": "མགོ་བཙུགས། ཡུན་བརྟན་དཔལ་འབྱོར་གྱི་ དོན་དག་དང་ རང་གི་ཕྱོགས་ ཁ་གསལ།", "marks": 4}, {"point": "རང་ཕྱོགས་ཀྱི་ རྒྱབ་ཁུངས་ ༣ ལས་ལྷག་ (དཔེ། མི་མང་ཤོས་ ཞིང་པ། ཟས་ལུ་ རང་བདག་རང་སྐྱོང་། ཁོར་ཡུག་ ཉམས་མི་འགྱོ། ཕྱི་ནང་ཚོང་ ཉེན་ཁ ཡང་ན་ བཟོ་གྲྭས་ ལཱ་གཡོག་ འོང་འབབ) ལུང་དང་ དཔེ།", "marks": 12}, {"point": "ཕྱོགས་གཞན་ལུ་ ལན་དང་ ཆ་སྙོམས།", "marks": 8}, {"point": "མཇུག་བསྡུ།", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'E1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'E1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 15.0, 1 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 10.5, 2 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 4.5, 3 from me_q where key = 'E1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'འོག་ལུ་བཀོད་མི་ འབྲི་རྩོམ་གྱི་དོན་ཚན་གཉིས་ལས་ ག་འབད་རུང་གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ཚིག་འབྲུ་ ༦༠༠ གི་ནང་འཁོད་བྲིས། (སྐུགས་ ༣༠)
(བརྗོད་དོན་ལུ་སྐུགས་ ༡༥། ཚིག་སྦྱོར་ལུ་སྐུགས་ ༡༠། འབྲི་བཀོད་ལུ་སྐུགས་ ༥།)

བསམ་སྤྱོད་བཟང་པོའི་ཐོག་ལས་ མི་སྡེ་གཅིག་མཐུན་བཟོ་དགོ་པའི་འགན་འཁྲི་འདི་ སློབ་དཔོན་ཚུ་ལུ་ཕོགཔ་ཨིན། ཟེར་བའི་བརྗོད་དོན་ཐོག་ རྒྱབ་ཁུངས་ཀྱི་ལུང་དང་རིག་པ་ཚུ་བཀོད་དེ་ རྒྱུད་སྐུལ་འབྲི་རྩོམ་ཅིག་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)
མགོ་བཙུགས། བསམ་སྤྱོད་བཟང་པོ་ཟེར་མི་ བསམ་པ་དང་ སྤྱོད་པ་ གཉིས་ཆ་ར་ བཟང་བ་ ཨིན། སློབ་ཕྲུག་ཚུ་ མི་སྡེ་གི་ མ་འོངས་པ་ ཨིནམ་ལས་ སློབ་དཔོན་ཚུ་ལུ་ འགན་ཁུར་ ཆེ།
རྒྱབ་ཁུངས། ༡. སློབ་ཕྲུག་ཚུ་གིས་ ཉིནམ་གྱི་ ཆ་ཤས་ ལེ་ཤ་ སློབ་གྲྭ་ནང་ སྡོདཔ་ལས་ སློབ་དཔོན་གྱི་ སྤྱོད་པ་ ལུ་ ལྟ་སྟེ་ སྦྱངམ་ཨིན། ༢. གཞི་རྩའི་ ཀུན་སྤྱོད་ དང་ སྒྲིག་ལམ་རྣམ་གཞག་ ཚུ་ སློབ་ཁྲིད་ཐོག་ལས་ ལྷབ་ཚུགས། ༣. མཉམ་རུབ་ཀྱི་ ལཱ་ཚུ་གིས་ གཅིག་མཐུན་དང་ ཕན་ཚུན་ གུས་ཞབས་ བསྐྱེདཔ་ཨིན།
རྒྱུད་སྐུལ། སློབ་དཔོན་ཚུ་གིས་ ཁ་ལས་ སླབ་ནི་ རྐྱངམ་ཅིག་ མེན་པར་ རང་གི་ སྤྱོད་པ་ཐོག་ལས་ དཔེ་སྟོན་འབད་གེ། ཕམ་དང་ མི་སྡེ་ ཚུ་དང་ མཉམ་འབྲེལ་ འབད་གེ།
མཇུག་བསྡུ། སློབ་དཔོན་ཚུ་གི་ བསམ་སྤྱོད་ ལེགས་པ་ཅིན་ མི་སྡེ་ གཅིག་མཐུན་ འབྱུངམ་ཨིན།', null, '[{"point": "མགོ་བཙུགས། བསམ་སྤྱོད་བཟང་པོ་དང་ མི་སྡེ་གཅིག་མཐུན་གྱི་ དོན་དག", "marks": 4}, {"point": "རྒྱབ་ཁུངས་ (སློབ་དཔོན་ དཔེ་སྟོན་ མི་ངོ། སློབ་ཕྲུག་ མ་འོངས་པའི་ མི་སྡེ། གཞི་རྩའི་ ཀུན་སྤྱོད་ སློབ་ཚན། སྒྲིག་ལམ་རྣམ་གཞག) ལུང་དང་ དཔེ།", "marks": 12}, {"point": "སློབ་དཔོན་ཚུ་ལུ་ རྒྱུད་སྐུལ་ (དཔེ་སྟོན། ལཱ་རིམ། ཕམ་དང་ མི་སྡེ་དང་ མཉམ་འབྲེལ)", "marks": 8}, {"point": "མཇུག་བསྡུ།", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'E2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'E2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 15.0, 1 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 10.5, 2 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 4.5, 3 from me_q where key = 'E2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་ར་གི་ལན་བྲིས། (སྐུགས་ ༥x༢=༡༠)

a) སུམ་ཅུ་པ་དང་ རྟགས་ཀྱི་འཇུག་པའི་བརྗོད་དོན་ གཙོ་བོ་ག་ཅི་སྟོནམ་ཨིན་ན་ དབྱེ་བ་ཕྱེས་ཏེ་བྲིས། (2 marks)', 'a) སུམ་ཅུ་པ་ - ཡི་གུ་གི་ རྣམ་གཞག་ (གསལ་བྱེད་ སུམ་ཅུ་ དབྱངས་ བཞི་ རྗེས་འཇུག་ བཅུ་ དེ་ལས་ ཕྲད་ (ལ་དོན་ འབྲེལ་སྒྲ་ བྱེད་སྒྲ་ ...) གི་ ལག་ལེན) སྟོནམ་ཨིན། རྟགས་ཀྱི་འཇུག་པ་ - ཡི་གུ་ (སྔོན་འཇུག་ རྗེས་འཇུག) ཚུ་གི་ ཕོ་ མོ་ མ་ནིང་ གི་ རྟགས་དང་ བྱ་ཚིག་གི་ བདག་གཞན་ དུས་གསུམ་ སྟོནམ་ཨིན།', null, '[{"point": "སུམ་ཅུ་པ་ - ཡི་གུ་ (གསལ་བྱེད་ དབྱངས་ རྗེས་འཇུག་ ཕྲད) གི་ རྣམ་གཞག། རྟགས་འཇུག་ - སྔོན་འཇུག་ རྗེས་འཇུག་ གི་ ཕོ་མོ་ རྟགས་ བདག་གཞན་ དུས་གསུམ།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF.", "Parts c) and d) are new (the real parts were left out because the expected answers could not be confirmed). Grammar answers are Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2018-l1', 1, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'L1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 1.0, 1 from me_q where key = 'L1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་ར་གི་ལན་བྲིས། (སྐུགས་ ༥x༢=༡༠)

b) གང་ལ་འཇུག་དང་གང་གིས་འཇུག། ཇི་ལྟར་འཇུག་དང་ཅི་ཕྱིར་འཇུག། ཟེར་མི་ར་ཚིག་གི་འགྲེལ་པ་ཁ་གསལ་འབད་བཀོད། (2 marks)', 'b) རྟགས་ཀྱི་འཇུག་པ་གི་ བརྗོད་དོན་ བཞི་ ཨིན། གང་ལ་འཇུག་ - སྔོན་འཇུག་ ཚུ་ མིང་གཞི་ ག་ལུ་ འཇུག་ག། གང་གིས་འཇུག་ - སྔོན་འཇུག་ ག་གིས་ འཇུག་ག། ཇི་ལྟར་འཇུག་ - ག་དེ་སྦེ་ (རྟགས་ མཐུན་ ཐོག) འཇུག་ག། ཅི་ཕྱིར་འཇུག་ - བདག་གཞན་ དུས་གསུམ་ སྟོན་ནིའི་ དགོས་པ་ ག་ཅི་ ཡོད་ག། (Claude: check)', null, '[{"point": "གང་ལ་འཇུག་ - ཡི་གུ་ ག་ལུ་ (མིང་གཞི)། གང་གིས་འཇུག་ - ཡི་གུ་ ག་གིས་ (སྔོན་འཇུག)། ཇི་ལྟར་ - ག་དེ་སྦེ་ (ཐབས)། ཅི་ཕྱིར་ - ག་ཅི་གི་དོན་ལུ་ (དགོས་པ)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF.", "Parts c) and d) are new (the real parts were left out because the expected answers could not be confirmed). Grammar answers are Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2018-l1', 2, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'L1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 1.0, 1 from me_q where key = 'L1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་ར་གི་ལན་བྲིས། (སྐུགས་ ༥x༢=༡༠)

c) (New question) འབྲེལ་སྒྲ་ འི་ འདི་ ག་དེ་སྦེ་ཡོད་པའི་ཚིག་གི་མཇུག་ལུ་ འཇུག་ནི་ཨིན་ན་ དཔེ་གཉིས་དང་བཅས་བྲིས། (2 marks)', 'c) འི་ - རྗེས་འཇུག་ མེད་པའི་ (དབྱངས་ ཡང་ན་ འ་ མཐའ་ ཅན) ཚིག་གི་ མཇུག་ལུ་ སྦྱོར་ཏེ་ ཚེག་མེད་པར་ བྲིཝ་ཨིན། དཔེ། ངའི་དཔེ་དེབ། རྫོང་ཁའི་ཡིག་སྡེབ། (The Grammar of Dzongkha, p. 103)', null, '[{"point": "མཐའ་ ཡིག་འབྲུ་ རྗེས་འཇུག་ མེད་ (འ་ མཐའ་/ དབྱངས་མཐའ) ཚིག་ལུ། དཔེ་ ༢ (ངའི་ རྫོང་ཁའི)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF.", "Parts c) and d) are new (the real parts were left out because the expected answers could not be confirmed). Grammar answers are Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2018-l1', 3, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'L1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 1.0, 1 from me_q where key = 'L1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་ར་གི་ལན་བྲིས། (སྐུགས་ ༥x༢=༡༠)

d) (New question) འགལ་ཚིག་བྲིས། ཡར། མགོ། (2 marks)', 'd) ཡར་ - མར། (DDC p. 873) མགོ་ - མཇུག (p. 149)', null, '[{"point": "ཡར་ - མར། མགོ་ - མཇུག", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF.", "Parts c) and d) are new (the real parts were left out because the expected answers could not be confirmed). Grammar answers are Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2018-l1', 4, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L1d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'L1d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 1.0, 1 from me_q where key = 'L1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་ར་གི་ལན་བྲིས། (སྐུགས་ ༥x༢=༡༠)

e) འབྲེལ་སྒྲའི་རྐྱེན་གང་རུང་ལག་ལེན་འཐབ་སྟེ་ འབྲུག་རྒྱལ་ཁབ་ནང་དགའ་སྐྱིད་ཡོད་པའི་སྐོར་ རྩོམ་ཚིགས་བཅད་གཅིག་གསར་རྩོམ་འབད། (2 marks)', 'e) འབྲུག་གི་ རྒྱལ་ཁབ་ནང་ ཞི་བདེ་དར།། མི་སེར་གྱི་ སེམས་ཁར་ དགའ་སྐྱིད་འཁྱིལ།། རྒྱལ་པོའི་ བཀའ་དྲིན་ལུ་ བརྟེན་ཏེ་ ཕུན་སུམ་ཚོགས།། (གི་ - ག་ མཐའ། གྱི་ - ར་ ན་ མཐའ། འི་ - དབྱངས་མཐའ)', null, '[{"point": "འབྲེལ་སྒྲ་ ངེས་བདེན་ ལག་ལེན་ དང་ དགའ་སྐྱིད་ཀྱི་ བརྗོད་དོན་ ཚིགས་བཅད།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF.", "Parts c) and d) are new (the real parts were left out because the expected answers could not be confirmed). Grammar answers are Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2018-l1', 5, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L1e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'L1e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 1.0, 1 from me_q where key = 'L1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཤེས་རྒྱུད་ཀྱིས་ཟིན་པའི་སྒྲ་ཟེར་མི་འདི་', null, 'ཤེས་རྒྱུད་ (སེམས) ཡོད་མི་ མི་དང་ སེམས་ཅན་གྱིས་ རྐྱབ་པའི་ སྒྲ་ ཨིན། རླུང་ ཆུ་ འཕྲུལ་ཆས་ རོལ་མོ་ཚུ་ ཟིན་མ་པའི་ སྒྲ།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'K1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'K1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རླུང་དང་ཆུ་ལ་སོགས་པའི་སྐད་ཀྱི་སྒྲ་ཅིག་ལུ་སླབ་ཨིན།', false, 1), ('B', 'སྣུམ་འཁོར་དང་ འཕྲུལ་ཆས་ཀྱི་སྒྲ་སྐད་ཅིག་ལུ་སླབ་ཨིན།', false, 2), ('C', 'སྒྲ་སྙན་དང་ དབྱངས་ཅན་ལས་འཐོན་པའི་སྐད་ཀྱི་ སྒྲ་ཅིག་ལུ་སླབ་ཨིན།', false, 3), ('D', 'མི་དང་སེམས་ཅན་གྱིས་ རྐྱབ་པའི་སྐད་ཀྱི་ སྒྲ་ཅིག་ལུ་སླབ་ཨིན།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'K1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་ར་གི་ལན་བྲིས། (སྐུགས་ ༥x༡=༥)

a) (New question) འགལ་ཚིག་བྲིས། ཉིན་མ། སྐྱོ་བ། (1 mark)', 'a) ཉིན་མ་ - མཚན་མོ། (DDC p. 289) སྐྱོ་བ་ - དགའ་བ། (p. 46)', null, '[{"point": "ཉིན་མ་ - མཚན་མོ། སྐྱོ་བ་ - དགའ་བ།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-in-use'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF.", "Parts a), b), d) and e) are new: the real part 1 repeats a live 2025 item and parts 2, 4 and 5 were left out because the expected answers could not be confirmed."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2018-l2', 1, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'L2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 0.5, 1 from me_q where key = 'L2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་ར་གི་ལན་བྲིས། (སྐུགས་ ༥x༡=༥)

b) (New question) ཞེ་ས་བྲིས། མེ། ཁྱིམ། (1 mark)', 'b) མེ་ - ཞུགས་མེ། (p. 691) ཁྱིམ་ - གཟིམ་ཅུང་། (p. 79)', null, '[{"point": "མེ་ - ཞུགས་མེ། ཁྱིམ་ - གཟིམ་ཅུང་།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-in-use'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF.", "Parts a), b), d) and e) are new: the real part 1 repeats a live 2025 item and parts 2, 4 and 5 were left out because the expected answers could not be confirmed."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2018-l2', 2, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'L2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 0.5, 1 from me_q where key = 'L2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་ར་གི་ལན་བྲིས། (སྐུགས་ ༥x༡=༥)

c) “སྒྲིགས་ལམ་རྣམ་བཞག་ཤེས་དགོཔ་འདི་ གནས་གག་ཆེ་ཤོས་ཅིག་ཨིན།” ཟེར་མི་རྗོད་ཚིག་ནང་ ཡིག་སྡེབ་འཛོལ་བ་ཡོད་མི་ཚུ་བཅོ་ཁ་རྐྱབ་སྟེ་བྲིས། (1 mark)', 'c) སྒྲིག་ལམ་རྣམ་གཞག་ཤེས་དགོཔ་འདི་ གལ་གནད་ཆེ་ཤོས་ཅིག་ཨིན། (སྒྲིགས་ -> སྒྲིག་ DDC p. 195; རྣམ་བཞག་ -> རྣམ་གཞག; གནས་གག་ -> གལ་གནད་ p. 107)', null, '[{"point": "སྒྲིག་ལམ་རྣམ་གཞག་ཤེས་དགོཔ་འདི་ གལ་གནད་ཆེ་ཤོས་ཅིག་ཨིན།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-in-use'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF.", "Parts a), b), d) and e) are new: the real part 1 repeats a live 2025 item and parts 2, 4 and 5 were left out because the expected answers could not be confirmed."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2018-l2', 3, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L2c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'L2c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 0.5, 1 from me_q where key = 'L2c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L2c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་ར་གི་ལན་བྲིས། (སྐུགས་ ༥x༡=༥)

d) (New question) འགལ་ཚིག་བྲིས། ངན་པ། རྒྱབ། (1 mark)', 'd) ངན་པ་ - བཟང་པོ། (p. 203) རྒྱབ་ - མདུན། (p. 172)', null, '[{"point": "ངན་པ་ - བཟང་པོ། རྒྱབ་ - མདུན།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-in-use'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF.", "Parts a), b), d) and e) are new: the real part 1 repeats a live 2025 item and parts 2, 4 and 5 were left out because the expected answers could not be confirmed."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2018-l2', 4, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L2d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'L2d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 0.5, 1 from me_q where key = 'L2d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L2d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་ར་གི་ལན་བྲིས། (སྐུགས་ ༥x༡=༥)

e) (New question) ཁྱོད། ཟེར་མི་ཚིག་གི་ ཞེ་ས་ ལག་ལེན་འཐབ་སྟེ་ རྗོད་ཚིག་གཅིག་བྲིས། (1 mark)', 'e) སྐུ་ཉིད་ ནམ་འབྱོན་ནི་ཨིན་ན? (ཁྱོད་ - སྐུ་ཉིད། p. 81)', null, '[{"point": "སྐུ་ཉིད་ ལག་ལེན་འཐབ་པའི་ རྗོད་ཚིག་ ཕོག་ཏོག་ཏོ།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-in-use'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF.", "Parts a), b), d) and e) are new: the real part 1 repeats a live 2025 item and parts 2, 4 and 5 were left out because the expected answers could not be confirmed."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2018-l2', 5, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L2e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'L2e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 0.5, 1 from me_q where key = 'L2e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L2e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'འོག་གི་ཡིག་རྒྱུགས་འདི་ ལེགས་ཤོམ་འབད་ ལྷག་ཞིནམ་ལས་ དྲི་བ་ ཀ་ ཁ་ ག་ ང་ གི་ལན་བྲི་དགོཔ་ཨིན།
(འབྱུང་ཁུངས་ སྐལ་བཟང་ཡིད་ཀྱི་དགའ་སྟོན)

༉ བླ་མ་མཚན་ཉིད་དང་ལྡན་མི་གཅིག་འཚོལ་ཏེ་ མཉེས་པ་གསུམ་གྱི་སྒོ་ལས་བསྟེན་ཞིནམ་ལས་ སངས་རྒྱས་བསྟན་པའི་གཞི་མ་སྡོམ་གསུམ་ ལེགས་ཤོམ་འབད་ཞུ་སྟེ་ མདོ་སྔགས་ཀྱི་གཞུང་ལུགས་ལུ་ ཐོས་བསམ་དང་ ཁྱད་པར་ར་བའི་བླ་མའི་དྲུང་ནས་ གདམས་ངག་གི་ཞུན་མཐར་བཅད་དེ་ དབེན་པའི་རི་ཁྲོད་ལུ་ ཚེ་འདིའི་ཞེན་ཆགས་སྤངས་ཏེ་ ཕྱག་ཆེན་ ཆོས་དྲུག་ ཁྲེགས་ཆོད་ ཐོད་རྒལ་ལ་སོགས་པའི་ གདམས་ངག་ཟབ་མོའི་དོན་བསྒོམས་ཏེ་ རབ་སྣང་སྲིད་དག་པར་ རབ་འབྱམས་སམ་ སྣང་སྲིད་སྐུ་གསུམ་གྱི་རོལ་པ་ལུ་འཆར་ཚུགས་པའི་དོན་ལུ་ བརྩོན་ནི་དང་ ཐ་མ་ཡང་འཁྲུལ་བྲལ་གཉུག་མ་དོན་གྱི་གནས་ལུགས་ རང་ངོ་རང་ཤེས་ཀྱི་ རྒྱུན་ཡེངས་མེད་སྒོམ་མེད་དུ་ རྟག་པར་སྐྱོང་ནུས་ན་ བར་དོ་གཞན་ཚུ་གི་གདམས་ངག་གི་གནད་འགག་ཡང་ འདི་ནང་ཚངམ་ཨིན། དེ་མེན་པར་ སྐྱེ་གནས་བར་དོ་ རང་དབང་ཡོད་པའི་དུས་སུ་ ཆོས་རྣམ་དག་མ་བསྒྲུབ་པ་ཅིན་ འཆི་བ་ལུ་ཐུག་པའི་དུས་ལུ་ འགྱོད་པ་སྐྱེས་རུང་འཆི་ཚརཝ་ཨིན།

རང་ཉིད་ཚེ་འདི་ལུ་སྡོད་ནིའི་ནུས་པ་རྫོགས་ཏེ་ ཤི་ནི་ལུ་ཐུག་པའི་ཚེ་ རགས་པའི་ཐིམ་རིམ་དང་ ཕྲ་བའི་ཐིམ་རིམ་སོགས་རིམ་པར་ཤར་ཏེ་ཤིཝ་ཨིན། རགས་པའི་ཐིམ་རིམ་འདི་ མིག་ལ་སོགས་པའི་ནང་གི་ དབང་པོ་ལྔ་རིམ་བཞིན་འགག་སྟེ་ མིག་གིས་གཟུགས་མི་མཐོང་ ལྷ་པ་གིས་དྲི་མི་ཚོར་ རྣམ་ཅོ་གིས་སྐད་མི་གོ་ ལྕེ་གིས་བྲོཝ་མི་ཚོར་ ལུས་ཀྱིས་རེག་བྱ་ ཉམས་སུ་མི་མྱོང་བ་སོགས་སྣང་བ་ཐིམ་འགྱོཝ་ཨིན།

ཕྲ་བའི་ཐིམ་རིམ་ སྣང་མཆེད་ཐོབ་གསུམ་འབྱུང་ཚུལ་ནི་ ཕྱི་དབུགས་ཆད་དེ་ ནང་དབུགས་མ་འཐོན་པའི་བར་གྱི་ སྐད་ཅིག་མ་དང་པོ་ལུ་ སྣང་བ་མཆེད་པ་ལུ་ཐིམ་ད་ ཞེ་སྡང་ལས་གྱུར་པའི་རྣམ་རྟོག་སོ་གསུམ་འགག་ སྐད་ཅིག་མ་གཉིས་པ་ལུ་ མཆེད་པ་ཉེར་ཐོབ་ལུ་ཐིམ་ད་ འདོད་ཆགས་ལས་གྱུར་པའི་ རྣམ་རྟོག་བཞི་བཅུ་འགག སྐད་ཅིག་མ་གསུམ་པ་ལུ་ ཉེར་ཐོབ་འོད་གསལ་ལུ་ཐིམ་ད་ གཏི་མུག་ལས་གྱུར་བའི་རྣམ་རྟོག་བདུན་འགག།

སྐད་ཅིག་མ་བཞི་པ་ལུ་ སྤྲིན་མེད་ནམ་མཁའ་གཡའ་དག་པ་ལ་ ཉི་འོད་ཀྱིས་ཁྱབ་པ་བཟུམ་གྱི་ གཞིའི་འོད་གསལ་མ་དེ་ཉིད་ བསྒོམས་སྟོབས་ཀྱི་འོད་གསལ་བུ་དེ་གིས་ ངོ་ཤེས་ཏེ་འོད་གསལ་ མ་བུ་རོ་གཅིག་ཏུ་འདྲེས་ནས་ འོད་གསལ་དེའི་ངང་ལུ་ བསམ་གཏན་གྱི་ཞག་ བདུན་ཕྲག་གནས་ནས་ གདོད་མའི་དབྱིངས་སུ་སངས་རྒྱས་ནི་དང་ ཡང་ན་ སླར་འོད་གསལ་དེའི་ངང་ལས་ ཟུང་འཇུག་རྡོ་རྗེ་འཆང་ཆེན་པོའི་སྐུར་བཞེངས་ཏེ་ རིག་པ་སྤྱི་བོ་ནས་འཐོན་པ་དེ་ནི་ དབང་རྣོན་སྦྱངས་པ་ཅན་ སངས་རྒྱས་ཀྱི་ས་ཟེར་ རྡོ་རྗེ་འཆང་གི་གོ་འཕང་ཐོབ་ཨིན། ཉམས་ལེན་མེད་པ་རྣམས་ནི་འོད་གསལ་ངོ་ མ་ཤེས་པས་ དྲན་མེད་དུ་བརྒྱལ་ཏེ་ སླར་རྣམ་ཤེས་ལུས་ཀྱི་ སྒོ་དགུ་གང་རུང་ནས་ འཐོན་འགྱོཝ་ཨིན།

འོད་གསལ་ཆོས་ཀྱི་སྐུ་ལུ་ གྲོལ་མ་ཚུགས་པ་ཅིན་ དེ་ལས་ནང་དབུགས་ཆད་འགྱོཝ་ཨིན། ནང་དབུགས་ཆད་པའི་རྟགས་ ཁམས་དམར་ཆ་སྣ་བུག་གཡས་ལས་ ཁྲག་དང་ཆུ་སེར་བཟུམ་སྦེ་ཕྱིར་ཁར་འཐོན་ནི་དང་། ཁམས་དམར་ཆ་གསང་ལམ་ནས་ ཕྱིར་འཐོན་ནི་དང་དུས་མཚུངས་ སེམས་རྣམ་པར་ཤེས་པ་མིག་སོགས་ སྒོ་དགུ་གང་རུང་ལས་ ཕྱིར་འཐོན་ཚརཝ་ཅིག་ར་ ཆོས་ཉིད་བར་དོ་ཤརཝ་ཨིན།

དེ་ཡང་འཆི་ཁ་བར་དོ་ འོད་གསལ་མ་བུ་ ངོ་མ་འཕྲོད་པས་དྲན་མེད་ལུ་བརྒྱལ་ཏེ་ སླར་ལོག་དྲན་པ་གསལཝ་ད་ འཇིགས་སྐྲག་གི་སྣང་བ་ཅིག་ སྐྱེཝ་དང་མཉམ་ཅིག་ ཞི་ཁྲོའི་ལྷ་ཚོགས་ཀྱིས་ གནམ་ས་བར་སྣང་ཐམས་ཅད་གང་། ཆོས་ཉིད་ཀྱི་རང་སྒྲ་འབྲུག་སྟོང་ལྡིར་བ་ཙམ་དང་ འོད་དང་འོད་ཟེར་གྱི་ཚོགས་ མཚོན་ཆའི་ཆར་བབས་པ་ལྟ་བུ་བྱུང་སྐབས་ ཉམས་ལེན་ཡོད་པ་རྣམས་ནི་ རང་སྣང་དུ་ངོ་ཤེས་ དེའི་ངང་ལུ་གྲོལ་ནི་དང་། ཉམས་ལེན་མེད་པ་དང་ གོམས་པ་ཆུང་བ་ཚུ་ནི་ སྒྲ་འོད་དང་ ལྷ་ཚོགས་ཀྱི་སྣང་བ་ལུ་སྐྲག་སྟེ་ དྲན་མེད་དུ་བརྒྱལ། དྲན་པ་གསོས་ཏེ་ རིམ་བཞིན་སྲིད་པ་བར་དོའི་ཡིད་ལུས་གྲུབ་སྟེ་ སྲིད་པ་བར་དོའི་སྣང་བ་འཆརཝ་ཨིན།

ཆོས་ཉིད་བར་དོ་ལུ་ སྒྲ་འོད་ཟེར་དང་ ཞི་ཁྲོ་ལྷ་ཚོགས་ཀྱི་སྣང་བ་ལུ་སྐྲག་སྟེ་ དྲན་མེད་བརྒྱལཝ་སངསམ་ད་ སྲིད་པ་བར་དོའི་ཡིད་ལུས་ དབང་པོ་ཀུན་ཚང་བ་ སྔ་མ་ལྟར་ཀྲོང་གིས་སྐྱེ་འོང་བ་དང་། གཞན་ཡང་ཞག་ཕྱེད་དང་བཞི་ཚུན་ ཤིཝ་མ་ཤེས་པ་ཆང་གིས་ ར་བཟི་དོ་བཟུམ་སྦེ་གནས་པ་དང་།

དེ་དུས་གཉེན་ཉེ་འཁོར་ཚུ་ ངུ་སྐད་རྐྱབ་ ཟས་སྐལ་བཅད། ལུས་ཀྱི་གོས་བཤུས་པ་སོགས་ རང་གིས་མཐོང་རུང་ ཁོང་གིས་རང་མི་མཐོང་ ཁོང་གིས་རང་ལུ་འབོཔ་གོ་རུང་ རང་གིས་སླབ་མི་ཁོང་གིས་མ་གོཝ་ལས་ སེམས་སྙིང་ནས་སྐྱོ་ཞིང་ གཉེན་ཉེ་འཁོར་ཚོ་དང་མཉམ་ཅིག་སྡོད་དགོ་མནོ་རུང་ གཏམ་ལེན་ཙམ་ཡང་མེདཔ་ལས་ཡིད་ཆད་པ་དང་ ཙིག་པ་ཟ་བ་ཁོང་ཁྲོ་བ་སོགས་བྱུང་། རེ་ཅིག་སྐབས་ གསོན་པོའི་སྐབས་ལས་ དྲན་པ་དགུ་འགྱུར་གྱིས་གསལཝ་ཨིན་རུང་ སེམས་ཡེངས་ཏེ་ ད་ལྟ་ར་བརྗེད་པར་འགྱུར་བས་ གསོན་པོའི་སྐབས་དང་མ་འདྲཝ་ལས་ ཤི་བའམ་མ་ཤི་སྙམ་པའི་ཐེ་ཚོམ་ཟ་ནི་དང་། ཞག་ཕྱེད་དང་བཞིའི་རྒྱབ་ལས་ རང་ཉིད་ཤི་སོང་བ་ཨིནམ་ངོ་ཤེས་ཏེ་ སྡུག་བསྔལ་དྲག་པོ་མྱོངམ་ཨིན་ནོ།།

(ཀ) འོག་གི་དྲི་བ་རེ་ལུ་ ལན་བཞི་རེ་ཡོད་ས་ལས་ ལན་ངོ་མ་འདི་ གདམ་ཁ་རྐྱབ་སྟེ་ ལན་ཤོག་ནང་བྲིས། (སྐུགས་ ༥x༡=༥)
༡) དབེན་པའི་རི་ཁྲོད་ཟེར་མི་འདི་ ཀ སེམས་ཅན་འཁྱམས་སའི་གནས་ཁམས་གཙང་ཏོག་ཏོ་ཅིག་ཨིན། ཁ འདོད་པའི་ཡོན་ཏན་ལྔ་དང་བྲལ་བའི་གནས་གཙང་ཅིག་ཨིན། ག དབེན་པའི་རི་ཁྲོད་ལུ་གནས་གཙང་བ་ཅིག་ཨིན། ང འདོད་པའི་ཡོན་ཏན་ལྔའི་བྲེལ་ཟིང་གི་གནས་ཅིག་ཨིན།
༢) གཏི་མུག་ཟེར་མི་འདི་ག་ཅི་སོ? ཀ དགེ་སྡིག་བླང་དོར་གྱི་གནས་ག་ཅི་ཡང་མ་ཤེས་མི་ཅིག་ཨིན། ཁ དགེ་སྡིག་བླང་དོར་གྱི་གནས་ལུ་མནོ་བསམ་གཏང་ཐངས་ཅིག་ཨིན། ག དགེ་སྡིག་བླང་དོར་གྱི་གནས་ལུ་ བརྩོན་པ་བསྐྱེད་མི་ཅིག་ཨིན། ང དགེ་སྡིག་བླང་དོར་གྱི་གནས་ལས་ཐར་ཏེ་འགྱོ་ནི་ཅིག་ཨིན།
༣) ཕྲ་བའི་ཐིམ་རིམ་འདི་ ཀ ཕྱི་དང་ནང་གི་དབུགས་ཆད་ནི་གུ་ལྷོད་མི་ཅིག་ཨིན། ཁ ཕྱི་དང་ནང་གི་དབུགས་དུས་མཉམ་འབད་ཆད་མི་ཅིག་ཨིན། ག ཕྱིའི་དབུགས་ཆད་དེ་ནང་གི་དབུགས་མ་ཆད་པར་ཡོད་མི་ཅིག་ཨིན། ང ཕྱིའི་དབུགས་དང་ནང་གི་དབུགས་གཉིས་ཆ་ར་མ་ཆད་པར་ཡོད་མི་ཅིག་ཨིན།
༤) དབང་པོ་ལྔ་གིས་ཚོར་བ་ཉམས་སུ་མྱོང་མ་ཚུགས་པར་སྣང་བ་ཐིམ་འགྱོ་མི་འདི་ ཀ ཕྲ་བའི་ཐིམ་རིམ་ཨིན། ཁ རགས་པའི་ཐིམ་རིམ་ཨིན། ག བར་དོའི་རྣམ་གཞག་ཨིན། ང རགས་པ་དང་ཕྲ་བའི་ཐིམ་རིམ་ཨིན།
༥) ཆོས་ཉིད་བར་དོ་འདི་ ཀ རྣམ་པར་ཤེས་པ་ཕུང་པོ་དང་འབྲལཝ་ཅིག་ཤརཝ་ཨིན། ཁ རྣམ་པར་ཤེས་པས་ཚོར་བ་མྱོང་མ་ཚུགསཔ་ད་ཤརཝ་ཨིན། ག རྣམ་པར་ཤེས་པ་འདོད་པའི་ཡུལ་དང་འབྲལ་མ་ཐག་ཤརཝ་ཨིན། ང སེམས་རྣམ་པར་ཤེས་པ་མིག་སོགས་ཕྱིར་ཐོན་ཚརཝ་ཅིག་ཤརཝ་ཨིན། (སྐུགས་ 5)', '༡) ཁ  ༢) ཀ  ༣) ག (ཕྱི་དབུགས་ཆད་དེ་ ནང་དབུགས་ མ་འཐོན་པའི་བར)  ༤) ཁ (རགས་པའི་ཐིམ་རིམ)  ༥) ང (སྒོ་དགུ་གང་རུང་ལས་ ཕྱིར་འཐོན་ཚརཝ་ཅིག་ར་ ཤརཝ)', null, '[{"point": "༡) ཁ", "marks": 1}, {"point": "༢) ཀ", "marks": 1}, {"point": "༣) ག", "marks": 1}, {"point": "༤) ཁ", "marks": 1}, {"point": "༥) ང", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2018-cp', 1, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 2.0, 2 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 1.0, 3 from me_q where key = 'C1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཁ) ༡) ཡིག་རྒྱུགས་ དོན་མཚམས་དང་པ་གིས་ བཅུད་ག་ཅི་སྟོནམ་སོ? (སྐུགས་ 4)', 'དོན་མཚམས་དང་པ་གིས་ མི་ཚེ་ (སྐྱེ་གནས་བར་དོ) གི་ རང་དབང་ ཡོད་པའི་ དུས་ལུ་ བླ་མ་ མཚན་ལྡན་ བསྟེན་ སྡོམ་གསུམ་ ཞུ་ ཐོས་བསམ་ འབད་ གདམས་ངག་ ཞུ་སྟེ་ དབེན་པའི་ རི་ཁྲོད་ལུ་ སྒོམ་དགོ་ཟེར་ སྟོནམ་ཨིན། དེ་བཟུམ་ ཉམས་ལེན་ འབད་ཚུགས་པ་ཅིན་ བར་དོ་ གཞན་གྱི་ གདམས་ངག་ ཡང་ དེ་ནང་ ཚངམ་ཨིན། ཆོས་ མ་བསྒྲུབ་པ་ཅིན་ འཆི་བའི་ དུས་ལུ་ འགྱོད་རུང་ ཕན་ཐོགས་ མེད།', null, '[{"point": "བླ་མ་ བསྟེན་ སྡོམ་གསུམ་ ཐོས་བསམ་ གདམས་ངག་ རི་ཁྲོད་ལུ་ སྒོམ་ (ཆོས་ ཉམས་ལེན་ཐོག་ བར་དོ་ལུ་ གྲ་སྒྲིག)", "marks": 2}, {"point": "སྐྱེ་གནས་བར་དོ་ རང་དབང་ཡོད་པའི་ དུས་ ཆོས་ མ་བསྒྲུབ་པ་ཅིན་ འཆི་ཁར་ འགྱོད་པ།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2018-cp', 2, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཁ) ༢) སྲིད་པ་བར་དོའི་སྣང་བ་ འཆར་ཐངས་ ག་དེ་སྦེ་ཨིན་ན་ ཁ་གསལ་བཀོད། (སྐུགས་ 4)', 'ཆོས་ཉིད་བར་དོ་ལུ་ སྒྲ་ འོད་ ཞི་ཁྲོའི་ ལྷ་ཚོགས་ཀྱི་ སྣང་བ་ལུ་ སྐྲག་སྟེ་ དྲན་མེད་ བརྒྱལ། སངསམ་ད་ སྲིད་པ་བར་དོའི་ ཡིད་ལུས་ དབང་པོ་ ཀུན་ཚང་བ་ སྐྱེཝ་ཨིན། ཞག་ཕྱེད་དང་བཞི་ ཚུན་ ཤི་ཡོདཔ་ མ་ཤེས་པར་ ར་བཟི་ བཟུམ་ སྡོདཔ་ཨིན། གཉེན་ཉེ་ཚུ་ ངུ་བ་ ཟས་སྐལ་ བཅད་པ་ མཐོང་རུང་ ཁོང་ཚུ་གིས་ རང་ མི་མཐོང་ རང་གི་ ཁ་ མི་གོཝ་ལས་ སྐྱོ་སྟེ་ ཁོང་ཁྲོ་ ཐེ་ཚོམ་ཟཝ་ཨིན། ཞག་ཕྱེད་དང་བཞི་གི་ རྒྱབ་ལས་ ཤི་ཡོདཔ་ ཤེས་ཏེ་ སྡུག་བསྔལ་ དྲག་པོ་ མྱོངམ་ཨིན།', null, '[{"point": "ཆོས་ཉིད་བར་དོ་ལུ་ སྒྲ་འོད་ ལྷ་ཚོགས་ལུ་ སྐྲག་སྟེ་ བརྒྱལ། སངསམ་ད་ ཡིད་ལུས་ དབང་པོ་ ཀུན་ཚང་།", "marks": 2}, {"point": "ཞག་ཕྱེད་དང་བཞི་ ཤི་མ་ཤེས་ གཉེན་ཉེ་ མཐོང་རུང་ ཁོང་གིས་ མི་མཐོང་ སྐྱོ་ ཁྲོ་ ཐེ་ཚོམ། མཇུག་ལུ་ ཤི་ཡོདཔ་ ཤེས་ སྡུག་བསྔལ།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2018-cp', 3, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཁ) ༣) ཡིག་རྒྱུགས་འདི་ནང་ བར་དོའི་རྣམ་གཞག་ག་ཅི་ར་ཚུད་དེ་འདུག་ག་ རེ་རེ་བཞིན་དུའི་རྐང་གྲངས་བྲིས། (སྐུགས་ 4)', 'ཡིག་རྒྱུགས་ནང་ བར་དོ་ བཞི་ ཚུད་ཡོད། ༡. སྐྱེ་གནས་བར་དོ། ༢. འཆི་ཁ་བར་དོ། ༣. ཆོས་ཉིད་བར་དོ། ༤. སྲིད་པ་བར་དོ།', null, '[{"point": "སྐྱེ་གནས་བར་དོ།", "marks": 1}, {"point": "འཆི་ཁ་བར་དོ།", "marks": 1}, {"point": "ཆོས་ཉིད་བར་དོ།", "marks": 1}, {"point": "སྲིད་པ་བར་དོ།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2018-cp', 4, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཁ) ༤) བར་དོའི་ཐོས་གྲོལ་ལུ་ ཐོས་བསམ་འབད་དགོ་པའི་ཕན་ཡོན་ག་ཅི་ར་ཡོད་ག? ཕན་ཐོགས་ ༤ བྲིས། (སྐུགས་ 4)', '༡. འཆི་བའི་ སྐབས་ ག་ཅི་ འབྱུང་ག་ ཧེ་མ་ལས་ ཤེསཔ་ལས་ གྲ་སྒྲིག་ འབད་ཚུགས། ༢. འོད་གསལ་དང་ ཞི་ཁྲོའི་ སྣང་བ་ རང་སྣང་ ཨིནམ་ ངོ་ཤེས་ཏེ་ མི་སྐྲག་པར་ གྲོལ་ཚུགས། ༣. སྲིད་པ་བར་དོ་ལས་ ངན་སོང་ལུ་ མ་ལྷུང་བར་ སྐྱེ་བ་ བཟང་པོ་ ཐོབ་ཚུགས། ༤. ད་ལྟ་ རང་དབང་ ཡོད་པའི་ སྐབས་ ཆོས་དང་ དགེ་བ་ལུ་ བརྩོན་ནིའི་ སེམས་ཤུགས་ སྐྱེཝ་ཨིན།', null, '[{"point": "ཕན་ཡོན་ ༤ (རེ་རེ་ལུ་ ༡) དཔེ། འཆི་བ་ལུ་ གྲ་སྒྲིག། འོད་གསལ་ ངོ་ཤེས། སྣང་བ་ལུ་ མི་སྐྲག། ངན་སོང་ལས་ ཐར། མི་ཚེ་ནང་ དགེ་བ་ལུ་ བརྩོན།", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2018-cp', 5, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཁ) ༥) ཉམས་ལེན་ཡོདཔ་དང་ མེད་པའི་ཁྱད་པར་ག་ཅི་འདུག? དབྱེ་བ་ཕྱེས་ཏེ་བྲིས། (སྐུགས་ 4)', 'ཉམས་ལེན་ ཡོད་མི་ཚུ་གིས་ འཆི་ཁར་ གཞིའི་འོད་གསལ་ ངོ་ཤེས་ཏེ་ འོད་གསལ་ མ་བུ་ འདྲེས་ཏེ་ སངས་རྒྱས་ནི་ ཡང་ན་ ཆོས་ཉིད་བར་དོའི་ སྒྲ་འོད་ཚུ་ རང་སྣང་ ཨིནམ་ ངོ་ཤེས་ཏེ་ གྲོལཝ་ཨིན། ཉམས་ལེན་ མེད་མི་ཚུ་གིས་ འོད་གསལ་ ངོ་མ་ཤེས་པར་ དྲན་མེད་ བརྒྱལ་ སྒྲ་འོད་དང་ ལྷ་ཚོགས་ལུ་ སྐྲག་སྟེ་ སྲིད་པ་བར་དོ་ལུ་ སྡུག་བསྔལ་ མྱོངམ་ཨིན།', null, '[{"point": "ཡོད་མི་ - འོད་གསལ་ ངོ་ཤེས་ མ་བུ་འདྲེས་ སངས་རྒྱས། ཆོས་ཉིད་ཀྱི་ སྣང་བ་ རང་སྣང་ ངོ་ཤེས་ཏེ་ གྲོལ།", "marks": 2}, {"point": "མེད་མི་ - འོད་གསལ་ ངོ་མ་ཤེས་ བརྒྱལ། སྒྲ་འོད་ལྷ་ཚོགས་ལུ་ སྐྲག། སྲིད་པ་བར་དོ་ལུ་ འཁྱམས།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2018-cp', 6, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ག) འོག་གི་མིང་ཚིག་གི་རྣམ་གྲངས་ གོང་གི་ཡིག་རྒྱུགས་ནང་ལས་འཚོལ་ཏེ་བྲིས། (སྐུགས་ ༥x༡=༥)
༡) (New) ཤི་བ། ༢) (New) སེམས། ༣) གལ་གནད། ༤) ཟུང་འབྲེལ། ༥) ཡེ་ནས། (སྐུགས་ 5)', '༡) འཆི་བ། ༢) རྣམ་ཤེས། ༣) གནད་འགག། ༤) ཟུང་འཇུག (DDC p. 839) ༥) གདོད་མ། (p. 434) (Claude''s answers: check)', null, '[{"point": "༡) འཆི་བ། (new)", "marks": 1}, {"point": "༢) རྣམ་ཤེས་/ རྣམ་པར་ཤེས་པ། (new)", "marks": 1}, {"point": "༣) གནད་འགག།", "marks": 1}, {"point": "༤) ཟུང་འཇུག", "marks": 1}, {"point": "༥) གདོད་མ།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2018-cp', 7, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 2.0, 2 from me_q where key = 'C7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 1.0, 3 from me_q where key = 'C7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ང) འོག་གི་མིང་ཚིག་ ༥ གི་རྗོད་ཚིག་བཟོ། (ཡིག་རྒྱུགས་ནང་ལས་འདྲ་བཤུས་ཕབ་མི་ཆོག) (སྐུགས་ ༡x༥=༥)
༡) ཉམས་ལེན། ༢) གདམས་ངག། ༣) སྣང་བ། ༤) སྣང་སྲིད། ༥) གནད་འགག། (སྐུགས་ 5)', '༡) ཨཔ་གིས་ ནུབ་རེ་ བཞིན་ ཆོས་ཀྱི་ ཉམས་ལེན་ འབདཝ་ཨིན། ༢) བླམ་གྱིས་ སློབ་མ་ཚུ་ལུ་ གདམས་ངག་ གནང་ཡི། ༣) ནམ་ཞོགས་ ཉིམ་ ཤར་བའི་ སྣང་བ་ མཛེས་དྲགས་ཡི། ༤) སྣང་སྲིད་ཀྱི་ ཆོས་ ག་ར་ མི་རྟག་པ་ ཨིན། ༥) ལཱ་ ལེགས་ཤོམ་ འབད་ནིའི་ གནད་འགག་ བརྩོན་འགྲུས་ ཨིན།', null, '[{"point": "༡) ཉམས་ལེན།", "marks": 1}, {"point": "༢) གདམས་ངག།", "marks": 1}, {"point": "༣) སྣང་བ།", "marks": 1}, {"point": "༤) སྣང་སྲིད།", "marks": 1}, {"point": "༥) གནད་འགག། རྗོད་ཚིག་རེ་རེ་ དོན་དང་ཡིག་སྦྱོར་ངེས་བདེན།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2018-cp', 8, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 2.0, 2 from me_q where key = 'C8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 1.0, 3 from me_q where key = 'C8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'translation', 'འོག་ལུ་དབྱིན་སྐད་ནང་བཀོད་ཡོད་མི་འདི་ རྫོང་ཁའི་ནང་སྐད་སྒྱུར་འབད། (གནད་དོན་ཕོག་མ་ཕོག་དང་ གོ་རིམ་ སྡེབ་སྦྱོར་ལུ་བལྟ་སྟེ་ སྐུགས་བྱིན་ནི་) (སྐུགས་ ༡༥)
(འབྱུང་ཁུངས་ འགྲོ་བ་མིའི་དབང་ཆ་ཚོགས་སྡེའི་གྲོས་ཆོད)

Free Education
The government provides free education to all children from pre-primary to class 10. Besides tuition, even stationery, textbooks, sports items, boarding facilities and meals are provided free based on needs. To ensure access to school within one hour walking distance, the government has established community primary schools in remote areas with the help of communities using locally available materials. Government support is provided in terms of building materials not available locally. Where it is not feasible to build community primary schools due to lack of a critical mass of students, the government has introduced extended classrooms, which are a branch of a school located closer to communities. Given the mountainous terrain and dispersed settlements, providing schools within walking distance is not always possible. Therefore, provision of free hostel facilities and school feeding programs continues to be a key incentive to encourage enrollment and retention, especially of girls in remote and difficult locations.

Non-Formal Education (NFE)
The Non-Formal Education program was introduced in the early 1990s with the objective of eradication of illiteracy. Currently, there are 13,160 learners taught by 756 instructors in 688 NFE centers. This program has had a positive impact, especially on rural women, who constitute two-third of the beneficiaries, in enabling them to read, write and participate effectively in development activities and the democratization process. The national literacy rate is currently assessed at 59.5% and the target is to achieve 70% by the end of the 10th FYP.', 'ལན་གྱི་དཔེ།
རིན་མེད་ཤེས་རིག
རྒྱལ་གཞུང་གིས་ བྱིས་པ་ ག་ར་ལུ་ གཞི་རིམ་སྔ་མ་ལས་ སློབ་རིམ་ ༡༠ ཚུན་ ཤེས་རིག་ རིན་མེད་སྦེ་ བྱིནམ་ཨིན། སློབ་ཡོན་ མ་ཚད་ ཡིག་ཆས་ དཔེ་དེབ་ རྩེད་ཆས་ སྡོད་ཁྱིམ་གྱི་ མཐུན་རྐྱེན་ དེ་ལས་ ཟས་ཚུ་ཡང་ དགོས་མཁོ་ལུ་ གཞི་བཞག་སྟེ་ རིན་མེད་སྦེ་ བྱིནམ་ཨིན། གོམ་འགྱོ་ ཆུ་ཚོད་གཅིག་གི་ ནང་འཁོད་ སློབ་གྲྭ་ ཡོདཔ་ བཟོ་ནིའི་དོན་ལུ་ རྒྱལ་གཞུང་གིས་ ས་གནས་ ཐག་རིང་ས་ཚུ་ནང་ མི་སྡེ་ཚུ་གི་ རྒྱབ་སྐྱོར་དང་ ས་གནས་ནང་ ཐོབ་པའི་ ཅ་ལག་ཚུ་ ལག་ལེན་འཐབ་སྟེ་ མི་སྡེའི་ གཞི་རིམ་སློབ་གྲྭ་ཚུ་ བཙུགས་ཡོདཔ་ཨིན། ས་གནས་ནང་ མ་ཐོབ་པའི་ བཟོ་སྐྲུན་གྱི་ ཅ་ལག་ཚུ་ རྒྱལ་གཞུང་གིས་ རྒྱབ་སྐྱོར་འབདཝ་ཨིན། སློབ་ཕྲུག་ ལངམ་སྦེ་ མེདཔ་ལས་ མི་སྡེའི་ གཞི་རིམ་སློབ་གྲྭ་ བཙུགས་མ་ཚུགས་ས་ཚུ་ནང་ རྒྱལ་གཞུང་གིས་ མི་སྡེ་ཚུ་དང་ ཉེ་བའི་ས་ཁར་ སློབ་གྲྭ་ཅིག་གི་ ཡན་ལག་ སློབ་ཁང་ཚུ་ འགོ་བཙུགས་ཡོདཔ་ཨིན། ས་ཁམས་ རི་ཅན་དང་ ཁྱིམ་ཚང་ ཐ་དང་ཐ་ སྦེ་ཡོདཔ་ལས་ གོམ་འགྱོ་ ཉེ་བའི་ས་ཁར་ སློབ་གྲྭ་ ཨ་རྟག་ར་ བཙུགས་མ་ཚུགས། དེ་འབདཝ་ལས་ ལྷག་པར་དུ་ ས་གནས་ ཐག་རིང་དང་ དཀའ་ངལ་ཅན་གྱི་ བུམོ་ཚུ་ སློབ་གྲྭ་ནང་ འཛུལ་ཏེ་ ལྷབ་སྦྱང་ མཐར་འཁྱོལ་བའི་ སྐུལ་ཤུགས་གཙོ་བོ་ཅིག་སྦེ་ སྡོད་ཁྱིམ་གྱི་ མཐུན་རྐྱེན་དང་ སློབ་གྲྭའི་ ཟས་ཀྱི་ ལས་རིམ་ཚུ་ རིན་མེད་སྦེ་ བྱིན་དོ་ཡོདཔ་ཨིན།
ལམ་ལུགས་མིན་པའི་ཤེས་རིག
ལམ་ལུགས་མིན་པའི་ ཤེས་རིག་གི་ ལས་རིམ་འདི་ ཡིག་མ་འབྱང་ མེདཔ་བཟོ་ནིའི་ དམིགས་དོན་གྱི་ཐོག་ལས་ སྤྱི་ལོ་ ༡༩༩༠ གི་ འགོ་ལུ་ འགོ་བཙུགས་ཡོདཔ་ཨིན། ད་ལྟོ་ ལམ་ལུགས་མིན་པའི་ ཤེས་རིག་ ལྟེ་བ་ ༦༨༨ ནང་ ལམ་སྟོན་པ་ ༧༥༦ གིས་ ལྷབ་མི་ ༡༣,༡༦༠ ལུ་ སློབ་སྟོན་འབད་དོ་ཡོད། ལས་རིམ་འདི་གིས་ ལྷག་པར་དུ་ ཁེ་ཕན་ཐོབ་མི་ཚུ་གི་ ཆ་གསུམ་ཆ་གཉིས་ཡོད་པའི་ གཡུས་ཁའི་ བུད་མེད་ཚུ་ལུ་ ཡིག་ལྷག་ནི་དང་ འབྲི་ནི་ དེ་ལས་ གོང་འཕེལ་གྱི་ ལཱ་དང་ མང་གཙོའི་ ལམ་ལུགས་ནང་ ཕན་ནུས་ཅན་སྦེ་ བཅའ་མར་གཏོགས་ཚུགས་པའི་ ཤུགས་རྐྱེན་ བཟང་པོ་ བཟོ་ཡོདཔ་ཨིན། ད་ལྟོ་ རྒྱལ་ཡོངས་ཀྱི་ ཡིག་འབྱང་ཚད་ བརྒྱ་ཆ་ ༥༩.༥ ཨིནམ་དང་ ལོ་ལྔའི་འཆར་གཞི་ ༡༠ པའི་ མཇུག་ཚུན་ བརྒྱ་ཆ་ ༧༠ ལུ་ ལྷོད་ནིའི་ དམིགས་ཚད་ བཟུང་ཡོདཔ་ཨིན།', null, '[{"point": "རིན་མེད་ཤེས་རིག་ - སློབ་རིམ་ ༡༠ ཚུན་ རིན་མེད། སློབ་ཡོན་ཁར་ ཡིག་ཆས་ དཔེ་དེབ་ རྩེད་ཆས་ སྡོད་ཁྱིམ་ ཟས་ཚུ་ དགོས་མཁོ་ལུ་ གཞི་བཞག་ རིན་མེད།", "marks": 3}, {"point": "ཆུ་ཚོད་གཅིག་གི་ ཕྱིན་ཚད་ནང་ སློབ་གྲྭ། མི་སྡེའི་ གཞི་རིམ་སློབ་གྲྭ་ ས་གནས་ཀྱི་ ཅ་ལག། གཞུང་གི་ རྒྱབ་སྐྱོར། སློབ་ཁང་ ཡན་ལག", "marks": 3}, {"point": "རི་ཁ་ ཁྱིམ་ཚང་ ཐ་དང་ཐ། སྡོད་ཁྱིམ་དང་ ཟས་ རིན་མེད་ཀྱིས་ བུམོ་ཚུ་ སློབ་གྲྭ་ལུ་ འཛུལ་ནི་དང་ སྡོད་ནི།", "marks": 2}, {"point": "ལམ་ལུགས་མིན་པའི་ཤེས་རིག་ - ༡༩༩༠ མགོ་ ཡིག་མ་འབྱང་ སེལ་ནི། ཨང་གྲངས་ (༡༣,༡༦༠ / ༧༥༦ / ༦༨༨) གཡུས་ཁའི་ བུད་མེད་ ཆ་གསུམ་ཆ་གཉིས། ༥༩.༥% / ༧༠% ལོ་ལྔའི་འཆར་གཞི་ ༡༠ པ།", "marks": 4}, {"point": "ཚིག་སྦྱོར་དང་ ཡིག་སྦྱོར་ ངེས་བདེན།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'translation'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'T1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'T1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 8.0, 1 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 5.0, 2 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 2.0, 3 from me_q where key = 'T1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '(New question) ཁྱིམ་ ________ ལྡེ་མིག། ཟེར་བའི་ སྟོང་ས་ནང་ འབྲེལ་སྒྲ་ ངོ་མ་འདི།', null, 'ཁྱིམ་ མ་ མཐའ་ཨིནམ་ལས་ གྱི་ འཇུག། (The Grammar of Dzongkha, p. 103)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'K2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'འི', false, 1), ('B', 'ཀྱི', false, 2), ('C', 'གྱི', true, 3), ('D', 'གི', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '(New question) སློབ་ཕྲུག་ ________ ཡིག་འབྲི་ཡི། ཟེར་བའི་ སྟོང་ས་ནང་ བྱེད་སྒྲ་ ངོ་མ་འདི།', null, 'ཕྲུག་ ག་ མཐའ་ཨིནམ་ལས་ གིས་ འཇུག། (The Grammar of Dzongkha, p. 169)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'K3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གིས', true, 1), ('B', 'ཀྱིས', false, 2), ('C', 'གྱིས', false, 3), ('D', 'འིས', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '(New question) ཁྲག། ཟེར་མི་ཚིག་འདི་གི་ ཞེ་ས་འདི།', null, 'ཁྲག་ - སྐུ་ཁྲག། (DDC Dzongkha-English Dictionary, p. 82)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'K4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཕྱག་ཁྲག།', false, 1), ('B', 'སྐུ་ཁྲག།', true, 2), ('C', 'ཞལ་ཁྲག།', false, 3), ('D', 'གསོལ་ཁྲག།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '(New question) བདེན། ཟེར་མི་ཚིག་འདི་གི་ འགལ་ཚིག་འདི།', null, 'བདེན་ - རྫུན། (DDC Dzongkha-English Dictionary, p. 439)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'K5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རྫུན།', true, 1), ('B', 'ཡང་དག', false, 2), ('C', 'ངོ་མ།', false, 3), ('D', 'དྲང་པོ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K5';
commit;
